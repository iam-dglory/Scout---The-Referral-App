-- ============================================================
-- SCOUT  —  Supabase Database Schema
-- Run in: Supabase Dashboard → SQL Editor → New Query
-- ============================================================

-- Enable UUID extension
create extension if not exists "uuid-ossp";

-- ── PROFILES ─────────────────────────────────────────────────
create table if not exists profiles (
  id          uuid primary key references auth.users(id) on delete cascade,
  name        text not null,
  email       text unique not null,
  country     text default 'IN',
  type        text default 'user' check (type in ('user','business')),
  points      integer default 0,
  tier        text default 'Bronze' check (tier in ('Bronze','Silver','Gold','Platinum')),
  streak      integer default 0,
  avatar_url  text,
  referral_code text unique,
  referred_by uuid references profiles(id),
  created_at  timestamptz default now()
);

-- Auto-update tier based on points
create or replace function update_tier() returns trigger as $$
begin
  if new.points >= 5000 then new.tier = 'Platinum';
  elsif new.points >= 1500 then new.tier = 'Gold';
  elsif new.points >= 500  then new.tier = 'Silver';
  else new.tier = 'Bronze';
  end if;
  return new;
end;
$$ language plpgsql;

drop trigger if exists tier_updater on profiles;
create trigger tier_updater before update on profiles
  for each row execute function update_tier();

-- ── PLACES ───────────────────────────────────────────────────
create table if not exists places (
  id           text primary key,
  name         text not null,
  category     text not null,
  cat_label    text,
  address      text,
  rating       numeric(3,2) default 0,
  review_count integer default 0,
  price_range  text default '££',
  is_open      boolean default true,
  hours        text,
  phone        text,
  website      text,
  distance     text,
  cover_url    text,
  gallery      text[],
  tags         text[],
  description  text,
  lat          double precision,
  lng          double precision,
  coupon_text  text,
  coupon_pts   integer default 200,
  coupon_code  text,
  coupon_icon  text,
  created_at   timestamptz default now()
);

-- ── REVIEWS ──────────────────────────────────────────────────
create table if not exists reviews (
  id            uuid primary key default uuid_generate_v4(),
  user_id       uuid references profiles(id) on delete cascade,
  place_id      text references places(id) on delete cascade,
  rating        integer not null check (rating between 1 and 5),
  text          text,
  photos        text[],
  helpful_count integer default 0,
  created_at    timestamptz default now()
);

-- Auto-update place rating when review inserted/deleted
create or replace function refresh_place_rating() returns trigger as $$
begin
  update places set
    rating       = (select round(avg(rating)::numeric, 2) from reviews where place_id = coalesce(new.place_id, old.place_id)),
    review_count = (select count(*) from reviews where place_id = coalesce(new.place_id, old.place_id))
  where id = coalesce(new.place_id, old.place_id);
  return coalesce(new, old);
end;
$$ language plpgsql;

drop trigger if exists rating_refresh on reviews;
create trigger rating_refresh after insert or delete on reviews
  for each row execute function refresh_place_rating();

-- ── REVIEW VOTES ─────────────────────────────────────────────
create table if not exists review_votes (
  id        uuid primary key default uuid_generate_v4(),
  user_id   uuid references profiles(id) on delete cascade,
  review_id uuid references reviews(id) on delete cascade,
  vote_type text check (vote_type in ('helpful','unhelpful')),
  unique(user_id, review_id)
);

-- ── POINTS LEDGER ────────────────────────────────────────────
create table if not exists points_ledger (
  id         uuid primary key default uuid_generate_v4(),
  user_id    uuid references profiles(id) on delete cascade,
  amount     integer not null,
  reason     text,
  created_at timestamptz default now()
);

-- ── COUPONS ──────────────────────────────────────────────────
create table if not exists coupons (
  id          uuid primary key default uuid_generate_v4(),
  place_id    text references places(id) on delete cascade,
  title       text not null,
  code        text unique not null,
  discount    text,
  points_cost integer default 200,
  valid_days  integer default 7,
  active      boolean default true,
  created_at  timestamptz default now()
);

-- ── USER COUPONS ─────────────────────────────────────────────
create table if not exists user_coupons (
  id          uuid primary key default uuid_generate_v4(),
  user_id     uuid references profiles(id) on delete cascade,
  coupon_id   uuid references coupons(id) on delete cascade,
  redeemed    boolean default false,
  redeemed_at timestamptz,
  created_at  timestamptz default now()
);

-- ── NOTIFICATIONS ────────────────────────────────────────────
create table if not exists notifications (
  id         uuid primary key default uuid_generate_v4(),
  user_id    uuid references profiles(id) on delete cascade,
  type       text default 'system',
  title      text not null,
  sub        text,
  badge_text text,
  badge_cls  text,
  unread     boolean default true,
  created_at timestamptz default now()
);

-- ── ROW LEVEL SECURITY ───────────────────────────────────────
alter table profiles      enable row level security;
alter table reviews       enable row level security;
alter table review_votes  enable row level security;
alter table points_ledger enable row level security;
alter table user_coupons  enable row level security;
alter table notifications enable row level security;
alter table places        enable row level security;
alter table coupons       enable row level security;

-- Profiles: users can read all, only update their own
create policy "Public profiles" on profiles for select using (true);
create policy "Own profile update" on profiles for update using (auth.uid() = id);

-- Places: public read
create policy "Public places" on places for select using (true);
create policy "Auth insert place" on places for insert with check (auth.role() = 'authenticated');

-- Reviews: public read, auth insert own
create policy "Public reviews" on reviews for select using (true);
create policy "Own review insert" on reviews for insert with check (auth.uid() = user_id);
create policy "Own review delete" on reviews for delete using (auth.uid() = user_id);

-- Review votes: auth only
create policy "Own votes" on review_votes for all using (auth.uid() = user_id);

-- Points: own only
create policy "Own points" on points_ledger for select using (auth.uid() = user_id);
create policy "Own points insert" on points_ledger for insert with check (auth.uid() = user_id);

-- Coupons: public read
create policy "Public coupons" on coupons for select using (true);

-- User coupons: own only
create policy "Own user coupons" on user_coupons for all using (auth.uid() = user_id);

-- Notifications: own only
create policy "Own notifications" on notifications for all using (auth.uid() = user_id);

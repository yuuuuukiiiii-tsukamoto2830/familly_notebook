-- 夫の手帳アプリ（外部DB版）セットアップSQL
-- Supabase ダッシュボードの SQL Editor に貼り付けて実行してください。

create table if not exists workouts (
  id bigint generated always as identity primary key,
  date date not null,
  exercise text not null,
  body_part text not null default '',
  weight_kg numeric,
  reps int,
  sets int,
  memo text not null default '',
  created_at timestamptz not null default now()
);

create table if not exists wishes (
  id bigint generated always as identity primary key,
  title text not null,
  category text not null default '',
  note text not null default '',
  done boolean not null default false,
  done_date date,
  created_at timestamptz not null default now()
);

create table if not exists monthly_goals (
  id bigint generated always as identity primary key,
  month_key text not null, -- 例: 2026-12
  title text not null,
  done boolean not null default false,
  sort_order int not null default 0,
  created_at timestamptz not null default now()
);

create table if not exists monthly_reflections (
  month_key text primary key,
  body text not null default '',
  updated_at timestamptz not null default now()
);

create table if not exists todos (
  id bigint generated always as identity primary key,
  text text not null,
  date date,
  done boolean not null default false,
  created_at timestamptz not null default now()
);

create table if not exists settings (
  key text primary key,
  value text not null default ''
);

insert into settings (key, value) values
  ('goal', ''),
  ('daily', 'バードドッグ 左右5回ずつ（四つ這いで背中を平らにし、右手と左足／左手と右足をまっすぐ伸ばして2〜3秒キープ。ゆっくり行う。痛みが強い日は休む）')
on conflict (key) do nothing;

-- Row Level Security を有効化し、anon キーでの読み書きを許可する
-- （ページ側の合言葉ゲートと併用する前提。合言葉を知らない人は画面を開けない）
alter table workouts enable row level security;
alter table wishes enable row level security;
alter table monthly_goals enable row level security;
alter table monthly_reflections enable row level security;
alter table todos enable row level security;
alter table settings enable row level security;

create policy "anon all" on workouts for all to anon using (true) with check (true);
create policy "anon all" on wishes for all to anon using (true) with check (true);
create policy "anon all" on monthly_goals for all to anon using (true) with check (true);
create policy "anon all" on monthly_reflections for all to anon using (true) with check (true);
create policy "anon all" on todos for all to anon using (true) with check (true);
create policy "anon all" on settings for all to anon using (true) with check (true);

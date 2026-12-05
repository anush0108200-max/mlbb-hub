
create table if not exists public.players (
  telegram_id bigint primary key,
  nickname text not null check (char_length(nickname) between 1 and 24),
  telegram_username text,
  rank text not null,
  role text not null,
  server text not null,
  hero text,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

alter table public.players enable row level security;

revoke all on public.players from anon, authenticated;

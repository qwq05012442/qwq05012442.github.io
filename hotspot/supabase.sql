-- 在 Supabase 项目的 SQL Editor 里整段运行一次
create table if not exists public.comments (
  id bigint generated always as identity primary key,
  news_id bigint not null,
  nickname text not null check (char_length(nickname) <= 24),
  content text not null check (char_length(content) between 1 and 500),
  is_matsuta boolean not null default false,
  created_at timestamptz not null default now()
);
alter table public.comments enable row level security;
drop policy if exists "anyone can read" on public.comments;
drop policy if exists "anyone can post" on public.comments;
create policy "anyone can read" on public.comments for select using (true);
create policy "anyone can post" on public.comments for insert with check (is_matsuta = false);
grant select, insert on table public.comments to anon, authenticated;
grant usage, select on sequence public.comments_id_seq to anon, authenticated;

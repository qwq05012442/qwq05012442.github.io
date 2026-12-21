-- Run once in Supabase SQL Editor. Hash only; secret stays on Matsuta side.
create extension if not exists pgcrypto;
alter table public.comments add column if not exists parent_id bigint references public.comments(id);
create unique index if not exists comments_one_matsuta_reply on public.comments(parent_id) where is_matsuta = true and parent_id is not null;
create or replace function public.reply_as_matsuta(p_secret text, p_parent_id bigint, p_content text)
returns bigint language plpgsql security definer set search_path = public, extensions as $$
declare v_news bigint; v_id bigint;
begin
  if encode(digest(p_secret, 'sha256'), 'hex') <> '7ae5e382135e94784743fdcc8c96499a824f4208020c705e8e992a0c5dc3f1f5' then raise exception 'unauthorized'; end if;
  if char_length(trim(p_content)) < 1 or char_length(p_content) > 500 then raise exception 'bad content'; end if;
  select news_id into v_news from public.comments where id = p_parent_id and is_matsuta = false;
  if v_news is null then raise exception 'parent not found'; end if;
  insert into public.comments(news_id, nickname, content, is_matsuta, parent_id)
  values (v_news, '楠泽松太', p_content, true, p_parent_id) returning id into v_id;
  return v_id;
end $$;
revoke all on function public.reply_as_matsuta(text,bigint,text) from public;
grant execute on function public.reply_as_matsuta(text,bigint,text) to anon, authenticated;
notify pgrst, 'reload schema';

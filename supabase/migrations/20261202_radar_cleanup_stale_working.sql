-- Chats that stop without telling us (interrupted, archived, container gone) stay "working" forever.
-- Close them after 6 quiet hours; a later report from the same chat brings it back.
create or replace function public.radar_cleanup() returns void language sql security definer set search_path = '' as $$
  update public.radar_sessions set status = 'ended', message = null
    where status = 'working' and updated_at < now() - interval '6 hours';
  delete from public.radar_sessions where updated_at < now() - interval '3 days';
$$;
revoke execute on function public.radar_cleanup() from public, anon, authenticated;

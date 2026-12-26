create or replace function public.set_user_follow(
  target_user_id uuid,
  should_follow boolean
)
returns void
language plpgsql
security definer
set search_path = ''
as $function$
declare
  current_user_id uuid := auth.uid();
begin
  if current_user_id is null then
    raise exception 'Authentication required'
      using errcode = '28000';
  end if;

  if target_user_id is null or should_follow is null then
    raise exception 'Target user and follow state are required'
      using errcode = '22023';
  end if;

  if target_user_id = current_user_id then
    raise exception 'Users cannot follow themselves'
      using errcode = '22023';
  end if;

  if should_follow then
    insert into public.user_follows (follower_id, following_id)
    values (current_user_id, target_user_id)
    on conflict (follower_id, following_id) do nothing;
  else
    delete from public.user_follows
    where follower_id = current_user_id
      and following_id = target_user_id;
  end if;
end;
$function$;

revoke all on function public.set_user_follow(uuid, boolean) from public, anon;
grant execute on function public.set_user_follow(uuid, boolean) to authenticated;

notify pgrst, 'reload schema';

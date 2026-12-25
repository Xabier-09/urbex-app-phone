create or replace function public.search_registered_users(search_term text)
returns table (
  username text,
  display_name text
)
language sql
stable
security definer
set search_path = ''
as $function$
  with normalized_search as (
    select lower(ltrim(btrim(coalesce(search_term, '')), '@')) as term
  ),
  discoverable_users as (
    select
      users.id as user_id,
      coalesce(
        nullif(btrim(users.raw_user_meta_data ->> 'username'), ''),
        nullif(btrim(users.raw_user_meta_data ->> 'preferred_username'), ''),
        nullif(btrim(users.raw_user_meta_data ->> 'user_name'), '')
      ) as username,
      coalesce(
        nullif(btrim(users.raw_user_meta_data ->> 'full_name'), ''),
        nullif(btrim(users.raw_user_meta_data ->> 'name'), ''),
        nullif(btrim(users.raw_user_meta_data ->> 'username'), ''),
        nullif(btrim(users.raw_user_meta_data ->> 'preferred_username'), ''),
        nullif(btrim(users.raw_user_meta_data ->> 'user_name'), '')
      ) as display_name
    from auth.users as users
    where users.email_confirmed_at is not null
       or users.phone_confirmed_at is not null
  )
  select discoverable_users.username, discoverable_users.display_name
  from discoverable_users
  cross join normalized_search
  where auth.uid() is not null
    and discoverable_users.user_id <> auth.uid()
    and char_length(normalized_search.term) between 2 and 40
    and (
      strpos(lower(coalesce(discoverable_users.username, '')), normalized_search.term) > 0
      or strpos(
        lower(coalesce(discoverable_users.display_name, '')),
        normalized_search.term
      ) > 0
    )
  order by
    case
      when lower(coalesce(discoverable_users.username, '')) = normalized_search.term then 0
      when strpos(
        lower(coalesce(discoverable_users.username, '')),
        normalized_search.term
      ) = 1 then 1
      else 2
    end,
    lower(coalesce(discoverable_users.display_name, ''))
  limit 25;
$function$;

revoke all on function public.search_registered_users(text) from public;
revoke all on function public.search_registered_users(text) from anon;
grant execute on function public.search_registered_users(text) to authenticated;

notify pgrst, 'reload schema';

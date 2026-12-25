create table if not exists public.user_follows (
  follower_id uuid not null references auth.users(id) on delete cascade,
  following_id uuid not null references auth.users(id) on delete cascade,
  created_at timestamptz not null default now(),
  constraint user_follows_pkey primary key (follower_id, following_id),
  constraint user_follows_not_self check (follower_id <> following_id)
);

create index if not exists user_follows_following_id_created_at_idx
  on public.user_follows (following_id, created_at desc);

alter table public.user_follows enable row level security;

drop policy if exists "Users can follow from their own account"
  on public.user_follows;
create policy "Users can follow from their own account"
  on public.user_follows
  for insert
  to authenticated
  with check (follower_id = (select auth.uid()));

drop policy if exists "Users can unfollow from their own account"
  on public.user_follows;
create policy "Users can unfollow from their own account"
  on public.user_follows
  for delete
  to authenticated
  using (follower_id = (select auth.uid()));

revoke all on table public.user_follows from anon, authenticated;
grant insert, delete on table public.user_follows to authenticated;

drop function if exists public.search_registered_users(text);
create function public.search_registered_users(search_term text)
returns table (
  user_id uuid,
  username text,
  display_name text,
  avatar_url text,
  explorer_type text,
  followers_count bigint,
  following_count bigint,
  is_following boolean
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
        nullif(btrim(users.raw_user_meta_data ->> 'user_name'), ''),
        'Explorador'
      ) as display_name,
      coalesce(
        nullif(btrim(users.raw_user_meta_data ->> 'avatar_url'), ''),
        nullif(btrim(users.raw_user_meta_data ->> 'picture'), '')
      ) as avatar_url
    from auth.users as users
    where users.email_confirmed_at is not null
       or users.phone_confirmed_at is not null
  ),
  matching_users as (
    select discoverable_users.*
    from discoverable_users
    cross join normalized_search
    where auth.uid() is not null
      and discoverable_users.user_id <> auth.uid()
      and char_length(normalized_search.term) between 2 and 40
      and (
        strpos(
          lower(coalesce(discoverable_users.username, '')),
          normalized_search.term
        ) > 0
        or strpos(
          lower(discoverable_users.display_name),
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
      lower(discoverable_users.display_name)
    limit 25
  )
  select
    matching_users.user_id,
    matching_users.username,
    matching_users.display_name,
    matching_users.avatar_url,
    profiles.explorer_type,
    (
      select count(*)
      from public.user_follows as follows
      where follows.following_id = matching_users.user_id
    ) as followers_count,
    (
      select count(*)
      from public.user_follows as follows
      where follows.follower_id = matching_users.user_id
    ) as following_count,
    exists (
      select 1
      from public.user_follows as follows
      where follows.follower_id = auth.uid()
        and follows.following_id = matching_users.user_id
    ) as is_following
  from matching_users
  left join public.user_profiles as profiles
    on profiles.id = matching_users.user_id;
$function$;

create or replace function public.get_public_user_profile(target_user_id uuid)
returns table (
  user_id uuid,
  username text,
  display_name text,
  avatar_url text,
  explorer_type text,
  favorite_places jsonb,
  frequency text,
  group_preference text,
  motivation text,
  followers_count bigint,
  following_count bigint,
  is_following boolean
)
language sql
stable
security definer
set search_path = ''
as $function$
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
      nullif(btrim(users.raw_user_meta_data ->> 'user_name'), ''),
      'Explorador'
    ) as display_name,
    coalesce(
      nullif(btrim(users.raw_user_meta_data ->> 'avatar_url'), ''),
      nullif(btrim(users.raw_user_meta_data ->> 'picture'), '')
    ) as avatar_url,
    profiles.explorer_type,
    coalesce(to_jsonb(profiles.favorite_places), '[]'::jsonb) as favorite_places,
    profiles.frequency,
    profiles.group_preference,
    profiles.motivation,
    (
      select count(*)
      from public.user_follows as follows
      where follows.following_id = users.id
    ) as followers_count,
    (
      select count(*)
      from public.user_follows as follows
      where follows.follower_id = users.id
    ) as following_count,
    exists (
      select 1
      from public.user_follows as follows
      where follows.follower_id = auth.uid()
        and follows.following_id = users.id
    ) as is_following
  from auth.users as users
  left join public.user_profiles as profiles
    on profiles.id = users.id
  where users.id = target_user_id
    and auth.uid() is not null
    and (
      users.email_confirmed_at is not null
      or users.phone_confirmed_at is not null
    );
$function$;

create or replace function public.get_user_follow_list(
  target_user_id uuid,
  list_type text
)
returns table (
  user_id uuid,
  username text,
  display_name text,
  avatar_url text,
  explorer_type text,
  followers_count bigint,
  following_count bigint,
  is_following boolean
)
language sql
stable
security definer
set search_path = ''
as $function$
  with listed_users as (
    select follows.follower_id as user_id
    from public.user_follows as follows
    where list_type = 'followers'
      and follows.following_id = target_user_id
    union all
    select follows.following_id as user_id
    from public.user_follows as follows
    where list_type = 'following'
      and follows.follower_id = target_user_id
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
        nullif(btrim(users.raw_user_meta_data ->> 'user_name'), ''),
        'Explorador'
      ) as display_name,
      coalesce(
        nullif(btrim(users.raw_user_meta_data ->> 'avatar_url'), ''),
        nullif(btrim(users.raw_user_meta_data ->> 'picture'), '')
      ) as avatar_url
    from listed_users
    join auth.users as users on users.id = listed_users.user_id
    where users.email_confirmed_at is not null
       or users.phone_confirmed_at is not null
    order by lower(coalesce(
      nullif(btrim(users.raw_user_meta_data ->> 'full_name'), ''),
      nullif(btrim(users.raw_user_meta_data ->> 'name'), ''),
      nullif(btrim(users.raw_user_meta_data ->> 'username'), ''),
      nullif(btrim(users.raw_user_meta_data ->> 'preferred_username'), ''),
      nullif(btrim(users.raw_user_meta_data ->> 'user_name'), ''),
      'Explorador'
    ))
    limit 100
  )
  select
    discoverable_users.user_id,
    discoverable_users.username,
    discoverable_users.display_name,
    discoverable_users.avatar_url,
    profiles.explorer_type,
    (
      select count(*)
      from public.user_follows as follows
      where follows.following_id = discoverable_users.user_id
    ) as followers_count,
    (
      select count(*)
      from public.user_follows as follows
      where follows.follower_id = discoverable_users.user_id
    ) as following_count,
    exists (
      select 1
      from public.user_follows as follows
      where follows.follower_id = auth.uid()
        and follows.following_id = discoverable_users.user_id
    ) as is_following
  from discoverable_users
  left join public.user_profiles as profiles
    on profiles.id = discoverable_users.user_id
  where auth.uid() is not null;
$function$;

revoke all on function public.search_registered_users(text) from public, anon;
revoke all on function public.get_public_user_profile(uuid) from public, anon;
revoke all on function public.get_user_follow_list(uuid, text) from public, anon;
grant execute on function public.search_registered_users(text) to authenticated;
grant execute on function public.get_public_user_profile(uuid) to authenticated;
grant execute on function public.get_user_follow_list(uuid, text) to authenticated;

notify pgrst, 'reload schema';

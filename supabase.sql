-- Tenyear : à coller dans Supabase > SQL Editor, puis Run.
-- Remplace CHANGE-MOI par le code du groupe que tu donneras sur Messenger.

create table if not exists public.votes (
  id text primary key,
  nom text not null,
  data jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);
create table if not exists public.app_config (
  k text primary key,
  v text not null
);
insert into public.app_config (k, v) values ('group_code', 'CHANGE-MOI')
  on conflict (k) do update set v = excluded.v;

-- Aucun accès direct aux tables depuis le site : tout passe par les deux fonctions ci-dessous,
-- qui vérifient le code du groupe.
alter table public.votes enable row level security;
alter table public.app_config enable row level security;

create or replace function public.list_votes(p_code text)
returns setof public.votes
language plpgsql security definer set search_path = public as $$
begin
  if not exists (select 1 from app_config where k = 'group_code' and v = p_code) then
    raise exception 'bad_code';
  end if;
  return query select * from votes;
end $$;

create or replace function public.save_vote(p_code text, p_id text, p_nom text, p_data jsonb)
returns void
language plpgsql security definer set search_path = public as $$
begin
  if not exists (select 1 from app_config where k = 'group_code' and v = p_code) then
    raise exception 'bad_code';
  end if;
  if length(p_id) = 0 or length(p_id) > 40 or length(p_nom) > 40 or pg_column_size(p_data) > 200000 then
    raise exception 'invalid';
  end if;
  insert into votes (id, nom, data, updated_at) values (p_id, p_nom, p_data, now())
  on conflict (id) do update set nom = excluded.nom, data = excluded.data, updated_at = now();
end $$;

revoke all on function public.list_votes(text) from public;
revoke all on function public.save_vote(text, text, text, jsonb) from public;
grant execute on function public.list_votes(text) to anon;
grant execute on function public.save_vote(text, text, text, jsonb) to anon;

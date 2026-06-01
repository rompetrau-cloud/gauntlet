-- ============================================================
--  GAUNTLET — schéma Supabase (phase ultra-minimal : comptes + playlists)
--  À coller dans Supabase → SQL Editor → exécuter une fois.
--  Versionné ici pour garder une trace du modèle de données.
-- ============================================================

-- 1. TABLES ---------------------------------------------------------------
create table public.profiles (
  id         uuid primary key references auth.users(id) on delete cascade,
  handle     text unique not null,
  country    text default 'FR',
  created_at timestamptz default now()
);

create table public.games (
  id          text primary key,   -- 'stack', 'strike'...
  name        text not null,
  genre       text not null,
  cover_class text not null        -- 'cv-6' (classe CSS de la pochette)
);

create table public.playlists (
  id         uuid primary key default gen_random_uuid(),
  owner_id   uuid not null references public.profiles(id) on delete cascade,
  title      text not null,
  status     text not null default 'draft',   -- draft | active | completed
  created_at timestamptz default now()
);

create table public.playlist_games (
  playlist_id uuid references public.playlists(id) on delete cascade,
  game_id     text references public.games(id),
  position    int not null,
  primary key (playlist_id, position)
);

-- 2. CREATION AUTOMATIQUE DU PROFIL A L'INSCRIPTION -----------------------
create or replace function public.handle_new_user()
returns trigger language plpgsql security definer set search_path = public as $$
begin
  insert into public.profiles (id, handle)
  values (new.id, coalesce(new.raw_user_meta_data->>'handle', split_part(new.email,'@',1)));
  return new;
end; $$;

create trigger on_auth_user_created
  after insert on auth.users
  for each row execute function public.handle_new_user();

-- 3. ROW LEVEL SECURITY ---------------------------------------------------
alter table public.profiles       enable row level security;
alter table public.games          enable row level security;
alter table public.playlists      enable row level security;
alter table public.playlist_games enable row level security;

create policy "profiles lisibles par tous"   on public.profiles       for select using (true);
create policy "profil modifiable par soi"     on public.profiles       for update using (auth.uid() = id);
create policy "profil inserable par soi"      on public.profiles       for insert with check (auth.uid() = id);

create policy "jeux lisibles par tous"        on public.games          for select using (true);

create policy "playlists lisibles par tous"   on public.playlists      for select using (true);
create policy "playlists ecrites par owner"   on public.playlists      for all
  using (auth.uid() = owner_id) with check (auth.uid() = owner_id);

create policy "pg lisibles par tous"          on public.playlist_games for select using (true);
create policy "pg ecrites par owner"          on public.playlist_games for all
  using (exists (select 1 from public.playlists p where p.id = playlist_id and p.owner_id = auth.uid()))
  with check (exists (select 1 from public.playlists p where p.id = playlist_id and p.owner_id = auth.uid()));

-- 4. JEUX DE DEPART (les 12 de create.html) -------------------------------
insert into public.games (id, name, genre, cover_class) values
  ('stack','STACK ATTACK','Puzzle','cv-6'),
  ('strike','STRIKE FURY','Fighting','cv-4'),
  ('boost','BOOST LEAGUE','Sport-arène','cv-2'),
  ('tac','TAC OPS','Tactique FPS','cv-3'),
  ('velo','VELOCITY GP','Course','cv-5'),
  ('pitch','TURBO PITCH','Sport','cv-10'),
  ('rage','RAGE ARENA','Fighting','cv-12'),
  ('kombat','KOMBAT KINGS','Fighting','cv-11'),
  ('brawl','BRAWL PARTY','Plateforme','cv-9'),
  ('pulse','PULSE OVERLOAD','Bullet hell','cv-8'),
  ('ops','SMOKE & MIRRORS','FPS','cv-7'),
  ('kross','KROSS FIGHT','Versus','cv-1')
on conflict (id) do nothing;

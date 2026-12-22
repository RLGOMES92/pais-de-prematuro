-- Pais de Prematuros — histórias compartilhadas (Supabase)
-- Rode este arquivo inteiro no SQL Editor do projeto "pais-de-prematuro".
-- Modelo: qualquer visitante pode ENVIAR (sempre como pendente, com
-- consentimento), qualquer pessoa pode LER só o que foi aprovado, e só o
-- administrador (login por e-mail) pode aprovar, editar ou apagar.

create table if not exists public.stories (
  id uuid primary key default gen_random_uuid(),
  baby_name text not null check (char_length(baby_name) between 1 and 80),
  weeks int not null check (weeks between 20 and 45),
  weight text not null check (char_length(weight) between 1 and 20),
  status text not null check (status in ('uti', 'semi', 'alta')),
  text text not null check (char_length(text) between 11 and 5000),
  photo text check (photo is null or char_length(photo) <= 400000),
  author_name text not null check (char_length(author_name) between 1 and 80),
  updates jsonb not null default '[]'::jsonb,
  post_status text not null default 'pendente'
    check (post_status in ('pendente', 'aprovado')),
  consent boolean not null check (consent = true),
  created_at timestamptz not null default now()
);

create table if not exists public.faith_moments (
  id uuid primary key default gen_random_uuid(),
  verse_text text not null check (char_length(verse_text) between 6 and 1000),
  reference text check (reference is null or char_length(reference) <= 80),
  message text check (message is null or char_length(message) <= 2000),
  author_name text not null check (char_length(author_name) between 1 and 80),
  post_status text not null default 'pendente'
    check (post_status in ('pendente', 'aprovado')),
  consent boolean not null check (consent = true),
  created_at timestamptz not null default now()
);

create table if not exists public.encouragements (
  id uuid primary key default gen_random_uuid(),
  phrase text not null check (char_length(phrase) between 6 and 180),
  author_name text not null check (char_length(author_name) between 1 and 80),
  post_status text not null default 'pendente'
    check (post_status in ('pendente', 'aprovado')),
  consent boolean not null check (consent = true),
  created_at timestamptz not null default now()
);

alter table public.stories enable row level security;
alter table public.faith_moments enable row level security;
alter table public.encouragements enable row level security;

-- Leitura pública: só aprovados
create policy "leitura publica aprovados" on public.stories
  for select to anon, authenticated using (post_status = 'aprovado');
create policy "leitura publica aprovados" on public.faith_moments
  for select to anon, authenticated using (post_status = 'aprovado');
create policy "leitura publica aprovados" on public.encouragements
  for select to anon, authenticated using (post_status = 'aprovado');

-- Envio público: sempre pendente e com consentimento
create policy "envio publico pendente" on public.stories
  for insert to anon, authenticated
  with check (post_status = 'pendente' and consent = true);
create policy "envio publico pendente" on public.faith_moments
  for insert to anon, authenticated
  with check (post_status = 'pendente' and consent = true);
create policy "envio publico pendente" on public.encouragements
  for insert to anon, authenticated
  with check (post_status = 'pendente' and consent = true);

-- Administrador (só este e-mail, via login Supabase Auth): tudo
create policy "admin total" on public.stories
  for all to authenticated
  using ((auth.jwt() ->> 'email') = 'rlgomes92@gmail.com')
  with check ((auth.jwt() ->> 'email') = 'rlgomes92@gmail.com');
create policy "admin total" on public.faith_moments
  for all to authenticated
  using ((auth.jwt() ->> 'email') = 'rlgomes92@gmail.com')
  with check ((auth.jwt() ->> 'email') = 'rlgomes92@gmail.com');
create policy "admin total" on public.encouragements
  for all to authenticated
  using ((auth.jwt() ->> 'email') = 'rlgomes92@gmail.com')
  with check ((auth.jwt() ->> 'email') = 'rlgomes92@gmail.com');

-- Privilégios das tabelas (o RLS acima decide quais linhas cada um acessa)
grant usage on schema public to anon, authenticated;
grant select, insert on public.stories, public.faith_moments, public.encouragements
  to anon, authenticated;
grant update, delete on public.stories, public.faith_moments, public.encouragements
  to authenticated;

-- Músicas que sustentam: trecho curto da música que marcou a família
create table if not exists public.music_moments (
  id uuid primary key default gen_random_uuid(),
  song_title text not null check (char_length(song_title) between 1 and 120),
  artist text check (artist is null or char_length(artist) <= 120),
  excerpt text not null check (char_length(excerpt) between 1 and 280),
  message text check (message is null or char_length(message) <= 1000),
  author_name text not null check (char_length(author_name) between 1 and 80),
  post_status text not null default 'pendente'
    check (post_status in ('pendente', 'aprovado')),
  consent boolean not null check (consent = true),
  created_at timestamptz not null default now()
);

alter table public.music_moments enable row level security;

create policy "leitura publica aprovados" on public.music_moments
  for select to anon, authenticated using (post_status = 'aprovado');
create policy "envio publico pendente" on public.music_moments
  for insert to anon, authenticated
  with check (post_status = 'pendente' and consent = true);
create policy "admin total" on public.music_moments
  for all to authenticated
  using ((auth.jwt() ->> 'email') = 'rlgomes92@gmail.com')
  with check ((auth.jwt() ->> 'email') = 'rlgomes92@gmail.com');

grant select, insert on public.music_moments to anon, authenticated;
grant update, delete on public.music_moments to authenticated;

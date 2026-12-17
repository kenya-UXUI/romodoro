-- Romodoro: copia sincronizada de cada persona.
-- Pégalo completo en Supabase > SQL Editor y ejecútalo una vez.

-- Una fila por persona. "doc" lleva los datos y "rev" evita que dos dispositivos se pisen.
create table public.romodoro (
  user_id uuid primary key default auth.uid() references auth.users (id) on delete cascade,
  doc jsonb not null,
  rev integer not null default 1,
  constraint romodoro_tamano check (pg_column_size(doc) < 2000000)
);

-- Cada persona solo puede leer y cambiar su propia fila.
alter table public.romodoro enable row level security;

create policy "leer lo propio" on public.romodoro
  for select to authenticated using ((select auth.uid()) = user_id);
create policy "crear lo propio" on public.romodoro
  for insert to authenticated with check ((select auth.uid()) = user_id);
create policy "cambiar lo propio" on public.romodoro
  for update to authenticated using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
create policy "borrar lo propio" on public.romodoro
  for delete to authenticated using ((select auth.uid()) = user_id);

-- Sin sesión no hay acceso.
revoke all on table public.romodoro from anon, authenticated;
grant select, insert, update, delete on table public.romodoro to authenticated;

-- Solo correos de la empresa. Cambia el dominio antes de ejecutarlo (puedes poner varios).
-- Después actívala en Authentication > Hooks > Before User Created.
create or replace function public.solo_empresa(event jsonb)
returns jsonb
language plpgsql
set search_path = ''
as $$
begin
  if lower(split_part(event -> 'user' ->> 'email', '@', 2)) in ('empresa.com') then
    return '{}'::jsonb;
  end if;
  return jsonb_build_object('error', jsonb_build_object(
    'http_code', 403,
    'message', 'Usa tu correo de la empresa.'));
end;
$$;

grant execute on function public.solo_empresa(jsonb) to supabase_auth_admin;
revoke execute on function public.solo_empresa(jsonb) from authenticated, anon, public;

-- Función mínima para que el robot de GitHub despierte la base de datos.
-- Solo devuelve la hora: no lee ni cambia ninguna tabla.
create or replace function public.ping()
returns timestamptz
language sql
stable
set search_path = ''
as $$ select now() $$;

-- Por defecto cualquiera puede ejecutar una función nueva: lo quitamos...
revoke execute on function public.ping() from public;
-- ...y damos permiso solo a "anon", el rol que usa la clave pública.
grant execute on function public.ping() to anon;

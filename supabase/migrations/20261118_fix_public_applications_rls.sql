begin;

create extension if not exists pgcrypto;

alter table public.applications
  add column if not exists public_token uuid not null default gen_random_uuid();

create unique index if not exists applications_public_token_key
  on public.applications (public_token);

create or replace function public.submit_public_application(payload jsonb)
returns table (
  id uuid,
  application_number text,
  public_token uuid
)
language plpgsql
security definer
set search_path = public, pg_temp
as $$
declare
  new_id uuid := gen_random_uuid();
  new_number text := 'ADM-' || extract(year from now())::int || '-' ||
    upper(substr(replace(gen_random_uuid()::text, '-', ''), 1, 8));
  new_token uuid := gen_random_uuid();
  submitted_age integer;
  document_url text;
begin
  if coalesce(trim(payload->>'full_name'), '') = ''
    or coalesce(trim(payload->>'email'), '') = ''
    or coalesce(trim(payload->>'phone'), '') = ''
    or coalesce(trim(payload->>'nationality'), '') = ''
    or coalesce(trim(payload->>'last_degree'), '') = '' then
    raise exception 'Required application fields are missing';
  end if;

  submitted_age := nullif(payload->>'age', '')::integer;
  if submitted_age is null or submitted_age not between 12 and 100 then
    raise exception 'Invalid applicant age';
  end if;

  foreach document_url in array array[
    payload->>'photo_url',
    payload->>'id_image_url',
    payload->>'certificate_url'
  ] loop
    if document_url is null
      or document_url !~ '^https://(www\.)?riu-university\.org/uploads/' then
      raise exception 'Invalid application document URL';
    end if;
  end loop;

  insert into public.applications (
    id,
    public_token,
    user_id,
    faculty_id,
    department_id,
    faculty_name,
    department_name,
    status,
    full_name,
    age,
    nationality,
    last_degree,
    email,
    phone,
    photo_url,
    id_image_url,
    certificate_url,
    application_number
  ) values (
    new_id,
    new_token,
    null,
    nullif(payload->>'faculty_id', '')::uuid,
    nullif(payload->>'department_id', '')::uuid,
    nullif(trim(payload->>'faculty_name'), ''),
    nullif(trim(payload->>'department_name'), ''),
    'pending',
    trim(payload->>'full_name'),
    submitted_age,
    trim(payload->>'nationality'),
    trim(payload->>'last_degree'),
    lower(trim(payload->>'email')),
    trim(payload->>'phone'),
    payload->>'photo_url',
    payload->>'id_image_url',
    payload->>'certificate_url',
    new_number
  );

  return query select new_id, new_number, new_token;
end;
$$;

create or replace function public.attach_public_application_receipt(
  p_application_id uuid,
  p_public_token uuid,
  p_receipt_url text
)
returns boolean
language plpgsql
security definer
set search_path = public, pg_temp
as $$
begin
  if p_receipt_url is null
    or p_receipt_url !~ '^https://(www\.)?riu-university\.org/uploads/' then
    raise exception 'Invalid payment receipt URL';
  end if;

  update public.applications
  set status = 'payment_uploaded',
      payment_receipt_url = p_receipt_url
  where id = p_application_id
    and public_token = p_public_token
    and status in ('pending', 'payment_uploaded');

  return found;
end;
$$;

revoke all on function public.submit_public_application(jsonb) from public;
revoke all on function public.attach_public_application_receipt(uuid, uuid, text) from public;
grant execute on function public.submit_public_application(jsonb) to anon, authenticated;
grant execute on function public.attach_public_application_receipt(uuid, uuid, text) to anon, authenticated;

revoke insert, update on table public.applications from anon;

commit;

-- =====================================================================
-- Puantaj cetveli: yöneticinin gün gün elle doldurduğu aylık çizelge
-- Supabase → SQL Editor'de bir kez çalıştır. Tekrar çalıştırmak zararsız.
-- =====================================================================
create table if not exists public.puantaj_cetvel (
  company_id uuid not null references public.companies(id) on delete cascade,
  user_id    uuid not null references public.profiles(id) on delete cascade,
  day        date not null,
  status     text not null check (status in ('geldi','hizin','izinli','rapor','gelmedi')),
  updated_by uuid default auth.uid(),
  updated_at timestamptz not null default now(),
  primary key (user_id, day)
);
create index if not exists puantaj_cetvel_company_day_idx on public.puantaj_cetvel(company_id, day);

alter table public.puantaj_cetvel enable row level security;
revoke all on public.puantaj_cetvel from anon;
grant select, insert, update, delete on public.puantaj_cetvel to authenticated;

-- Sadece yönetici görür ve doldurur
drop policy if exists puantaj_cetvel_admin on public.puantaj_cetvel;
create policy puantaj_cetvel_admin on public.puantaj_cetvel for all to authenticated
  using (company_id = my_company() and is_admin())
  with check (company_id = my_company() and is_admin()
              and exists (select 1 from profiles x where x.id = user_id and x.company_id = my_company()));

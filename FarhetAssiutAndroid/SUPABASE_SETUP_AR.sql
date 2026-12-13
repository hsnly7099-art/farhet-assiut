-- قاعدة بيانات منصة فرحة أسيوط
-- نفّذ الملف بالكامل من Supabase > SQL Editor > New query > Run

create table if not exists public.app_services (
  id text primary key,
  payload jsonb not null,
  updated_at timestamptz not null default now()
);

create table if not exists public.app_bookings (
  id text primary key,
  service_id text not null,
  event_date date,
  status text not null default 'pending' check (status in ('pending', 'confirmed', 'cancelled')),
  created_at timestamptz not null default now(),
  payload jsonb not null
);

alter table public.app_services enable row level security;
alter table public.app_bookings enable row level security;

grant usage on schema public to anon, authenticated;
grant select on public.app_services to anon, authenticated;
grant insert, update, delete on public.app_services to authenticated;
grant insert on public.app_bookings to anon;
grant select, insert, update, delete on public.app_bookings to authenticated;

-- بيانات القاعات والخدمات متاحة للعرض العام، والتعديل للمدير فقط.
drop policy if exists "services are publicly readable" on public.app_services;
create policy "services are publicly readable"
  on public.app_services for select
  to anon, authenticated
  using (true);

drop policy if exists "only Farhet Assiut admin manages services" on public.app_services;
create policy "only Farhet Assiut admin manages services"
  on public.app_services for all
  to authenticated
  using ((auth.jwt() ->> 'email') = 'hsnly7099@gmail.com')
  with check ((auth.jwt() ->> 'email') = 'hsnly7099@gmail.com');

-- العميل يستطيع إرسال طلب جديد بحالة انتظار فقط. لا يستطيع قراءة بيانات العملاء أو تعديلها.
drop policy if exists "public can submit pending bookings" on public.app_bookings;
create policy "public can submit pending bookings"
  on public.app_bookings for insert
  to anon, authenticated
  with check (
    status = 'pending'
    and payload ->> 'status' = 'pending'
  );

-- المدير المحدد بالبريد فقط يستطيع الاطلاع على الحجوزات وإدارتها.
drop policy if exists "only Farhet Assiut admin manages bookings" on public.app_bookings;
create policy "only Farhet Assiut admin manages bookings"
  on public.app_bookings for all
  to authenticated
  using ((auth.jwt() ->> 'email') = 'hsnly7099@gmail.com')
  with check ((auth.jwt() ->> 'email') = 'hsnly7099@gmail.com');

-- لا تُنشئ سياسات قراءة عامة لجدول الحجوزات؛ بيانات العملاء خاصة بالمدير.

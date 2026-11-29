-- Run in Supabase Dashboard > SQL Editor > New query.
-- Public users can read portfolio data. Only the designated admin can write it.
create table if not exists public.portfolio (
  id integer primary key check (id = 1),
  data jsonb not null,
  updated_at timestamptz not null default now()
);
alter table public.portfolio enable row level security;
drop policy if exists "Portfolio is publicly readable" on public.portfolio;
create policy "Portfolio is publicly readable" on public.portfolio for select to anon, authenticated using (true);
drop policy if exists "Only designated admin can insert portfolio" on public.portfolio;
create policy "Only designated admin can insert portfolio" on public.portfolio for insert to authenticated with check ((auth.jwt() ->> 'email') = 'gtwahirwa6@gmail.com');
drop policy if exists "Only designated admin can update portfolio" on public.portfolio;
create policy "Only designated admin can update portfolio" on public.portfolio for update to authenticated using ((auth.jwt() ->> 'email') = 'gtwahirwa6@gmail.com') with check ((auth.jwt() ->> 'email') = 'gtwahirwa6@gmail.com');
grant select on public.portfolio to anon, authenticated;
grant insert, update on public.portfolio to authenticated;
insert into public.portfolio (id, data) values (1, '{
  "profile":{"name":"TWAHIRWA Jean De Dieu","studentId":"MD/0032/25","semesterTag":"HLCC 244 · SEMESTER 4","courseTitle":"Creativity & Innovation","institution":"Adventist School of Medicine of East-Central Africa (ASOME)","quote":"The desire to create is one of the deepest yearnings of the human soul. — Dieter F. Uchtdorf"},
  "contact":{"email":"j.twahirwa@asome.ac.rw","phone":"+250 780 000 000","location":"Kigali, Rwanda","linkedin":"https://linkedin.com","github":"https://github.com","schoolPortal":"https://asome.ac.rw"},
  "feedback":{"grade":"94 / 100 (A)","instructor":"Dr. A. Nshimiyimana","date":"October 2026","comments":"Exceptional portfolio compilation. Jean De Dieu demonstrates strong conceptual clarity and a systematic approach to design thinking methodologies."},
  "tabs":[{"id":"profile","name":"Profile"},{"id":"modules","name":"Course Modules"},{"id":"essays","name":"Essays & Papers"}],
  "items":[{"id":"item-1","tabId":"modules","title":"Module 1: Foundations","content":"Covers key ideation models and creative processes."}]
}'::jsonb) on conflict (id) do nothing;

create table docs(path text primary key,data jsonb not null);
create table organizadores(email text primary key);
alter table docs enable row level security;
alter table organizadores enable row level security;
create function eh_organizador() returns boolean language sql security definer set search_path=public as
$$select exists(select 1 from organizadores where email=auth.jwt()->>'email')$$;
grant select on docs to anon,authenticated;
grant insert,update on docs to authenticated;
create policy ler on docs for select using(true);
create policy criar on docs for insert to authenticated with check(eh_organizador());
create policy alterar on docs for update to authenticated using(eh_organizador()) with check(eh_organizador());

-- TROQUE pelo seu e-mail
insert into organizadores values('seu@email.com');

-- dados já salvos no site atual
insert into docs values
('config/players','{"add":["Marti","Charles","CDL2"],"off":[],"ren":{"Martin":"Marti"}}'),
('nights/2026-12-23','{"r":[{"n": "Clerio", "i": 120, "q": 3, "s": 0, "w": 0},{"n": "Mais Gordo", "i": 90, "q": 2, "s": 0, "w": 0},{"n": "Fuca", "i": 120, "q": 3, "s": 0, "w": 0},{"n": "Charles", "i": 30, "q": 0, "s": 1, "w": 56.75},{"n": "Marti", "i": 30, "q": 0, "s": 7, "w": 167},{"n": "Messi", "i": 60, "q": 1, "s": 5, "w": 159},{"n": "Pink", "i": 30, "q": 0, "s": 10, "w": 173.25},{"n": "Pretinho", "i": 60, "q": 1, "s": 3, "w": 143},{"n": "Japa", "i": 90, "q": 2, "s": 0, "w": 0},{"n": "Micael", "i": 90, "q": 2, "s": 0, "w": 81},{"n": "CDL2", "i": 60, "q": 1, "s": 0, "w": 0}]}');

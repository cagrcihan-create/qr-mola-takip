-- =====================================================================
-- 7–13 Aralık 2026 haftasının vardiya planını uygulamaya işler
-- (Bar & servis + Mutfak). Sadece vardiya saatleri ve haftalık izinler.
-- Supabase → SQL Editor'de bir kez çalıştır. Tekrar çalıştırmak zararsız.
-- Plan TASLAK olarak gelir: uygulamada kontrol edip "Yayınla"ya bas.
-- =====================================================================
with src(ad, gun, giris, cikis) as (values
    ('Batuhan Ballı',0,null,null),
    ('Batuhan Ballı',1,'08:00','18:00'),
    ('Batuhan Ballı',2,'08:00','18:00'),
    ('Batuhan Ballı',3,'08:00','18:00'),
    ('Batuhan Ballı',4,'08:00','18:00'),
    ('Batuhan Ballı',5,'08:00','18:00'),
    ('Batuhan Ballı',6,null,null),
    ('Mehmet Resul',0,'16:00','02:00'),
    ('Mehmet Resul',1,'16:00','02:00'),
    ('Mehmet Resul',2,'17:00','02:00'),
    ('Mehmet Resul',3,'12:00','22:00'),
    ('Mehmet Resul',4,null,null),
    ('Mehmet Resul',5,null,null),
    ('Mehmet Resul',6,'09:00','20:00'),
    ('Yusuf Pehlivan',0,'12:00','22:00'),
    ('Yusuf Pehlivan',1,'12:00','22:00'),
    ('Yusuf Pehlivan',2,'12:00','22:00'),
    ('Yusuf Pehlivan',3,null,null),
    ('Yusuf Pehlivan',4,null,null),
    ('Yusuf Pehlivan',5,'13:00','23:00'),
    ('Yusuf Pehlivan',6,'12:00','22:00'),
    ('Sudenaz İlik',0,'08:00','18:00'),
    ('Sudenaz İlik',1,null,null),
    ('Sudenaz İlik',2,null,null),
    ('Sudenaz İlik',3,'17:00','02:00'),
    ('Sudenaz İlik',4,'17:00','02:00'),
    ('Sudenaz İlik',5,'10:00','21:00'),
    ('Sudenaz İlik',6,'08:00','19:00'),
    ('Elif Beller',0,'17:00','02:00'),
    ('Elif Beller',1,'17:00','02:00'),
    ('Elif Beller',2,null,null),
    ('Elif Beller',3,null,null),
    ('Elif Beller',4,'12:00','22:00'),
    ('Elif Beller',5,'16:00','02:00'),
    ('Elif Beller',6,'14:00','02:00'),
    ('Ahmet Öztürk',0,null,null),
    ('Ahmet Öztürk',1,null,null),
    ('Ahmet Öztürk',2,'16:00','02:00'),
    ('Ahmet Öztürk',3,'16:00','02:00'),
    ('Ahmet Öztürk',4,'16:00','02:00'),
    ('Ahmet Öztürk',5,'16:00','02:00'),
    ('Ahmet Öztürk',6,'16:00','02:00'),
    ('Barış Göreci',0,null,null),
    ('Barış Göreci',1,null,null),
    ('Barış Göreci',2,'16:00','02:00'),
    ('Barış Göreci',3,'16:00','02:00'),
    ('Barış Göreci',4,'16:00','02:00'),
    ('Barış Göreci',5,'16:00','02:00'),
    ('Barış Göreci',6,'16:00','02:00'),
    ('Ramazan Kahraman',0,'17:00','02:00'),
    ('Ramazan Kahraman',1,'17:00','02:00'),
    ('Ramazan Kahraman',2,null,null),
    ('Ramazan Kahraman',3,null,null),
    ('Ramazan Kahraman',4,'16:00','02:00'),
    ('Ramazan Kahraman',5,'15:00','02:00'),
    ('Ramazan Kahraman',6,'15:00','02:00'),
    ('Sümeyye Soylu',0,'08:00','18:00'),
    ('Sümeyye Soylu',1,'08:00','18:00'),
    ('Sümeyye Soylu',2,'08:00','18:00'),
    ('Sümeyye Soylu',3,'08:00','18:00'),
    ('Sümeyye Soylu',4,null,null),
    ('Sümeyye Soylu',5,'08:00','18:00'),
    ('Sümeyye Soylu',6,null,null),
    ('Nihal Tunç',0,'09:00','17:00'),
    ('Nihal Tunç',1,'09:00','17:00'),
    ('Nihal Tunç',2,'09:00','17:00'),
    ('Nihal Tunç',3,'09:00','17:00'),
    ('Nihal Tunç',4,'08:00','16:00'),
    ('Nihal Tunç',5,null,null),
    ('Nihal Tunç',6,'08:00','16:00'),
    ('Okan Aypek',0,null,null),
    ('Okan Aypek',1,null,null),
    ('Okan Aypek',2,'12:00','22:00'),
    ('Okan Aypek',3,'12:00','22:00'),
    ('Okan Aypek',4,'09:00','19:00'),
    ('Okan Aypek',5,'07:30','17:30'),
    ('Okan Aypek',6,'07:30','17:30'),
    ('Atakan Çevik',0,'12:00','22:00'),
    ('Atakan Çevik',1,'12:00','00:00'),
    ('Atakan Çevik',2,null,null),
    ('Atakan Çevik',3,null,null),
    ('Atakan Çevik',4,'12:00','21:00'),
    ('Atakan Çevik',5,'12:00','21:00'),
    ('Atakan Çevik',6,'12:00','22:00'),
    ('Kader Hüsemoğlu',0,'15:00','01:00'),
    ('Kader Hüsemoğlu',1,'16:00','02:00'),
    ('Kader Hüsemoğlu',2,'16:00','02:00'),
    ('Kader Hüsemoğlu',3,'16:00','02:00'),
    ('Kader Hüsemoğlu',4,null,null),
    ('Kader Hüsemoğlu',5,null,null),
    ('Kader Hüsemoğlu',6,'12:00','22:00'),
    ('Rüya Tekin',0,'16:00','02:00'),
    ('Rüya Tekin',1,null,null),
    ('Rüya Tekin',2,null,null),
    ('Rüya Tekin',3,null,null),
    ('Rüya Tekin',4,'16:00','02:00'),
    ('Rüya Tekin',5,'16:00','02:00'),
    ('Rüya Tekin',6,'16:00','02:00'),
    ('Serdar Yıldırım',0,null,null),
    ('Serdar Yıldırım',1,null,null),
    ('Serdar Yıldırım',2,'15:00','01:00'),
    ('Serdar Yıldırım',3,'15:00','01:00'),
    ('Serdar Yıldırım',4,'15:00','01:00'),
    ('Serdar Yıldırım',5,'15:00','01:00'),
    ('Serdar Yıldırım',6,'15:00','01:00')
),
-- isimleri Türkçe harfsiz/küçük harfle eşleştir (uygulamadaki isim planın ismiyle başlamalı)
norm as (
  select s.*, lower(translate(s.ad,'ÇĞİIÖŞÜçğıöşü','CGIIOSUcgiosu')) as k from src s
),
ppl as (
  select p.id, p.full_name, p.levels,
         lower(translate(p.full_name,'ÇĞİIÖŞÜçğıöşü','CGIIOSUcgiosu')) as k
  from profiles p
  where p.company_id = (select id from companies order by created_at limit 1) and p.active
),
m as (
  select n.*, (select pp.id from ppl pp where pp.k like n.k || '%' order by length(pp.k) limit 1) as pid
  from norm n
),
cells as (
  select m.*, m.pid::text || '|' || m.gun as key,
         case when m.giris is null then null else jsonb_build_object(
           's', case when m.giris < '11:00' then 'ac' when m.giris < '15:00' then 'og' else 'ka' end,
           'p', coalesce((select lk from ppl pp, jsonb_object_keys(pp.levels) lk where pp.id = m.pid limit 1), 'Genel'),
           'h', jsonb_build_array(m.giris, m.cikis),
           'hh', jsonb_build_array(m.giris, m.cikis)) end as cell
  from m where m.pid is not null
),
newplan as (
  select coalesce(jsonb_object_agg(key, cell) filter (where cell is not null), '{}'::jsonb) as asg,
         coalesce(jsonb_object_agg(key, true), '{}'::jsonb) as locks,
         coalesce(array_agg(key) filter (where cell is null), '{}') as offkeys
  from cells
)
insert into shift_weeks (company_id, week_start, plan, updated_at)
select (select id from companies order by created_at limit 1), date '2026-12-07',
       jsonb_build_object('asg', asg, 'locks', locks), now()
from newplan
on conflict (company_id, week_start) do update set
  plan = jsonb_build_object(
    'asg', (coalesce(shift_weeks.plan->'asg','{}'::jsonb) - (select offkeys from newplan)) || (excluded.plan->'asg'),
    'locks', coalesce(shift_weeks.plan->'locks','{}'::jsonb) || (excluded.plan->'locks')),
  updated_at = now();

-- KONTROL: plandaki her isim uygulamada kiminle eşleşti? "BULUNAMADI" çıkan varsa söyle.
with src(ad) as (values ('Ahmet Öztürk'), ('Atakan Çevik'), ('Barış Göreci'), ('Batuhan Ballı'), ('Elif Beller'), ('Kader Hüsemoğlu'), ('Mehmet Resul'), ('Nihal Tunç'), ('Okan Aypek'), ('Ramazan Kahraman'), ('Rüya Tekin'), ('Serdar Yıldırım'), ('Sudenaz İlik'), ('Sümeyye Soylu'), ('Yusuf Pehlivan')),
ppl as (select full_name, lower(translate(full_name,'ÇĞİIÖŞÜçğıöşü','CGIIOSUcgiosu')) k from profiles
        where company_id = (select id from companies order by created_at limit 1) and active)
select s.ad as "Plandaki isim",
       coalesce((select full_name from ppl where ppl.k like lower(translate(s.ad,'ÇĞİIÖŞÜçğıöşü','CGIIOSUcgiosu')) || '%' order by length(k) limit 1), '❌ BULUNAMADI') as "Uygulamadaki kişi"
from src s order by 2 desc, 1;

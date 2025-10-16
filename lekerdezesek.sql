--2harczi
select versenyszam.nev, bajnok.ev from jatekos, versenyszam, bajnok where jatekos.nev = 'Harczi Zsolt' and jatekos.id = bajnok.jatekos_id and versenyszam.id=bajnok.vsz_id
--3vegyes
select ev from bajnok, versenyszam where versenyszam.nev = 'vegyes páros' and bajnok.vsz_id=versenyszam.id order by ev limit 1 
--4letszam
select IF(neme = 1, 'férfi', 'nő'), count(neme) from jatekos group by neme
--5kulfoldiek
select orszag from egyesulet, bajnok where bajnok.egyesulet_id = egyesulet.id and not(orszag = 'Magyarorszag') group by orszag
--6mtk
select jatekos.nev from jatekos, bajnok, egyesulet where bajnok.jatekosid = jatekos.id and bajnok.egyesulet_id = egyesulet.id and egyesulet.nev = 'MTK' group by jatekos.nev order_by jatekos.neme, jatekos.nev
--7egyszer
select jatekos.nev, ev, versenyszam.nev
from bajnok inner join jatekos on jatekos.id = bajnok.jatekos_id inner join versenyszam on versenyszam.id = bajnok.vsz_id
where jatekos.nev in (select jatekos.nev from bajnok inner join jatekos on jatekos.id = bajnok.jatekos_id group by jatekos.nev having count(jatekos.nev) = 1)
order by jatekos.nev;
--8sokaig
select jatekos.nev, max(ev)-min(ev) as kulonbseg
from bajnok inner join jatekos on jatekos.id = bajnok.jatekos_id
group by jatekos.nev
having max(ev)-min(ev)>=10
order by kulonbseg desc;
--9parok
select distinct jatekos.nev
from bajnok inner join jatekos on jatekos.id = bajnok.jatekos_id inner join versenyszam on versenyszam.id = bajnok.vsz_id
where ev in (select ev from bajnok inner join jatekos on jatekos.id = bajnok.jatekos_id inner join versenyszam on versenyszam.id = bajnok.vsz_id where versenyszam.nev = 'vegyes páros' and jatekos.nev = 'Pergel Szandra') and jatekos.nev <> 'Pergel Szandra' and versenyszam.nev = 'vegyes páros';

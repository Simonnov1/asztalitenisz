--2harczi
select versenyszam.nev, bajnok.ev from jatekos, versenyszam, bajnok where jatekos.nev = 'Harczi Zsolt' and jatekos.id = bajnok.jatekos_id and versenyszam.id=bajnok.vsz_id
--3vegyes
select ev from bajnok, versenyszam where versenyszam.nev = 'vegyes páros' and bajnok.vsz_id=versenyszam.id order by ev limit 1 
--4letszam
select IF(neme = 1, 'férfi', 'nő'), count(neme) from jatekos group by neme
--5kulfoldiek
select orszag from egyesulet, bajnok where bajnok.egyesulet_id = egyesulet.id and not(orszag = 'Magyarorszag') group by orszag

-- Sta treba da uradim	SQL naredba
-- Uklonim razmake sa pocetka i kraja	TRIM(grad)
-- Prvo slovo svake reci veliko	INITCAP(grad)
-- Sva slova velika	UPPER(grad)
-- Sva slova mala	LOWER(grad)
-- Zamenim zarez tackom	REPLACE(cena, ',', '.')
-- Pretvorim cenu u broj	CAST(cena AS DECIMAL(12,2))
-- Izbegnem gresku pri konverziji	TRY_CAST(cena AS DECIMAL(12,2))
-- Pretvorim tekst u datum	TO_DATE(datum)
-- Zamenim NULL vrednost	COALESCE(kolicina, 0)
-- Uklonim identicne redove	DISTINCT


create or replace table  workspace.refined_test.kupci as 
select distinct kupac_id,
       initcap(trim(grad))as grad
from workspace.raw_test.kupci
where kupac_id is not null;

create or replace table  workspace.refined_test.proizvodi as 
select distinct proizvod_id,
       initcap(trim(naziv)) as naziv,
       try_cast(cena_din as decimal(12,2)) as cena_din
from workspace.raw_test.proizvodi
where proizvod_id is not null  and try_cast(cena_din as decimal(12,2)) >= 0 ;


create or replace table  workspace.refined_test.porudzbine as 
select distinct  porudzbina_id,
                 kupac_id,
                 TO_DATE(datum) as datum ,
                 lower(trim(status)) as status,
                 cast(izmenjeno as timestamp) as izmenjeno
from workspace.raw_test.porudzbine
where porudzbina_id is not null ;

create or replace table  workspace.refined_test.stavke_porudzbine as 
select distinct porudzbina_id,
       redni_broj,
       proizvod_id,
       try_cast(kolicina as integer) as kolicina
from workspace.raw_test.stavke_porudzbine
where porudzbina_id is not null and  proizvod_id is not null and try_cast(kolicina as integer) > 0 ;

SHOW TABLES IN workspace.refined_test;
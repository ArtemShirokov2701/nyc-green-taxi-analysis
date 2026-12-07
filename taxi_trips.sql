-- Запустите в DuckDB из папки проекта. Исходные файлы лежат в папке data.
create or replace view trips as
select *
from read_parquet('data/green_tripdata_2024-01.parquet');

create or replace view zones as
select *
from read_csv_auto('data/taxi_zone_lookup.csv');

-- Добавляем район посадки и оставляем поездки за январь.
create or replace view joined as
select t.lpep_pickup_datetime as pickup_at,
       t.lpep_dropoff_datetime as dropoff_at,
       z.Borough as borough
from trips t
inner join zones z on t.PULocationID = z.LocationID
where t.lpep_pickup_datetime >= '2024-01-01'
  and t.lpep_pickup_datetime < '2024-02-01'
  and z.Borough in ('Bronx', 'Brooklyn', 'Manhattan', 'Queens', 'Staten Island');

-- Число посадок по районам.
select borough, count(*) as trips
from joined
group by borough
order by trips desc;

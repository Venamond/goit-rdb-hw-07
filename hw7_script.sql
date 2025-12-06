-- Task1
SELECT id,date, YEAR(date) as year, MONTH(date) as month, DAY(date) as day
FROM appdb.orders;

-- Task2
SELECT id,date, DATE_ADD(date, INTERVAL 1 DAY) as nex_date
FROM appdb.orders;

-- Task3
SELECT id,date, UNIX_TIMESTAMP(date) AS unix_timestamp
FROM appdb.orders;

-- Task4
SELECT count(*) AS count_record FROM appdb.orders
WHERE date between '1996-07-10 00:00:00' AND '1996-10-08 00:00:00';

-- Task5
SELECT id,date, JSON_OBJECT('id',id,'date',date) AS json_data
FROM appdb.orders;

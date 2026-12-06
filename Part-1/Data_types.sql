-- 1. Boolean table

create table ticket_sales(
    concert_id int not null primary key,
    avaliable boolean not null
);

-- Here check the tabel structure
select column_name,
    data_type,
    is_nullable,
    column_default
from information_schema.columns
where table_name = 'ticket_sales';

insert into ticket_sales (concert_id,avaliable) 
values 
(100,True),
(101,False),
(102,'t'),
(103,'f'),
(104,'true'),
(105,'false'),
(106,'y'),
(107,'n'),
(108,'yes'),
(109,'no'),
(110,'1'),
(111,'0');

select * from ticket_sales where avaliable = '1';

-- 2. character table

create table char_types(
    id serial primary key,
    a char (4),
    b varchar (16),
    c text
);

insert into char_types (a,b,c) values
(
    'four',
    'Test varchar',
    'This is a test data for the test column'
);

select * from char_types;


-- 3. Integer table

create table albums(
    album_id serial primary key,
    title varchar (255) not null,
    play_time smallint not null,
    library_record int not null
);


ALTER TABLE albums
ALTER COLUMN library_record TYPE BIGINT;

insert into albums (title,play_time,library_record) values ('funhouse',5678,9837934901),
('Dark side of the moon',3428,84984901278);

select * from albums;

-- 4.Floating point table

create table floating_point_test(
    floatn_test float8 not null, -- Here float8 means double precision floating point(Provides approximately 15 decimal digits of precision)
    real_test real not null, -- Here real means single precision floating point(Provides approximately 6 decimal digits of precision)
    numeric_test numeric(3,2) -- 3 = Maximum no of digits and 2 = No of digits after the decimal point
);

insert into floating_point_test (floatn_test,real_test,numeric_test)
values 
(9223372036854775807, 2147483647, 5.36),
(9223372036854775800, 2147483640, 9.99);

select * from floating_point_test;

-- 5.Temporal table
create table temporal_types(
    data_type date,
    time_type time,
    timestamp_type timestamp, -- Here date + time
    timestampz_type timestamptz, -- Here date + time + (ex: +05:30) → UTC offset for India.
    interval_type interval
);

insert into temporal_types (data_type,time_type,timestamp_type,timestampz_type,interval_type)
VALUES
('2000-06-28', '06:23:00', '2016-06-22 19:10:25-07', '2016-06-22 19:10:25-07', '1 year'),
('2010-06-28', '12:32:12', '2016-06-22 19:10:25-07', '2016-06-22 19:10:25-07', '10 years 3 months 5 days');

select * from temporal_types;
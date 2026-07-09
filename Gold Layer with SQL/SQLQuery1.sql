create database Airbnb_DWH

select * from
stg_airbnb

create schema gold

-- create Dimension tables --
-- 1-(Dim_City)

create table gold.City
(
city_id int identity(1,1) primary key,
city_name varchar(20)
)

insert into gold.City(city_name)
select distinct city
from stg_airbnb

select * from gold.City

-- 2-(Dim_WeekType)

create table gold.WeekType
(
weektype_id int identity(1,1) primary key,
week_type varchar(20)
)


insert into gold.WeekType(week_type)
select distinct week_type
from stg_airbnb

select * from gold.WeekType

-- 3-(Dim_Room)

create table gold.RoomType
(
roomtype_id int identity(1,1) primary key,
room_type varchar(20)
)

insert into gold.RoomType(room_type)
select distinct room_type
from stg_airbnb

select * from gold.RoomType

-- 4-(Dim_Property)

create table gold.Property
(
property_id int IDENTITY(1,1) PRIMARY KEY,
bedrooms int,
person_capacity int,
host_is_superhost bit,
multi bit,
biz bit,
premium_listing bit
)

insert into gold.Property(
bedrooms,
person_capacity,
host_is_superhost,
multi,
biz,
premium_listing
)
select distinct  
   bedrooms,
   person_capacity,
   host_is_superhost,
   multi,
   biz,
   premium_listing 
from stg_airbnb

select * from gold.Property


-- 4-(Dim_Location)

create table gold.Location
(
locationID INT IDENTITY(1,1) PRIMARY KEY,
dist float,
metro_dist float,
distance_category varchar(50),
metro_accessibility varchar(50),
lat float,
lng float,
attr_index float,
rest_index float
)

insert into gold.Location
(
dist,
metro_dist,
distance_category,
metro_accessibility,
lat,
lng,
attr_index,
rest_index
)
select distinct
   dist,
   metro_dist,
   distance_category,
   metro_accessibility,
   lat,
   lng,
   attr_index,
   rest_index

from stg_airbnb

-- create Fact Table--

create table gold.Listings
(
listing_id INT IDENTITY(1,1) PRIMARY KEY,

real_sum float,
price_per_person float,

clean_liness_rating float,
guest_satisfaction float,

city_id int,
weektype_id int,
roomtype_id int,
property_id int,
locationID int
)

insert into gold.Listings
(
city_id ,
weektype_id ,
roomtype_id ,
property_id ,
locationID ,

real_sum ,
price_per_person ,
clean_liness_rating ,
guest_satisfaction
)
select 
 city_id,
 weektype_id,
 roomtype_id,
 property_id,
 locationID,

 realSum,
 price_per_person,
 cleanliness_rating,
 guest_satisfaction_overall

from stg_airbnb s 
inner join gold.City c
on s.city = c.city_name
 
inner join gold.WeekType w
on s.week_type = w.week_type

inner join gold.RoomType r
on s.room_type = r.room_type

inner join gold.Property p
on s.bedrooms = p.bedrooms
and s.person_capacity = p.person_capacity
and s.host_is_superhost = p.host_is_superhost
and s.multi = p.multi
and s.biz = p.biz
and s.premium_listing = p.premium_listing

inner join gold.Location l
on s.dist = l.dist
and s.metro_dist = l.metro_dist
and s.distance_category = l.distance_category
and s.metro_accessibility = l.metro_accessibility
and s.lat = l.lat
and s.lng = l.lng
and s.attr_index = l.attr_index
and s.rest_index = l.rest_index

-- FK --> PK Relationships

alter table gold.Listings
add constraint FK_City foreign key(city_id)
references gold.City(city_id);

alter table gold.Listings
add constraint FK_WeekType foreign key(weektype_id)
references gold.WeekType(weektype_id);

alter table gold.Listings
add constraint FK_Room foreign key(roomtype_id)
references gold.RoomType(roomtype_id);

alter table gold.Listings
add constraint FK_Property foreign key(property_id)
references gold.Property(property_id);

alter table gold.Listings
add constraint  FK_Location foreign key(locationID)
references gold.Location(locationID);




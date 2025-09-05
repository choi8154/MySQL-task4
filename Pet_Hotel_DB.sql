create database Pet_Hotel_db;
use Pet_Hotel_db;

create table PetOwners(
owner_id int auto_increment primary key,
name varchar(100),
phone_num int unique
);

create table Pets(
pet_id int auto_increment primary key,
owner_id int,
pet_name varchar(100),
pet_species varchar(100),
foreign key (owner_id) references PetOwners(owner_id)
);

create table Rooms(
room_num int primary key,
price int,
type varchar(30),
status boolean default True
);

create table Reservation(
booking_id int primary key,
room_num int,
pet_id int,
owner_id int,
foreign key (room_num) references Rooms(room_num),
foreign key (pet_id) references Pets(pet_id),
foreign key (owner_id) references PetOwners(owner_id)
);

create table service(
service_id int primary key,
booking_id int,
service_name varchar(50),
price int,
foreign key (booking_id) references Reservation(booking_id)
);
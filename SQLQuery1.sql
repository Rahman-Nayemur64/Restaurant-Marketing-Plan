create database online_restaurent_Management_System_Project

create table Restaurent_manager(

Manager_ID int,
First_Name varchar(15),
Last_Name varchar(15),
Salary int

primary key (Manager_ID)

);

---------- INSERT------------

insert into Restaurent_manager values
('1' , 'Rajib' , 'Hosain' , '1000'),
('2' , 'Akash' , 'Dash' , '2000'),
('3' , 'Fahad' , 'Prodhan' , '3000'),
('4' , 'Siam' , 'Mia' , '4000'),
('5' , 'Naim' , 'Hosain' , '1000')

select* from Restaurent_manager

create table Restaurent_manager_Phone_Number(

Manager_ID int,
Phone_Number int

primary key (Phone_Number)
foreign key (Manager_ID) references Restaurent_manager (Manager_ID)
);

--- INSERT---PHONE----NUMBER----


insert into Restaurent_manager_Phone_Number values
('1' , '01708970432'),
('1' , '01888970432'),
('2' , '01528970432'),
('3' , '01908976632'),
('4' , '01515970432'),
('4' , '01408970432'),
('4' , '01609970432'),
('5' , '01777970432')


select* from Restaurent_manager_Phone_Number
------------------------

create table Branch(

Branch_ID int,
Branch_Name varchar(15),
Branch_Location varchar(20),
Manager_ID int

primary key (Branch_ID)
foreign key (Manager_ID) references Restaurent_manager (Manager_ID)

);

--------------INSERT---------------

insert into Branch values
('1' , 'Sweet Shop' , 'Dhaka' , '5'),
('2' , 'Pizza Hut' , 'Barisal' , '2'),
('3' , 'Sharna House' , 'Comilla' , '3'),
('4' , 'KFC' , 'Sylhet' , '4'),
('5' , 'Burger King' , 'Khulna' , '1')

select* from Branch

create table Branch_Phone_Number(

Branch_ID int,
Phone_Number int

primary key (Phone_Number)
foreign key (Branch_ID) references Branch (Branch_ID)
);

--- INSERT---PHONE----NUMBER----


insert into Branch_Phone_Number values
('1' , '01268970432'),
('1' , '01308970432'),
('2' , '01529704669'),
('3' , '01108976822'),
('4' , '01885990432'),
('4' , '01408240432'),
('4' , '01688970432'),
('5' , '01700011532')


select* from Branch_Phone_Number
--------------------------

create table Chef(

Chef_Id int,
Branch_ID int,
First_Name varchar(15),
Last_Name varchar(15),
Salary int

primary key (Chef_Id)
foreign key (Branch_ID) references Branch (Branch_ID)
);



--------------INSERT------------

insert into Chef values
('101' , '2' , 'Jabir' , 'Ahmed' , '2000'),
('102' , '4' , 'Korim' , 'Rahman' , '4000'),
('103' , '1' , 'Selim' , 'Alom' , '3000'),
('104' , '3' , 'Rohim' , 'Mia' , '5000'),
('105' , '5' , 'Polash' , 'Ahmed' , '6000'),
('106' , '2' , 'Dipto' , 'Roy' , '2000'),
('107' , '2' , 'Jobbar' , 'Rahman' , '2500'),
('108' , '2' , 'Kobir' , 'Ahmed' , '2700'),
('109' , '1' , 'Sakib' , 'Ahmed' , '3000'),
('110' , '1' , 'Rohomot' , 'Hossain' , '2500'),
('111' , '3' , 'Selim' , 'Kazi' , '2000'),
('112' , '4' , 'Naim' , 'Korim' , '5000'),
('113' , '4' , 'Nahid' , 'Ahmed' , '3000'),
('114' , '4' , 'Safayat' , 'Hossain' , '3300'),
('115' , '4' , 'Niloy' , 'Bhuyia' , '2000'),
('116' , '5' , 'Nishat' , 'Alom' , '7900'),
('117' , '5' , 'Polash' , 'Mia' , '5500')


select* from Chef

create table Chef_Phone_Number(

Chef_Id int,
Phone_Number int

primary key (Phone_Number)
foreign key (Chef_Id) references Chef (Chef_Id)
);

--- INSERT---PHONE----NUMBER----


insert into Chef_Phone_Number values
('101' , '01268555432'),
('101' , '01010011532'),
('102' , '01309490432'),
('103' , '01521114669'),
('104' , '01101566822'),
('105' , '01881010432'),
('106' , '01408240432'),
('107' , '01688970432'),
('108' , '01700011112'),
('109' , '01923411532'),
('110' , '01222567832'),
('110' , '01345678932'),
('110' , '01700987654'),
('111' , '01999111532'),
('112' , '0178923332'),
('113' , '01888933532'),
('114' , '01727274352'),
('115' , '01919141532'),
('115' , '01735353532'),
('116' , '01222674153'),
('117' , '01569992232')

select * from Chef_Phone_Number

------------------------

create table Date(

Chef_Id int,
Branch_ID int,
Joining_Date varchar(20),
Resigning_Date varchar(20)

primary key ( Chef_Id, Branch_ID ),
foreign key (Chef_Id) references Chef (Chef_Id),
foreign key (Branch_ID) references Branch (Branch_ID)
);

--- INSERT---DATE----

insert into Date values
('101' , '2' , '1-1-2020' , 'NULL'),
('102' , '4' , '4-10-2020' , '1-1-2023'),
('103' , '1' , '5-2-2022' , 'NULL'),
('104' , '3' , '11-3-2019' , 'NULL'),
('105' , '5' , '3-10-20q8' , 'NULL'),
('106' , '2' , '9-9-2020' , '5-5-2022'),
('107' , '2' , '1-1-2022' , 'NULL'),
('108' , '2' , '1-1-2015' , 'NULL'),
('109' , '1' , '9-3-2020' , 'NULL'),
('110' , '1' , '1-5-2023' , 'NULL'),
('111' , '3' , '7-11-2020' , 'NULL'),
('112' , '4' , '5-12-2020' , 'NULL'),
('113' , '4' , '11-1-2022' , 'NULL'),
('114' , '4' , '12-6-2015' , 'NULL'),
('115' , '4' , '9-6-2011' , 'NULL'),
('116' , '5' , '11-12-2021' , 'NULL'),
('117' , '5' , '18-4-2023' , 'NULL')


select * from Date
------------------

create table Customer(

Customer_ID int,
First_Name varchar(15),
Last_Name varchar(15),
Customer_Location varchar(20)

primary key(Customer_ID)
);

-----INSERT-----


insert into Customer values
('501' , 'Shifat' , 'Khan' , 'Dhaka'),
('502' , 'Sakib' , 'Ahmed' , 'Khulna'),
('503' , 'Durjoy' , 'Rahman' , 'Sylhet'),
('504' , 'Sami' , 'Hossain' , 'Barisal'),
('505' , 'Bashir' , 'Hossain' , 'Rajshahi')

select * from Customer

create table Customer_Phone_Number(

Customer_ID int,
Phone_Number int

primary key (Phone_Number)
foreign key (Customer_ID) references Customer (Customer_ID)
);

--- INSERT---PHONE----NUMBER----

insert into Customer_Phone_Number values
('501' , '01987654320'),
('501' , '01565656252'),
('502' , '01333310432'),
('503' , '01410067669'),
('504' , '01999456122'),
('505' , '01101022032'),
('505' , '01999911972')


select * from Customer_Phone_Number

-------------------

create table Menu(

Food_Id int,
Food_Name varchar (20),
Food_Type varchar (20)

primary key(Food_Id)
);

insert into Menu values
('201' , 'Burger' , 'Fast Food'),
('202' , 'Pizza' , 'Italian Food'),
('203' , 'Noodles' , 'Staple Food'),
('204' , 'Pepsi' , 'Cold Drink'),
('205' , 'Coffee' , 'Drink'),
('206' , 'Pastries' , 'Desert'),
('207' , 'Sweets' , 'Desert'),
('208' , 'French Fries' , 'Fast Food'),
('209' , 'Coca Cola' , 'Drink'),
('210' , 'Pasta' , 'Italian Food'),
('211' , 'Tea' , 'Drink')

select * from Menu

-----------------------

create table Food_Availablity(

Branch_ID int,
Food_Id int,
Food_Price int

primary key( Food_Id, Branch_ID ),
foreign key (Branch_ID) references Branch (Branch_ID),
foreign key (Food_Id) references Menu (Food_Id)

);

-----INSERT-------------

insert into Food_Availablity values 
('1' , '201' , '50'),
('1' , '202' , '100'),
('1' , '204' , '80'),
('1' , '211' , '30'),
('1' , '207' , '80'),

('2' , '201' , '70'),
('2' , '204' , '60'),
('2' , '203' , '50'),
('2' , '208' , '100'),
('2' , '211' , '10'),

('3' , '203' , '90'),
('3' , '205' , '60'),
('3' , '206' , '150'),
('3' , '207' , '100'),
('3' , '209' , '80'),
('3' , '210' , '120'),
('3' , '211' , '10'),

('4' , '203' , '75'),
('4' , '205' , '55'),
('4' , '208' , '85'),
('4' , '211' , '45'),
('4' , '202' , '75'),

('5' , '201' , '55'),
('5' , '202' , '95'),
('5' , '203' , '35'),
('5' , '206' , '105'),
('5' , '207' , '150'),
('5' , '209' , '55'),
('5' , '210' , '65'),
('5' , '211' , '35')


select * from Food_Availablity

-------------------

create table Food_Maker(

Chef_Id int,
Food_Id int

primary key( Food_Id, Chef_Id  ),
foreign key (Chef_Id ) references Chef ( Chef_Id ),
foreign key (Food_Id) references Menu (Food_Id)

);


-----INSERT-------------

insert into Food_Maker values 
('103' , '201'),
('103' , '204'),
('109' , '202'),
('109' , '207'),
('109' , '211'),
('110' , '207'),


('101' , '201'),
('101' , '203'),
('106' , '208'),
('107' , '204'),
('107' , '211'),
('108' , '201'),
('108' , '208'),

('104' , '203'),
('104' , '205'),
('104' , '206'),
('104' , '207'),
('111' , '209'),
('111' , '207'),
('111' , '210'),
('111' , '211'),

('102' , '203'),
('112' , '205'),
('112' , '208'),
('113' , '203'),
('113' , '208'),
('114' , '211'),
('114' , '205'),
('114' , '208'),
('115' , '202'),
('115' , '203'),

('105' , '201'),
('105' , '202'),
('105' , '203'),
('116' , '206'),
('116' , '207'),
('117' , '210'),
('117' , '211'),
('117' , '206')


select * from Food_Maker

-----------------------


create table Delivary_Man(

Delivary_Man_ID int,
First_Name varchar(15),
Last_Name varchar(15),
Salary int

primary key( Delivary_Man_ID  )
);

--- INSERT------

insert into Delivary_Man values
('301' , 'Akib' , 'Hosain' , '1000'),
('302' , 'Rahat' , 'Mia' , '2000'),
('303' , 'Niaj' , 'Rahman' , '3000'),
('304' , 'Mumin' , 'Hossain' , '4000'),
('305' , 'Naim' , 'Mia' , '1000')

select * from Delivary_Man

---------------------

create table Delivary_Man_Phone_Number(

Delivary_Man_ID int,
Phone_Number int

primary key (Phone_Number)
foreign key (Delivary_Man_ID) references Delivary_Man (Delivary_Man_ID)
);

--- INSERT---PHONE----NUMBER----


insert into Delivary_Man_Phone_Number values
('301' , '01654104322'),
('301' , '01215467132'),
('302' , '01999999932'),
('303' , '01908610273'),
('304' , '01111155552'),
('304' , '01123335122'),
('304' , '01603629105'),
('305' , '01876234102')


select * from  Delivary_Man_Phone_Number
--------------------

create table Order_List(

Order_ID int,
Customer_ID int,
Time varchar (20),
Date varchar (20)

primary key(Order_ID),
foreign key (Customer_ID) references Customer (Customer_ID)

);

--- INSERT------

insert into Order_List values
('401' , '501' , '10:40 am' , '1-1-2023'),
('402' , '502' , '12:45 pm' , '1-5-2023'),
('403' , '503' , '9:40 am' , '3-1-2023')

select * from  Order_List

-------------------

create table Order_Branch(

Order_ID int,
Branch_ID int


primary key( Order_ID, Branch_ID),
foreign key (Order_ID) references Order_List (Order_ID),
foreign key (Branch_ID) references Branch (Branch_ID)
);


--- INSERT------

insert into Order_Branch values
('401' , '1'),
('401' , '3'),
('402' , '2'),
('403' , '1'),
('403' , '3'),
('403' , '5')


select * from Order_Branch

--------------------

create table Order_Food(

Order_ID int,
Food_Id int

primary key( Order_ID, Food_Id),
foreign key (Order_ID) references Order_List (Order_ID),
foreign key (Food_Id) references Menu (Food_Id)
);

--- INSERT------

insert into Order_Food values
('401' , '201'),
('401' , '204'),
('401' , '206'),
('401' , '211'),

('402' , '201'),
('402' , '208'),
('402' , '211'),
('402' , '204'),

('403' , '201'),
('403' , '206'),
('403' , '210')


select * from Order_Food
------------------------------

create table Payment(

Payment_Id int,
Order_ID int,
Status varchar(10),
Time varchar (20),
Date varchar (20),
Delivary_Man_ID int

primary key( Payment_Id )
foreign key (Order_ID) references Order_List (Order_ID),
foreign key (Delivary_Man_ID) references Delivary_Man (Delivary_Man_ID)
);

------INSERT-------------

insert into Payment values
('801' , '401' , 'PAID' , '11:55' , '1-1-2023' , '301'),
('802' , '403' , 'PAID' , '12:55' , '3-1-2023' , '302')

select * from  Payment
----------------------------

create table Review(

Customer_ID int,
Branch_ID int,
Food_Id int,
Rating int,--  Here Ratintg is ( 0 to 10)
Time varchar (20),
Date varchar (20),
comments varchar (100)

primary key( Customer_ID, Branch_ID , Food_Id ),
foreign key (Customer_ID) references Customer (Customer_ID),
foreign key (Branch_ID) references Branch (Branch_ID),
foreign key (Food_Id) references Menu (Food_Id)
);

-----INSERT-------------

insert into Review values
( '501' , '1' , '204' , '8' , '10:30-am' , '1-1-2022' , 'It was delicious'),
( '501' , '1' , '211' , '4' , '11:30-am' , '5-1-2022', 'It was nice'),
( '501' , '3' , '207' , '10' , '9:30-am' , '1-1-2022' , 'It was awesome'),

( '503' , '4' , '202' , '9' , '10:30-am' , '1-1-2022' , 'It was tasty'),
( '503' , '1' , '204' , '10' , '11:30-am' , '1-9-2022' , 'It was very nice'),
( '503' , '2' , '201' , '4' , '10:30-am' , '1-1-2022' , 'It was quite good'),

( '502' , '5' , '207' , '8' , '12:30-pm' , '6-7-2022' , 'It was sweet'),
( '502' , '4' , '205' , '2' , '10:30-am' , '1-1-2022' , 'It was worst'),
( '502' , '1' , '211' , '6' , '12:30-pm' , '6-7-2022' , 'It was average'),
( '502' , '2' , '208' , '10' , '8:30-pm' , '5-7-2022' , 'It was price worthy')


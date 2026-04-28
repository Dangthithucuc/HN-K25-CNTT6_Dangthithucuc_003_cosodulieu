create database  test2;
  use test2;
   create table users (
   user_id varchar(5) primary key,
   full_name varchar(100) not null,
   email varchar(100) unique,
   phone varchar(100) not null,
   account_type varchar(50) not null,
   join_date date  not null
   );
   create table Auction_Items (
   item_id varchar(5) primary key,
   item_name varchar(100)  not null,
   category varchar(50)  not null,
   start_price decimal(15,2)  not null,
   end_time datetime  not null,
   status varchar(20)  not null
   
   );
    create table bids (
    bid_id int primary key auto_increment,
    item_id varchar(5)  not null,
    user_id varchar(5)  not null,
    bid_amount decimal(15,2)  not null,
    bid_time datetime  not null,
   foreign key (item_id) references Auction_Items(item_id),
     foreign key (user_id) references  users(user_id)
    );
    create table winners (
    winner_id int primary key auto_increment,
    item_id varchar(5) unique,
    user_id varchar(5)  not null,
    final_price decimal(15,2)  not null,
    win_date date  not null,
    foreign key (item_id) references Auction_Items(item_id),
    foreign key (user_id) references users(user_id)
    );
    -- caau 2
    alter table bids add constraint
    unique_bid unique ( item_id,user_id);
    -- cau 3
    insert into users values
('U01', 'Nguyễn Anh Quân', 'quan.na@gmail.com', '0912345678', 'Premium', '2025-01-10'),
('U02', 'Trần Minh Tú', 'tu.tm@gmail.com', '0987654321', 'Standard', '2025-02-15'),
('U03', 'Lê Thu Thủy', 'thuy.lt@gmail.com', '0978123456', 'Premium', '2025-03-20'),
('U04', 'Phạm Gia Bảo', 'bao.pg@gmail.com', '0909876543', 'Standard', '2025-04-12');

insert into Auction_Items values
('I01', 'Rolex Datejust 1970', 'Jewelry', 50000000, '2025-11-20 20:00:00', 'Active'),
('I02', 'Tranh sơn dầu Phố Cổ', 'Art', 15000000, '2025-11-21 18:00:00', 'Active'),
('I03', 'Macbook Pro M3 Max', 'Tech', 35000000, '2025-11-15 10:00:00', 'Closed'),
('I04', 'Rượu vang đỏ 1990', 'Collectible', 10000000, '2025-12-05 21:00:00', 'Active');
insert into bids values
(1, 'I01', 'U01', 55000000, '2025-11-10 09:00:00'),
(2, 'I02', 'U02', 16000000, '2025-11-10 10:30:00'),
(3, 'I01', 'U03', 60000000, '2025-11-11 14:00:00'),
(4, 'I03', 'U04', 36000000, '2025-11-12 08:00:00'),
(5, 'I02', 'U01', 17500000, '2025-11-12 15:20:00');
-- cau 4
 update Auction_Items 
 set start_price = start_price * 1.15
 where item_id = 'I01';
 -- cau 5
 update users
 set account_type = 'VIP'
 where user_id = 'U02';
 -- cau 6
 delete from bids 
 where bid_amount < 15000000;
 -- cau 7
 alter table bids add constraint 
 check_bid_amount check (bid_amount > 0);
 -- cau 8
 alter table Auction_Items modify column 
 status varchar(20) default 'active';
 -- cau 9
   alter table users add column location varchar(100);
   -- cau 10
   select *
   from Auction_Items 
   where category in ('Tech', 'Jewelry');
   -- cau 11
   select full_name,email
   from users
   where full_name like '%a%';
   -- cau 12 
   select item_id, item_name, end_time
   from Auction_Items
   order by end_time asc;
   -- cau 13
   select *
   from Auction_Items
   order by start_price desc limit 3;
   -- cau 14
   select  item_name, category
   from Auction_Items
   limit 1,2;
   -- cau 15
   update Auction_Items
   set  start_price = start_price  * 0.9
   where hour(end_time) < 12;
   -- cau 16
   select lower(full_name) 
   from users;
  
   -- cau 20 
   select item_id, sum(bid_amount) as total_bid_amount
   from bids
   group by item_id;

   
   
   
 






    
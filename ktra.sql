create database hackathon1;
use hackathon1;

-- PHẦN 1
create table Games(
   game_id varchar(5) primary key not null,
   game_name varchar(100) not null unique,
   genre varchar(50) not null,
   developer varchar(100) not null
);

create table Matches(
   match_id varchar(5) primary key not null,
   game_id varchar(5) not null,
   arena_name varchar(50) not null,
   start_time datetime not null,
   entry_fee decimal(10, 2) not null check(entry_fee >= 0),
   foreign key (game_id) references Games (game_id)
);

create table Players(
   player_id varchar(5) primary key not null,
   nickname varchar(100) not null,
   email varchar(100) not null unique,
   rank_level varchar(50) not null
);

create table Registrations(
   reg_id int primary key not null auto_increment,
   match_id varchar(5),
   player_id varchar(5),
   team_name varchar(50) not null,
   `status` varchar(20) not null default('Pending'),
   foreign key (match_id) references Matches (match_id),
   foreign key (player_id) references Players (player_id)
);

insert into Games (game_id, game_name, genre, developer)
values
('G01', 'League of Legends', 'MOBA', 'Riot'),
('G02', 'Valorant', 'FPS', 'Riot'),
('G03', 'DOTA 2', 'MOBA', 'Valve'),
('G04', 'CS2', 'FPS', 'Valve');

insert into Matches (match_id, game_id, arena_name, start_time, entry_fee)
values
('S01', 'G01', 'Stadium A', '2025-11-10-18:00:00', 5000000),
('S02', 'G02', 'Studio B', '2025-11-10-20:00:00', 3000000),
('S03', 'G01', 'Stadium A', '2025-11-11-9:00:00', 2000000),
('S04', 'G04', 'Online Server', '2025-11-12-14:00:00', 1500000);

insert into Players (player_id, nickname, email, rank_level)
values
('P01', 'Faker', 'faker@t1.com', 'Challenger'),
('P02', 'TenZ', 'tenz@sentinels.com', 'Radiant'),
('P03', 'S1mple', 'simple@navi.com', 'Global Elite');

insert into Registrations (match_id, player_id, team_name, `status`)
values
('S01', 'P01', 'T1', 'Confimed'),
('S02', 'P02', 'Sentinels', 'Confimed'),
('S01', 'P03', 'NAVI', 'Canceled'),
('S04', 'P01', 'T1', 'Confimed'),
('S03', 'P02', 'Mix Team', 'Pending');

set SQL_SAFE_UPDATES =0;

-- tăng 15% tiền cho trận S01
update Matches set entry_fee = entry_fee * 1.15
where match_id = 'S01';

-- sửa rank cho faker
update Players set rank_level = 'Legendary'
where nickname = 'Faker';

-- xoá đăng ký có trạng thái canceled
delete from Registrations 
where `status` = 'Canceled';

-- thêm cột quốc tịch
ALTER TABLE Players
ADD nationality VARCHAR(50);

-- PHẦN 2
-- lấy các game moba
select * from Games
where genre = 'MOBA';

-- người chơi có chữ e trong tên
select nickname, email
from Players
where nickname like '%e%';

-- danh sách trận đấu xếp theo thời gian
select match_id, arena_name, start_time
from Matches
order by start_time desc;

-- 3 trận nhiều tiền nhất
select * from Matches
order by entry_fee asc
limit 3;

-- loải bỏ game đầu lấy 2 game tiếp theo
select game_name, genre
from Games
limit 2 offset 1;

-- giảm 10% cho online sẻver
update Matches
set entry_fee  = entry_fee * 0.8
where arena_name = 'Online Server';

-- in hoa tên
update Players
set nickname  = UPPER(nickname);

-- xoá trận có phí = 0
delete from Matches
where entry_fee = 0;

-- PHẦN 3
-- đơn đăng ký
select r.reg_id, p.nickname, g.game_name, r.team_name
from Registrations r
join Players p on r.player_id = p.player_id
join Matches m on r.match_id = m.match_id
join Games g on m.game_id = g.game_id
where r.`status` = 'Confirmed';

-- game + thời gian
select g.game_name, m.start_time
from Games g
left join Matches m on g.game_id = m.game_id;

-- tổng số đơn thạng thái
select `status`, COUNT(*) as total
from Registrations
group by status;

-- trận có phí < trung bình
select * from Matches
where entry_fee < (
     select avg(entry_fee) 
     from Matches
);


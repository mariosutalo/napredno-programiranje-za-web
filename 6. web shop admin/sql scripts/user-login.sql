drop table if exists user;
create table user (
 id int primary key auto_increment,
 email varchar(255) not null unique,
 full_name varchar(255) not null,
 role enum('admin', 'user') not null default 'user',
 password_hash char(64) not null,
 created_at datetime not null default current_timestamp
);

alter table session
add column user_id int null,
add constraint fk_session_user_id
foreign key (user_id) references user(id) on delete cascade;

insert into user (email, full_name, role, password_hash)
values ('mario.sutalo@gmail.com', 'Mario Šutalo', 'admin', sha2('Admin123!', 256));

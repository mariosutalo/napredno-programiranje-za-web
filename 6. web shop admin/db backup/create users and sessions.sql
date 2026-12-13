-- users + login sessions (database: shop)
-- password is stored as sha2(password, 256), no salt
-- seeded accounts:
--   admin: mario.sutalo@gmail.com / Admin123!
--   user : user@example.com / User123!

use shop;

create table users (
  id int primary key auto_increment,
  email varchar(255) not null unique,
  full_name varchar(255) not null,
  role enum('user', 'admin') not null default 'user',
  password_hash char(64) not null,
  created_at datetime not null default current_timestamp,
  updated_at datetime not null default current_timestamp on update current_timestamp
);

create table user_session (
  token_hash char(64) primary key,
  user_id int not null,
  created_at datetime not null default current_timestamp,
  last_activity_at datetime not null default current_timestamp on update current_timestamp,
  expires_at datetime not null,
  foreign key (user_id) references users (id) on delete cascade
);

insert ignore into users (email, full_name, role, password_hash)
values ('mario.sutalo@gmail.com', 'Mario Šutalo', 'admin', sha2('Admin123!', 256));

insert ignore into users (email, full_name, role, password_hash)
values ('user@example.com', 'Demo User', 'user', sha2('User123!', 256));

-- login query (node: crypto.createHash('sha256').update(password).digest('hex'))
-- select id, email, role from users where email = ? and password_hash = sha2(?, 256);

-- new session after login (token from crypto.randomBytes(32).toString('hex'), store only its hash):
-- insert into user_session (token_hash, user_id, expires_at) values (sha2(?, 256), ?, date_add(now(), interval 7 day));
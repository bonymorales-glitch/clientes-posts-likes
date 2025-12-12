-- creacion de la base de datos
create database blog_db;

-- creacion de la tabla users

create table users (
id serial primary key,
firt_name varchar (100),
last_name varchar (100),
email varchar (100),
fecha_nacimiento int
);

-- creacion de la tabla posts

create table posts (
id serial primary key,
title varchar (100),
text varchar (100),
user_id int references users(id)
);

--creacion de la tabla likes

create table likes (
id serial primary key,
user_id int references users(id),
post_id int references posts(id)
);

-- mostrar todos los usuarios

select * from users;

-- se insertaron los usuarios

insert into users (firt_name, last_name, email, fecha_nacimiento) values 
('gloria','pulido','pulido@hotmail.com',1965),
('marcela','lozada','marcela@hotmail.com',1950),
('pedro','dominguez','dominguez25@hotmail.com',1985),
('jorge','palomino','jorge58@hotmail.com',1970)
;

-- se insertaron los post

insert into posts (title, text, user_id) values 
('aprende java','java es lenguaje de programacion',1),
('arroz con pollo','crear alimento saludable',2),
('pintura','aprende a pintar al oleo',3),
('dibujo','aprende a dibujar a lapiz',4),
('muebles madera','aprender a fabricar muebles',4),
('plantas','aprender a cuidar plantas',1)
;

-- mostrar todos los posts

select * from posts;

-- se crearon 5 likes

insert into likes (user_id, post_id) values (1,12), (2,8), (3,11), (3,12), (2,12), (4,7);

-- mostrar todos los likes

select * from likes;

-- trae todos los posts y la informacion del usuario
select * from users inner join posts on users.id = posts.user_id;


-- trae todos los posts, con informacion de los usuarios que les dieron like

select * from posts inner join users on posts.user_id = users.id;

select posts.title, posts.text, users.firt_name, users.last_name from posts inner join users on posts.user_id = users.id;
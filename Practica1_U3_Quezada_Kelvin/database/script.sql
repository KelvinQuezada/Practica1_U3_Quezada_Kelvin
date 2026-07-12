
CREATE TABLE usuarios (
    id SERIAL PRIMARY KEY,
    nombre TEXT NOT NULL,
    correo TEXT NOT NULL,
    password TEXT NOT NULL,
    id_rol INTEGER NOT NULL,
    CONSTRAINT fk_rol 
    FOREIGN KEY (id_rol) 
    REFERENCES roles(id)
);

CREATE TABLE productos(
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(150) NOT NULL,
    descripcion TEXT,
    precio NUMERIC(10,2) NOT NULL,
    stock INTEGER NOT NULL,
    imagen TEXT
);

CREATE TABLE roles(
    id SERIAL PRIMARY KEY,
    nombre VARCHAR(20) NOT NULL UNIQUE
);

insert into roles (nombre) values ('ADMIN'),('USER');


//agregar roles 
Alter table usuarios
ADD COLUMN id_rol INTEGER,
ADD CONSTRAINT fk_rol FOREIGN KEY (id_rol) REFERENCES roles(id);
//insertamos los roles

select u.id,u.nombre,u.correo,u.password, r.nombre from usuarios u
inner join roles r on u.id_rol = r.id;
//actualizar usuarios 
update usuarios set id_rol=1 where id=1
update usuarios set id_rol=2 where id=2
update usuarios set id_rol=3 where id=3
//actualizar correo
update usuarios set nombre='admin',correo='admin@gmail.com' where id=1
update usuarios set nombre='cliente',correo='cliente@gmail.com' where id=3
update usuarios set nombre='vendedor',correo='vendedor@gmail.com' where id=2

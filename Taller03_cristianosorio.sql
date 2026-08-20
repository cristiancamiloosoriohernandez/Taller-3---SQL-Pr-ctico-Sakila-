USE SAKILA; # Conexión a la base de datos #

## 1. SELECT Y WHERE ##

SELECT * FROM customer; # Visualizar todos los datos de la tabla #
select first_name, last_name from customer; # Mostrar nombre y apellido de todos los clientes #

SELECT * FROM film # Seleccionar tabla a filtrar #
where length > 120; # Peliculas con duración mayor a 120 minutos #

## 2. ORDER BY ##

SELECT * FROM customer # Seleccionar tabla a filtrar #
order by last_name asc; # Ordenar clientes por apellido en orden alfabetico de la A a la Z #

SELECT * FROM film # Seleccionar tabla a filtrar #
order by length desc # ordenar de mmayor a menor #
limit 5; # limitar a los 5 primeros datos #

## 3. INNER JOIN ##

SELECT * FROM PAYMENT; # Visualizar todos los datos de la tabla #
select payment.amount, payment.payment_date, customer.first_name, customer.last_name from payment # Filtrar columnas de la tabla principal #
join customer on payment.customer_id = customer.customer_id; # Unir tabla de información adicional a la tabla principal #

SELECT * FROM RENTAL; # Visualizar todos los datos de la tabla #
SELECT * FROM INVENTORY; # Visualizar todos los datos de la tabla #
SELECT * FROM FILM; # Visualizar todos los datos de la tabla #
select film.film_id, film.title, rental.rental_id from inventory # Seleccionar columnas a filtrar de la tabla en comun #
join film on inventory.film_id = film.film_id # Unir tabla de información a tabla principal #
join rental on inventory.inventory_id = rental.inventory_id; # Tabla de información a tabla principal #

## 4. LEFT JOIN ##

SELECT * FROM CUSTOMER; # Visualizar todos los datos de la tabla #
SELECT * FROM PAYMENT; # Visualizar todos los datos de la tabla #
select customer.first_name, customer.last_name, payment.amount from customer # Filtrar columnas de la tabla principal #
join payment on payment.customer_id = customer.customer_id # Unir tabla de información adicional a la tabla principal #
where amount = 0; # Filtrar información donde el pago sea igual a cero #

SELECT * FROM FILM; # Visualizar todos los datos de la tabla #
SELECT * FROM FILM_ACTOR; # Visualizar todos los datos de la tabla #
select title, length FROM film as f # Seleccionar columnas a visualizar de la tabla principal y asignarle un alias # 
left join film_actor as sa on f.film_id = sa.film_id # Unir la tabla de informnación adicional y asignarle un alias #
where sa.actor_id is null; # Filtrar información donde el campo de actor sea nulo/vacio #

## 5. INSERT, UPDATE, DELETE (Data definition language) ##

SELECT * FROM ACTOR; # Visualizar todos los datos de la tabla #
insert into actor (first_name, last_name) # Indicar campos donde insertar datos #
values ("camilo", "osorio"); # Escribir datos a insertar #
select * from actor; # Verificar datos insertados #

update actor # Seleccionar tabla a actualizar #
set # Indica las columnas a actualizar #
first_name = "cristian camilo", # indicar campo y valores nuevos #
last_name = "osorio hernandez" # indicar campo y valores nuevos #
where actor_id = "201"; # indicar posición #
select * from actor; # verificar actualización #

delete from actor
where
actor_id = "201";
select * from actor;

## 6. Consultas avanzadas ##

select customer_id, sum(amount) from payment # Seleccionar columna a filtrar y columna a operar de la tabla #
group by customer_id # Agrupar por coluumna a filtrar #
order by sum(amount) desc # ordenar de mayor a menor #
limit 5; # Limitar el resultado a los 5 primeros datos #

select f.film_id, f.title, count(r.rental_id) as a from film f # Seleccionar columnas a filtrar y contar la columna de interes, crear un alias para la tabla resultante y la tabla principal #
join inventory i on f.film_id = i.film_id # Unir tabla de información adicional #
join rental r on i.inventory_id = r.inventory_id # Unir tabla de información adicional #
group by f.film_id, f.title # Agrupar resultados por columnas de interes #
order by a desc # Ordenar de mayor a menor #
limit 5; # Limitar el resultado a las 5 primeras #
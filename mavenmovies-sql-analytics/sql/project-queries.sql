-- Query for soln_1.1 --

select monthname(rental_date) as Rental_Months, year(rental_date) as Rental_Year,
count(rental.rental_id) as Rental_Count, category.name as Category,
sum(payment.amount) as Revenue from rental
inner join inventory
on rental.inventory_id = inventory.inventory_id
inner join film_category
on inventory.film_id = film_category.film_id
inner join category
on film_category.category_id = category.category_id
inner join payment
on payment.rental_id = rental.rental_id
group by Rental_Months, Rental_Year, category.name
order by Rental_Months, Rental_Year, Rental_Count desc ;

-- Query for soln_1.2 --

select date_format(rental_date, '%H') as Hours, count(rental.rental_id) as Rental_Count, category.name as Category,
sum(payment.amount) as Revenue from rental
inner join inventory
on rental.inventory_id = inventory.inventory_id
inner join film_category
on inventory.film_id = film_category.film_id
inner join category
on film_category.category_id = category.category_id
inner join payment
on payment.rental_id = rental.rental_id
group by Hours, Category
order by Hours ;

-- Query for soln_2.1 --

select title, category.name as Category, count(rental.rental_id) as Rental_Count, 
sum(payment.amount) as Sale_Amount from rental
inner join inventory
on inventory.inventory_id = rental.inventory_id
inner join payment
on payment.rental_id = rental.rental_id
inner join film 
on film.film_id = inventory.film_id
inner join film_category
on film_category.film_id = inventory.film_id
inner join category
on category.category_id = film_category.category_id
group by title, Category
order by Rental_count desc 
limit 10 ;

-- Query for soln_2.2 --

select category.name as Category, count(rental.rental_id) as Rental_Count,
 sum(payment.amount) as Sale_Amount from rental
inner join inventory
on inventory.inventory_id = rental.inventory_id
inner join payment
on payment.rental_id = rental.rental_id
inner join film_category
on film_category.film_id = inventory.film_id
inner join category
on category.category_id = film_category.category_id
group by Category 
order by Rental_Count desc ;

-- Query for soln_3.1 --

select store.store_id as Store, city, country,
category.name as Category, rating,  sum(amount) as Revenue from payment
inner join staff
on staff.staff_id = payment.staff_id
inner join store 
on store.store_id = staff.store_id
inner join address
on address.address_id = store.address_id
inner join city
on address.city_id = city.city_id
inner join country
on country.country_id = city.country_id
inner join rental
on rental.rental_id = payment.rental_id
inner join inventory
on inventory.inventory_id = rental.inventory_id
inner join film
on film.film_id = inventory.film_id
inner join film_category
on film_category.film_id = film.film_id
inner join category
on category.category_id = film_category.category_id
group by Store.store_id, Category, rating
order by store.store_id ;

-- Query for soln_3.2 --

select rental.staff_id as Staff, concat(staff.first_name, ' ', staff.last_name) as Full_Name,
count(rental.rental_id) as Sales_Count, sum(payment.amount) as Sales_Amount from rental
inner join staff
on rental.staff_id = staff.staff_id
inner join payment
on payment.rental_id = rental.rental_id
group by Staff ;


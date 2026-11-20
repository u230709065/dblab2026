use movie_db;
# 1. Show the films with a budget greater than $10 million and a ranking lower than 6
select title,budget,ranking from movies where budget>10000000 and ranking<6 ;


# 2. Show the action films with a rating higher than 8.8, produced after 2009.
select movies.title , rating , year 
from movies m
join genres g on m.movie_id=g.movie_id 
where g.genre_name="Action" and m.rating >8.8 and m.year >2009;

# 3. Show the drama films with a duration of more than 150 minutes and more than 2 Oscars.
select title , duration , oscars 
from movies m 
join genres g on m.movie_id=g.movie_id
where g.genre_name="Drama" and m.duration>150 and oscars>2 ;

select title , duration , oscars 
from movies
where duration > 150 and oscars>2
and movie_id in(select movie_id from genres where genre_name='Drama');

# 4. Show the thriller films whose budget is greater than 25 million$.
select movies.movie_id , title ,budget
from movies
where budget > 25000000 and movies.movie_id in(select movie_id from genres where genre_name="Thriller");

select movies.movie_id , movies.title , movies.budget 
from movies
join genres  on movies.movie_id = genres.movie_id 
where movies.budget>25000000 and genres.genre_name="Thriller";


# 5. Show the drama films whose language is Italian and produced between 1990-2000.		 
select m.movie_id, m.title , m.year , g.genre_name , l.language_name
from movies m
join genres g on m.movie_id = g.movie_id
join languages l on m.movie_id = l.movie_id 
where l.language_name="Italian" and g.genre_name="Drama" and m.year between 1900 and 2000  ;




# 6. Show the Quentin Tarantino films which have more than 500000 votes and produced before 2000.	 
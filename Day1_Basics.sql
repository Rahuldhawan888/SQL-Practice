use dap37;
select * from students;
# Comment ( Which are not executed )
-- ( Which are not executed )

-- Create new database :-

-- create database dap37;

-- if exists / if not exists
create database if not exists dap37;

create database if not exists testing;

-- Drop database
drop database if exists testing;
drop database if exists netflix_titles;
-- Load Database
show databases;

use dap37;

-- CREATE TABLE AS STUDENTS:-
CREATE TABLE IF NOT EXISTS students (
    student_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(30) NOT NULL,
    age INT(3) NOT NULL,
    gender VARCHAR(6) NOT NULL,
    email VARCHAR(50) NOT NULL UNIQUE,
    phone CHAR(10) NOT NULL UNIQUE,
    city VARCHAR(30),
    address TEXT,
    create_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

describe students;
create table if not exists students(
-- column name , data type , size and key constraint ( optional )
students_id int primary key auto_increment ,
name varchar(30) 
);

# ALTER COMMANDS 
-- Add new columns
-- Drop existing columns
-- Rename tables or columns
-- Modify ( changed data type , size and key constraints )

-- Add new Columns:-
alter table students add column status bool default false;
alter table students add column pincode int(10) not null;

-- Rename tables or columns:-
alter table students rename column students_id to id;


-- rename tables or columns:-
rename table students TO new_students;


-- Modify ( changed data type , size and key constraints ):-
alter table new_student
modify age varchar(10);

-- Create new table as customer , product and orders --
 -- column name , date type , size and key Constraint ( Optional )
 
 -- Load Database
show databases;

 USE dap37;

CREATE TABLE IF NOT EXISTS customer_info1 (
customer_id INT PRIMARY KEY AUTO_INCREMENT,
name VARCHAR(30) NOT NULL,
age INT(3)not null check(age > 18),
email VARCHAR(30) not null UNIQUE,
contact CHAR(10) not null unique,
gender VARCHAR(10) not null check (gender in ('Male','Female','Other')),
city VARCHAR(100) not null check (city in ("Noida",'Delhi','Kohat Enclave','Faridabad')),
address varchar(100) default'abc address',
create_at datetime default current_timestamp
); 
 
describe customer_info1;

-- Add new Columns
alter table customer_info1 add column status bool default false;
alter table customer_info1 add column Payment_method varchar(50) not null default 'UPI';

use dap37; 
-- load database

select * from customer_info1;

describe customer_info1;

-- add rows into the customers_info1 table

insert into customer_info1()
values(101,'rahul',20,'rahuldhawan87@gmail.com','1234567891','Male',"Noida",
'abc address',current_timestamp(),0,"UPI"),

(102,'Amit',21,'amit@gmail.com','0864213578','Male',"Delhi",
'abc address',current_timestamp(),1,"UPI");

  use dap37;
 
 select * from customer_info1;
 select * from insurance;
  
 -- Read / Fetch /Get / select 
 
 -- fetch data from the specific column --
 
 select name,age,contact,city,payment_method from customer_info1;
 
 select age,bmi,smoker,sharges from insurance; 
 
 -- count the table no. of record 
 select count(*) from insurance;
 
 # from => join => where => group by => having => select => alter =>
 # order by => limit => offset
 
 # count the table no of record 
 -- it count also null (column) value like age etc
 
 select count(*) from insurance;
 
 select count(*) from customer_info1;
 select count(age) from customer_info1;
 
 -- fetch unique / distinct value 
 
 alter table insurance rename column cildren to children;
 
 select distinct children from insurance;
 
 -- count the unique region? 
 select count(distinct region) from insurance;
 
 -- count the total numbler of unique age of patients ?
 select count( distinct age )from insurance;
 
 -- fetch the distinct smoker and gender?
 select distinct smoker from insurance;
 select distinct gender from insurance;
 select distinct children from insurance;
 -- both together 
 select distinct smoker and gender from insurance;
 
 -- Order by , Sorted ( Ascending / Descending )
-- Ascending => Lowest to Highest ( A - Z ) --> ASC
-- Descending => Highest to Lowest ( Z - A ) --> DESC 
select * from insurance;

select * from insurance order by charges; -- by default => asc means ascending
select * from insurance order by charges asc; -- asc means ascending

select * from insurance order by charges desc; -- desc means descending

-- limit ( means fetch fews rows )

-- Find the top 5 highest medical charges ?
select * from insurance order by charges desc limit 5;

-- Find the top 5 lowest age records?
select * from insurance order by age asc limit 5 ;

-- Fetch the top 3 Highest / Lowest BMI records ?
select * from insurance order by bmi desc limit 3;
select * from insurance order by bmi asc limit 3;
-- Fetch the top 3 Highest / Lowest BMI and charges records ? 
select * from insurance order by charges desc ,bmi asc limit 3;
select * from insurance order by charges asc ,bmi desc limit 3;

-- Fetch the top 10 Highest / Lowest children and age  records ?
select * from insurance order by children asc, age desc limit 10;
select * from insurance order by children desc, age asc limit 10;
-- Offset means skip the number of rows ....

-- Find the second or third Highest medical charges ?

select * from insurance order by charges desc limit 1 offset 1;
select * from insurance order by charges desc limit 1 offset 2;

-- Fetch the 3rd Highest / Lowest BMI records ?
select * from insurance order by bmi desc limit 1 offset 2;
select * from insurance order by bmi asc limit 1 offset 2;

drop table if exists netflix;
-- Fetch the last or first records
select * from insurance;
select * from customer_info1;
select * from ecommerce_orders;

select * from insurance limit 1;

select count(*) from insurance ;
select * from insurance limit 1 offset 1337; 

CREATE TABLE netflix (
    show_id VARCHAR(20),
    type VARCHAR(20),
    title TEXT,
    director TEXT,
    cast TEXT,
    country TEXT,
    date_added VARCHAR(50),
    release_year INT,
    rating VARCHAR(20),
    duration VARCHAR(30)
);
INSERT INTO netflix (`show_id`, `type`, `title`, `director`, `cast`, `country`, `date_added`, `release_year`, `rating`, `duration`) VALUES
('s1', 'Movie', 'Dick Johnson Is Dead', 'Kirsten Johnson', NULL, 'United States', 'September 25, 2021', '2020', 'PG-13', '90 min'),
('s2', 'TV Show', 'Blood & Water', NULL, 'Ama Qamata, Khosi Ngema, Gail Mabalane, Thabang Molaba, Dillon Windvogel, Natasha Thahane, Arno Greeff, Xolile Tshabalala, Getmore Sithole, Cindy Mahlangu, Ryle De Morny, Greteli Fincham, Sello Maake Ka-Ncube, Odwa Gwanya, Mekaila Mathys, Sandi Schultz, Duane Williams, Shamilla Miller, Patrick Mofokeng', 'South Africa', 'September 24, 2021', '2021', 'TV-MA', '2 Seasons'),
('s3', 'TV Show', 'Ganglands', 'Julien Leclercq', 'Sami Bouajila, Tracy Gotoas, Samuel Jouy, Nabiha Akkari, Sofia Lesaffre, Salim Kechiouche, Noureddine Farihi, Geert Van Rampelberg, Bakary Diombera', NULL, 'September 24, 2021', '2021', 'TV-MA', '1 Season'),
('s4', 'TV Show', 'Jailbirds New Orleans', NULL, NULL, NULL, 'September 24, 2021', '2021', 'TV-MA', '1 Season'),
('s5', 'TV Show', 'Kota Factory', NULL, 'Mayur More, Jitendra Kumar, Ranjan Raj, Alam Khan, Ahsaas Channa, Revathi Pillai, Urvi Singh, Arun Kumar', 'India', 'September 24, 2021', '2021', 'TV-MA', '2 Seasons'),
('s6', 'TV Show', 'Midnight Mass', 'Mike Flanagan', 'Kate Siegel, Zach Gilford, Hamish Linklater, Henry Thomas, Kristin Lehman, Samantha Sloyan, Igby Rigney, Rahul Kohli, Annarah Cymone, Annabeth Gish, Alex Essoe, Rahul Abburi, Matt Biedel, Michael Trucco, Crystal Balint, Louis Oliver', NULL, 'September 24, 2021', '2021', 'TV-MA', '1 Season'),
('s7', 'Movie', 'My Little Pony: A New Generation', 'Robert Cullen, José Luis Ucha', 'Vanessa Hudgens, Kimiko Glenn, James Marsden, Sofia Carson, Liza Koshy, Ken Jeong, Elizabeth Perkins, Jane Krakowski, Michael McKean, Phil LaMarr', NULL, 'September 24, 2021', '2021', 'PG', '91 min'),
('s8', 'Movie', 'Sankofa', 'Haile Gerima', 'Kofi Ghanaba, Oyafunmike Ogunlano, Alexandra Duah, Nick Medley, Mutabaruka, Afemo Omilami, Reggie Carter, Mzuri', 'United States, Ghana, Burkina Faso, United Kingdom, Germany, Ethiopia', 'September 24, 2021', '1993', 'TV-MA', '125 min'),
('s9', 'TV Show', 'The Great British Baking Show', 'Andy Devonshire', 'Mel Giedroyc, Sue Perkins, Mary Berry, Paul Hollywood', 'United Kingdom', 'September 24, 2021', '2021', 'TV-14', '9 Seasons'),
('s10', 'Movie', 'The Starling', 'Theodore Melfi', 'Melissa McCarthy, Chris O''Dowd, Kevin Kline, Timothy Olyphant, Daveed Diggs, Skyler Gisondo, Laura Harrier, Rosalind Chao, Kimberly Quinn, Loretta Devine, Ravi Kapoor', 'United States', 'September 24, 2021', '2021', 'PG-13', '104 min'),
('s11', 'TV Show', 'Vendetta: Truth, Lies and The Mafia', NULL, NULL, NULL, 'September 24, 2021', '2021', 'TV-MA', '1 Season'),
('s12', 'TV Show', 'Bangkok Breaking', 'Kongkiat Komesiri', 'Sukollawat Kanarot, Sushar Manaying, Pavarit Mongkolpisit, Sahajak Boonthanakit, Suthipongse Thatphithakkul, Bhasaworn Bawronkirati, Daweerit Chullasapya, Waratthaya Wongchayaporn, Kittiphoom Wongpentak, Abhicha Thanachanun, Nophand Boonyai, Kittipong Khamsat, Arisara Wongchalee, Jaytiya Naiwattanakul, Pantipa Arunwattanachai, Panupan Jantanawong, Kungtap Saelim, Phumphat Chartsuriyakiat, Issara Veranitinunt, Keerati Sivakuae, Panjai Sirisuwan, Supranee Charoenpol, Suda Chuenban, Visaka Banhansupavat, Pitchatorn Santinatornkul', NULL, 'September 23, 2021', '2021', 'TV-MA', '1 Season'),
('s13', 'Movie', 'Je Suis Karl', 'Christian Schwochow', 'Luna Wedler, Jannis Niewöhner, Milan Peschel, Edin Hasanović, Anna Fialová, Marlon Boess, Victor Boccard, Fleur Geffrier, Aziz Dyab, Mélanie Fouché, Elizaveta Maximová', 'Germany, Czech Republic', 'September 23, 2021', '2021', 'TV-MA', '127 min'),
('s14', 'Movie', 'Confessions of an Invisible Girl', 'Bruno Garotti', 'Klara Castanho, Lucca Picon, Júlia Gomes, Marcus Bessa, Kiria Malheiros, Fernanda Concon, Gabriel Lima, Caio Cabral, Leonardo Cidade, Jade Cardozo', NULL, 'September 22, 2021', '2021', 'TV-PG', '91 min'),
('s15', 'TV Show', 'Crime Stories: India Detectives', NULL, NULL, NULL, 'September 22, 2021', '2021', 'TV-MA', '1 Season'),
('s16', 'TV Show', 'Dear White People', NULL, 'Logan Browning, Brandon P. Bell, DeRon Horton, Antoinette Robertson, John Patrick Amedori, Ashley Blaine Featherson, Marque Richardson, Giancarlo Esposito', 'United States', 'September 22, 2021', '2021', 'TV-MA', '4 Seasons'),
('s17', 'Movie', 'Europe''s Most Dangerous Man: Otto Skorzeny in Spain', 'Pedro de Echave García, Pablo Azorín Williams', NULL, NULL, 'September 22, 2021', '2020', 'TV-MA', '67 min'),
('s18', 'TV Show', 'Falsa identidad', NULL, 'Luis Ernesto Franco, Camila Sodi, Sergio Goyri, Samadhi Zendejas, Eduardo Yáñez, Sonya Smith, Alejandro Camacho, Azela Robinson, Uriel del Toro, Géraldine Bazán, Gabriela Roel, Marcus Ornellas', 'Mexico', 'September 22, 2021', '2020', 'TV-MA', '2 Seasons'),
('s19', 'Movie', 'Intrusion', 'Adam Salky', 'Freida Pinto, Logan Marshall-Green, Robert John Burke, Megan Elisabeth Kelly, Sarah Minnich, Hayes Hargrove, Mark Sivertsen, Brandon Fierro, Antonio Valles, Clint Obenchain', NULL, 'September 22, 2021', '2021', 'TV-14', '94 min'),
('s20', 'TV Show', 'Jaguar', NULL, 'Blanca Suárez, Iván Marcos, Óscar Casas, Adrián Lastra, Francesc Garrido, Stefan Weinert, Julia Möller, Alicia Chojnowski', NULL, 'September 22, 2021', '2021', 'TV-MA', '1 Season'),
('s21', 'TV Show', 'Monsters Inside: The 24 Faces of Billy Milligan', 'Olivier Megaton', NULL, NULL, 'September 22, 2021', '2021', 'TV-14', '1 Season'),
('s22', 'TV Show', 'Resurrection: Ertugrul', NULL, 'Engin Altan Düzyatan, Serdar Gökhan, Hülya Darcan, Kaan Taşaner, Esra Bilgiç, Osman Soykut, Serdar Deniz, Cengiz Coşkun, Reshad Strik, Hande Subaşı', 'Turkey', 'September 22, 2021', '2018', 'TV-14', '5 Seasons'),
('s23', 'Movie', 'Avvai Shanmughi', 'K.S. Ravikumar', 'Kamal Hassan, Meena, Gemini Ganesan, Heera Rajgopal, Nassar, S.P. Balasubrahmanyam', NULL, 'September 21, 2021', '1996', 'TV-PG', '161 min'),
('s24', 'Movie', 'Go! Go! Cory Carson: Chrissy Takes the Wheel', 'Alex Woo, Stanley Moore', 'Maisie Benson, Paul Killam, Kerry Gudjohnsen, AC Lim', NULL, 'September 21, 2021', '2021', 'TV-Y', '61 min'),
('s25', 'Movie', 'Jeans', 'S. Shankar', 'Prashanth, Aishwarya Rai Bachchan, Sri Lakshmi, Nassar', 'India', 'September 21, 2021', '1998', 'TV-14', '166 min'),
('s26', 'TV Show', 'Love on the Spectrum', NULL, 'Brooke Satchwell', 'Australia', 'September 21, 2021', '2021', 'TV-14', '2 Seasons'),
('s27', 'Movie', 'Minsara Kanavu', 'Rajiv Menon', 'Arvind Swamy, Kajol, Prabhu Deva, Nassar, S.P. Balasubrahmanyam, Girish Karnad', NULL, 'September 21, 2021', '1997', 'TV-PG', '147 min'),
('s28', 'Movie', 'Grown Ups', 'Dennis Dugan', 'Adam Sandler, Kevin James, Chris Rock, David Spade, Rob Schneider, Salma Hayek, Maria Bello, Maya Rudolph, Colin Quinn, Tim Meadows, Joyce Van Patten', 'United States', 'September 20, 2021', '2010', 'PG-13', '103 min'),
('s29', 'Movie', 'Dark Skies', 'Scott Stewart', 'Keri Russell, Josh Hamilton, J.K. Simmons, Dakota Goyo, Kadan Rockett, L.J. Benet, Rich Hutchman, Myndy Crist, Annie Thurman, Jake Brennan', 'United States', 'September 19, 2021', '2013', 'PG-13', '97 min'),
('s30', 'Movie', 'Paranoia', 'Robert Luketic', 'Liam Hemsworth, Gary Oldman, Amber Heard, Harrison Ford, Lucas Till, Embeth Davidtz, Julian McMahon, Josh Holloway, Richard Dreyfuss, Angela Sarafyan', 'United States, India, France', 'September 19, 2021', '2013', 'PG-13', '106 min'),
('s31', 'Movie', 'Ankahi Kahaniya', 'Ashwiny Iyer Tiwari, Abhishek Chaubey, Saket Chaudhary', 'Abhishek Banerjee, Rinku Rajguru, Delzad Hiwale, Kunal Kapoor, Zoya Hussain, Nikhil Dwivedi, Palomi Ghosh', NULL, 'September 17, 2021', '2021', 'TV-14', '111 min'),
('s32', 'TV Show', 'Chicago Party Aunt', NULL, 'Lauren Ash, Rory O''Malley, RuPaul Charles, Jill Talley, Ike Barinholtz, Jon Barinholtz, Matthew Craig, Bob Odenkirk, Mike Hagerty, Katie Rich, Chris Witaske', NULL, 'September 17, 2021', '2021', 'TV-MA', '1 Season'),
('s33', 'TV Show', 'Sex Education', NULL, 'Asa Butterfield, Gillian Anderson, Ncuti Gatwa, Emma Mackey, Connor Swindells, Kedar Williams-Stirling, Alistair Petrie', 'United Kingdom', 'September 17, 2021', '2020', 'TV-MA', '3 Seasons'),
('s34', 'TV Show', 'Squid Game', NULL, 'Lee Jung-jae, Park Hae-soo, Wi Ha-jun, Oh Young-soo, Jung Ho-yeon, Heo Sung-tae, Kim Joo-ryoung, Tripathi Anupam, You Seong-joo, Lee You-mi', NULL, 'September 17, 2021', '2021', 'TV-MA', '1 Season'),
('s35', 'TV Show', 'Tayo and Little Wizards', NULL, 'Dami Lee, Jason Lee, Bommie Catherine Han, Jennifer Waescher, Nancy Kim', NULL, 'September 17, 2021', '2020', 'TV-Y7', '1 Season'),
('s36', 'Movie', 'The Father Who Moves Mountains', 'Daniel Sandu', 'Adrian Titieni, Elena Purea, Judith State, Valeriu Andriuță, Tudor Smoleanu, Virgil Aioanei, Radu Botar, Petronela Grigorescu, Bogdan Nechifor, Cristian Bota', NULL, 'September 17, 2021', '2021', 'TV-MA', '110 min'),
('s37', 'Movie', 'The Stronghold', 'Cédric Jimenez', 'Gilles Lellouche, Karim Leklou, François Civil, Adèle Exarchopoulos, Kenza Fortas, Cyril Lecomte, Michaël Abiteboul, Idir Azougli, Vincent Darmuzey, Jean-Yves Berteloot', NULL, 'September 17, 2021', '2021', 'TV-MA', '105 min'),
('s38', 'TV Show', 'Angry Birds', NULL, 'Antti Pääkkönen, Heljä Heikkinen, Lynne Guaglione, Pasi Ruohonen, Rauno Ahonen', 'Finland', 'September 16, 2021', '2018', 'TV-Y7', '1 Season'),
('s39', 'Movie', 'Birth of the Dragon', 'George Nolfi', 'Billy Magnussen, Ron Yuan, Qu Jingjing, Terry Chen, Vanness Wu, Jin Xing, Philip Ng, Xia Yu, Yu Xia', 'China, Canada, United States', 'September 16, 2021', '2017', 'PG-13', '96 min'),
('s40', 'TV Show', 'Chhota Bheem', NULL, 'Vatsal Dubey, Julie Tejwani, Rupa Bhimani, Jigna Bhardwaj, Rajesh Kava, Mousam, Swapnil', 'India', 'September 16, 2021', '2021', 'TV-Y7', '3 Seasons'),
('s41', 'TV Show', 'He-Man and the Masters of the Universe', NULL, 'Yuri Lowenthal, Kimberly Brooks, Antony Del Rio, Trevor Devall, Ben Diskin, Grey Griffin, David Kaye, Tom Kenny, Judy Alice Lee, Roger Craig Smith, Fred Tatasciore', 'United States', 'September 16, 2021', '2021', 'TV-Y7', '1 Season'),
('s42', 'Movie', 'Jaws', 'Steven Spielberg', 'Roy Scheider, Robert Shaw, Richard Dreyfuss, Lorraine Gary, Murray Hamilton, Carl Gottlieb, Jeffrey Kramer, Susan Backlinie, Jonathan Filley, Ted Grossman', 'United States', 'September 16, 2021', '1975', 'PG', '124 min'),
('s43', 'Movie', 'Jaws 2', 'Jeannot Szwarc', 'Roy Scheider, Lorraine Gary, Murray Hamilton, Joseph Mascolo, Jeffrey Kramer, Collin Wilcox Paxton, Ann Dusenberry, Mark Gruner, Barry Coe, Susan French', 'United States', 'September 16, 2021', '1978', 'PG', '116 min'),
('s44', 'Movie', 'Jaws 3', 'Joe Alves', 'Dennis Quaid, Bess Armstrong, Simon MacCorkindale, Louis Gossett Jr., John Putch, Lea Thompson, P.H. Moriarty, Dan Blasko, Liz Morris, Lisa Maurer', 'United States', 'September 16, 2021', '1983', 'PG', '98 min'),
('s45', 'Movie', 'Jaws: The Revenge', 'Joseph Sargent', 'Lorraine Gary, Lance Guest, Mario Van Peebles, Karen Young, Michael Caine, Judith Barsi, Mitchell Anderson, Lynn Whitfield', 'United States', 'September 16, 2021', '1987', 'PG-13', '91 min'),
('s46', 'Movie', 'My Heroes Were Cowboys', 'Tyler Greco', NULL, NULL, 'September 16, 2021', '2021', 'PG', '23 min'),
('s47', 'Movie', 'Safe House', 'Daniel Espinosa', 'Denzel Washington, Ryan Reynolds, Vera Farmiga, Brendan Gleeson, Sam Shepard, Rubén Blades, Nora Arnezeder, Robert Patrick, Liam Cunningham, Joel Kinnaman', 'South Africa, United States, Japan', 'September 16, 2021', '2012', 'R', '115 min'),
('s48', 'TV Show', 'The Smart Money Woman', 'Bunmi Ajakaiye', 'Osas Ighodaro, Ini Dima-Okojie, Kemi Lala Akindoju, Toni Tones, Ebenezer Eno, Eso Okolocha DIke, Patrick Diabuah, Karibi Fubara, Temisan Emmanuel, Timini Egbuson', NULL, 'September 16, 2021', '2020', 'TV-MA', '1 Season'),
('s49', 'Movie', 'Training Day', 'Antoine Fuqua', 'Denzel Washington, Ethan Hawke, Scott Glenn, Tom Berenger, Harris Yulin, Raymond J. Barry, Cliff Curtis, Dr. Dre, Snoop Dogg, Macy Gray, Eva Mendes', 'United States', 'September 16, 2021', '2001', 'R', '122 min'),
('s50', 'TV Show', 'Castle and Castle', NULL, 'Richard Mofe-Damijo, Dakore Akande, Bimbo Manuel, Blossom Chukwujekwu, Deyemi Okanlawon, Etim Effiong, Denola Grey, Duke Akintola, Eku Edewor, Ade Laoye, Anee Icha, Kevin Ushi, Jude Chukwuka, Amanda Afolabi', 'Nigeria', 'September 15, 2021', '2021', 'TV-MA', '2 Seasons'),
('s51', 'TV Show', 'Dharmakshetra', NULL, 'Kashmira Irani, Chandan Anand, Dinesh Mehta, Ankit Arora, Pushkar Goggiaa, Anjali Rana, Aarya DharmChand Kumar, Amit Behl, Maleeka Ghai', 'India', 'September 15, 2021', '2014', 'TV-PG', '1 Season'),
('s52', 'Movie', 'InuYasha the Movie 2: The Castle Beyond the Looking Glass', 'Toshiya Shinohara', 'Kappei Yamaguchi, Satsuki Yukino, Mieko Harada, Koji Tsujitani, Houko Kuwashima, Kumiko Watanabe, Noriko Hidaka, Kenichi Ogata, Toshiyuki Morikawa, Izumi Ogami', 'Japan', 'September 15, 2021', '2002', 'TV-14', '99 min'),
('s53', 'Movie', 'InuYasha the Movie 3: Swords of an Honorable Ruler', 'Toshiya Shinohara', 'Kappei Yamaguchi, Satsuki Yukino, Koji Tsujitani, Houko Kuwashima, Kumiko Watanabe, Ken Narita, Akio Otsuka, Kikuko Inoue', 'Japan', 'September 15, 2021', '2003', 'TV-14', '99 min'),
('s54', 'Movie', 'InuYasha the Movie 4: Fire on the Mystic Island', 'Toshiya Shinohara', 'Kappei Yamaguchi, Satsuki Yukino, Koji Tsujitani, Houko Kuwashima, Kumiko Watanabe, Noriko Hidaka, Ken Narita, Cho, Mamiko Noto, Nobutoshi Canna', 'Japan', 'September 15, 2021', '2004', 'TV-PG', '88 min'),
('s55', 'Movie', 'InuYasha the Movie: Affections Touching Across Time', 'Toshiya Shinohara', 'Kappei Yamaguchi, Satsuki Yukino, Koji Tsujitani, Houko Kuwashima, Kumiko Watanabe, Kenichi Ogata, Noriko Hidaka, Hisako Kyoda, Ken Narita, Tomokazu Seki', 'Japan', 'September 15, 2021', '2001', 'TV-PG', '100 min'),
('s56', 'TV Show', 'Nailed It', NULL, 'Nicole Byer, Jacques Torres', 'United States', 'September 15, 2021', '2021', 'TV-PG', '6 Seasons'),
('s57', 'Movie', 'Naruto Shippuden the Movie: Blood Prison', 'Masahiko Murata', 'Junko Takeuchi, Chie Nakamura, Rikiya Koyama, Kazuhiko Inoue, Masaki Terasoma, Mie Sonozaki, Yuichi Nakamura, Kengo Kawanishi, Kosei Hirota, Masako Katsuki', 'Japan', 'September 15, 2021', '2011', 'TV-14', '102 min'),
('s58', 'Movie', 'Naruto Shippûden the Movie: Bonds', 'Hajime Kamegaki', 'Junko Takeuchi, Chie Nakamura, Noriaki Sugiyama, Unsho Ishizuka, Motoko Kumai, Kazuhiko Inoue, Rikiya Koyama, Showtaro Morikubo, Nana Mizuki, Satoshi Hino, Shinji Kawada', 'Japan', 'September 15, 2021', '2008', 'TV-PG', '93 min'),
('s59', 'Movie', 'Naruto Shippûden the Movie: The Will of Fire', 'Masahiko Murata', 'Junko Takeuchi, Chie Nakamura, Kazuhiko Inoue, Satoshi Hino, Showtaro Morikubo, Kentaro Ito, Ryoka Yuzuki, Kohsuke Toriumi, Nana Mizuki, Shinji Kawada, Yoichi Masukawa, Koichi Tochika, Yukari Tamura', 'Japan', 'September 15, 2021', '2009', 'TV-PG', '96 min'),
('s60', 'Movie', 'Naruto Shippuden: The Movie', 'Hajime Kamegaki', 'Junko Takeuchi, Chie Nakamura, Yoichi Masukawa, Koichi Tochika, Ayumi Fujimura, Keisuke Oda, Daisuke Kishio, Fumiko Orikasa, Hidetoshi Nakamura, Tetsuya Kakihara, Kisho Taniyama, Miyuki Sawashiro, Katsuyuki Konishi, Masako Katsuki, Keiko Nemoto, Masashi Ebara, Kazuhiko Inoue, Showtaro Morikubo, Romi Park, Daisuke Ono, Seizo Kato', 'Japan', 'September 15, 2021', '2007', 'TV-PG', '95 min'),
('s61', 'Movie', 'Naruto Shippuden: The Movie: The Lost Tower', 'Masahiko Murata', 'Junko Takeuchi, Chie Nakamura, Satoshi Hino, Rikiya Koyama, Nobuaki Fukuda, Kenji Hamada, Keiko Nemoto, Saori Hayami, Yumi Toma, Yuko Kobayashi, Fujiko Takimoto, Mutsumi Tamura, Mayuki Makiguchi, Toshiyuki Morikawa', 'Japan', 'September 15, 2021', '2010', 'TV-14', '85 min'),
('s62', 'Movie', 'Naruto the Movie 2: Legend of the Stone of Gelel', 'Hirotsugu Kawasaki', 'Junko Takeuchi, Gamon Kaai, Chie Nakamura, Showtaro Morikubo, Akira Ishida, Yasuyuki Kase, Urara Takano, Sachiko Kojima, Houko Kuwashima, Takako Honda', 'Japan', 'September 15, 2021', '2005', 'TV-PG', '97 min'),
('s63', 'Movie', 'Naruto the Movie 3: Guardians of the Crescent Moon Kingdom', 'Toshiyuki Tsuru', 'Junko Takeuchi, Chie Nakamura, Yoichi Masukawa, Kazuhiko Inoue, Akio Otsuka, Kyousuke Ikeda, Marika Hayashi, Umeji Sasaki, Masashi Sugawara, Hisao Egawa', 'Japan', 'September 15, 2021', '2006', 'TV-PG', '95 min'),
('s64', 'Movie', 'Naruto the Movie: Ninja Clash in the Land of Snow', 'Tensai Okamura', 'Junko Takeuchi, Noriaki Sugiyama, Chie Nakamura, Kazuhiko Inoue, Yuhko Kaida, Tsutomu Isobe, Hirotaka Suzuoki, Jun Karasawa, Harii Kaneko, Ikuo Nishikawa', 'Japan', 'September 15, 2021', '2004', 'TV-PG', '83 min'),
('s65', 'Movie', 'Nightbooks', 'David Yarovesky', 'Winslow Fegley, Lidya Jewett, Krysten Ritter', NULL, 'September 15, 2021', '2021', 'TV-PG', '103 min'),
('s66', 'TV Show', 'Numberblocks', NULL, 'Beth Chalmers, David Holt, Marcel McCalla, Teresa Gallagher', 'United Kingdom', 'September 15, 2021', '2021', 'TV-Y', '6 Seasons'),
('s67', 'TV Show', 'Raja Rasoi Aur Anya Kahaniyan', NULL, NULL, 'India', 'September 15, 2021', '2014', 'TV-G', '1 Season'),
('s68', 'TV Show', 'Saved by the Bell', NULL, 'Mark-Paul Gosselaar, Tiffani Thiessen, Mario Lopez, Lark Voorhies, Elizabeth Berkley, Dustin Diamond, Dennis Haskins', 'United States', 'September 15, 2021', '1994', 'TV-PG', '9 Seasons'),
('s69', 'Movie', 'Schumacher', 'Hanns-Bruno Kammertöns, Vanessa Nöcker, Michael Wech', 'Michael Schumacher', NULL, 'September 15, 2021', '2021', 'TV-14', '113 min'),
('s70', 'TV Show', 'Stories by Rabindranath Tagore', NULL, NULL, 'India', 'September 15, 2021', '2015', 'TV-PG', '1 Season'),
('s71', 'TV Show', 'Too Hot To Handle: Latino', NULL, 'Itatí Cantoral', NULL, 'September 15, 2021', '2021', 'TV-MA', '1 Season'),
('s72', 'Movie', 'A StoryBots Space Adventure', 'David A. Vargas', 'Evan Spiridellis, Erin Fitzgerald, Jeff Gill, Fred Tatasciore, Evan Michael Lee, Jared Isaacman, Sian Proctor, Chris Sembroski, Hayley Arceneaux', NULL, 'September 14, 2021', '2021', 'TV-Y', '13 min'),
('s73', 'TV Show', 'Jack Whitehall: Travels with My Father', NULL, 'Jack Whitehall, Michael Whitehall', 'United Kingdom', 'September 14, 2021', '2021', 'TV-MA', '5 Seasons'),
('s74', 'Movie', 'King of Boys', 'Kemi Adetiba', 'Sola Sobowale, Adesua Etomi, Remilekun "Reminisce" Safaru, Tobechukwu "iLLbliss" Ejiofor, Toni Tones, Paul Sambo, Jide Kosoko, Sharon Ooja', 'Nigeria', 'September 14, 2021', '2018', 'TV-MA', '182 min'),
('s75', 'TV Show', 'The World''s Most Amazing Vacation Rentals', NULL, NULL, NULL, 'September 14, 2021', '2021', 'TV-PG', '2 Seasons'),
('s76', 'Movie', 'You vs. Wild: Out Cold', 'Ben Simms', 'Bear Grylls, Jason Derek Prempeh', NULL, 'September 14, 2021', '2021', 'TV-G', '106 min'),
('s77', 'TV Show', 'Yowamushi Pedal', NULL, 'Daiki Yamashita, Kohsuke Toriumi, Jun Fukushima, Hiroki Yasumoto, Showtaro Morikubo, Kentaro Ito, Daisuke Kishio, Yoshitsugu Matsuoka, Junichi Suwabe, Ayaka Suwa, Megumi Han, Tomoaki Maeno, Tsubasa Yonaga, Tetsuya Kakihara, Satoshi Hino, Hiroyuki Yoshino, Atsushi Abe, Koji Yusa, Kouki Miyata, Hiro Shimono, Wataru Hatano, Yuichi Nakamura, Kenji Nojima, Mamoru Miyano, Daisuke Ono, Yuma Uchida, Jun Fukuyama', 'Japan', 'September 14, 2021', '2013', 'TV-14', '1 Season'),
('s78', 'Movie', 'Little Singham - Black Shadow', 'Prakash Satam', 'Sumriddhi Shukla, Jigna Bharadwaj, Sonal Kaushal, Neshma Chemburkar, Ganesh Divekar, Annamaya Verma, Anamay Verma, Manoj Pandey', NULL, 'September 11, 2021', '2021', 'TV-Y7', '48 min'),
('s79', 'Movie', 'Tughlaq Durbar', 'Delhiprasad Deenadayalan', 'Vijay Sethupathi, Parthiban, Raashi Khanna', NULL, 'September 11, 2021', '2020', 'TV-14', '145 min'),
('s80', 'Movie', 'Tughlaq Durbar (Telugu)', 'Delhiprasad Deenadayalan', 'Vijay Sethupathi, Parthiban, Raashi Khanna', NULL, 'September 11, 2021', '2021', 'TV-14', '145 min'),
('s81', 'Movie', 'Firedrake the Silver Dragon', 'Tomer Eshed', 'Thomas Brodie-Sangster, Felicity Jones, Freddie Highmore, Patrick Stewart, Meera Syal, Sanjeev Bhaskar, Nonso Anozie', NULL, 'September 10, 2021', '2021', 'TV-Y7', '93 min'),
('s82', 'Movie', 'Kate', 'Cedric Nicolas-Troyan', 'Mary Elizabeth Winstead, Jun Kunimura, Woody Harrelson, Tadanobu Asano, Miyavi, Michiel Huisman, Miku Martineau', 'United States', 'September 10, 2021', '2021', 'R', '106 min'),
('s83', 'TV Show', 'Lucifer', NULL, 'Tom Ellis, Lauren German, Kevin Alejandro, D.B. Woodside, Lesley-Ann Brandt, Scarlett Estevez, Rachael Harris, Aimee Garcia, Tricia Helfer, Tom Welling, Jeremiah W. Birkett, Pej Vahdat, Michael Gladis', 'United States', 'September 10, 2021', '2021', 'TV-14', '6 Seasons'),
('s84', 'TV Show', 'Metal Shop Masters', NULL, 'Jo Koy', NULL, 'September 10, 2021', '2021', 'TV-MA', '1 Season'),
('s85', 'Movie', 'Omo Ghetto: the Saga', 'JJC Skillz, Funke Akindele', 'Funke Akindele, Ayo Makun, Chioma Chukwuka Akpotha, Yemi Eberechi Alade, Blossom Chukwujekwu, Deyemi Okanlawon, Alexx Ekubo, Zubby Michael, Tina Mba, Femi Jacobs', 'Nigeria', 'September 10, 2021', '2020', 'TV-MA', '147 min'),
('s86', 'TV Show', 'Pokémon Master Journeys: The Series', NULL, 'Ikue Otani, Sarah Natochenny, Zeno Robinson, Cherami Leigh, James Carter Cathcart, Michele Knotz, Rodger Parsons, Ray Chase, Casey Mongillo, Tara Sands', NULL, 'September 10, 2021', '2021', 'TV-Y7', '1 Season'),
('s87', 'Movie', 'Prey', 'Thomas Sieben', 'David Kross, Hanno Koffler, Maria Ehrich, Robert Finster, Yung Ngo, Klaus Steinbacher, Livia Matthes, Nellie Thalbach', NULL, 'September 10, 2021', '2021', 'TV-MA', '87 min'),
('s88', 'TV Show', 'Titipo Titipo', NULL, 'Jeon Hae-ri, Kim Eun-ah, Hong Bum-ki, Nam Do-hyeong, Um Sang-hyun', NULL, 'September 10, 2021', '2019', 'TV-Y', '2 Seasons'),
('s89', 'Movie', 'Blood Brothers: Malcolm X & Muhammad Ali', 'Marcus Clarke', 'Malcolm X, Muhammad Ali', NULL, 'September 9, 2021', '2021', 'PG-13', '96 min'),
('s90', 'TV Show', 'Mighty Raju', NULL, 'Julie Tejwani, Sabina Malik, Jigna Bhardwaj, Rupa Bhimani, Lalit Agarwal, Rajesh Shukla, Rajesh Kava', NULL, 'September 9, 2021', '2017', 'TV-Y7', '4 Seasons'),
('s91', 'Movie', 'Paradise Hills', 'Alice Waddington', 'Emma Roberts, Danielle Macdonald, Awkwafina, Eiza González, Milla Jovovich, Jeremy Irvine, Arnaud Valois, Daniel Horvath', 'Spain, United States', 'September 9, 2021', '2019', 'TV-MA', '95 min'),
('s92', 'Movie', 'The Women and the Murderer', 'Mona Achache, Patricia Tourancheau', NULL, 'France', 'September 9, 2021', '2021', 'TV-14', '92 min'),
('s93', 'TV Show', 'Into the Night', NULL, 'Pauline Etienne, Laurent Capelluto, Stefano Cassetti, Mehmet Kurtuluş, Babetida Sadjo, Jan Bijvoet, Ksawery Szlenkier, Vincent Londez, Regina Bikkinina, Alba Gaïa Kraghede Bellugi, Nabil Mallat', 'Belgium', 'September 8, 2021', '2021', 'TV-MA', '2 Seasons'),
('s94', 'Movie', 'JJ+E', 'Alexis Almström', 'Elsa Öhrn, Mustapha Aarab, Jonay Pineda Skallak, Magnus Krepper, Loreen, Albin Grenholm, Simon Mezher, Elsa Bergström Terent, Josef Kadim, Yohannes Frezgi', NULL, 'September 8, 2021', '2021', 'TV-MA', '91 min'),
('s95', 'Movie', 'Show Dogs', 'Raja Gosnell', 'Will Arnett, Ludacris, Natasha Lyonne, Stanley Tucci, Jordin Sparks, Gabriel Iglesias, Shaquille O''Neal, Omar Chaparro, Alan Cumming, Andy Beckwith, Delia Sheppard, Kerry Shale', 'United Kingdom, United States', 'September 8, 2021', '2018', 'PG', '90 min'),
('s96', 'TV Show', 'The Circle', NULL, 'Michelle Buteau', 'United States, United Kingdom', 'September 8, 2021', '2021', 'TV-MA', '3 Seasons'),
('s97', 'Movie', 'If I Leave Here Tomorrow: A Film About Lynyrd Skynyrd', 'Stephen Kijak', 'Ronnie Van Zandt, Gary Rossington, Allen Collins, Leon Wilkeson, Bob Burns, Billy Powell, Ed King, Artimus Pyle, Steve Gaines, Johnny Van Zant', 'United States', 'September 7, 2021', '2018', 'TV-MA', '97 min'),
('s98', 'TV Show', 'Kid Cosmic', NULL, 'Jack Fisher, Tom Kenny, Amanda C. Miller, Kim Yarbrough, Keith Ferguson, Grey Griffin, Lily Rose Silver', 'United States', 'September 7, 2021', '2021', 'TV-Y7', '2 Seasons'),
('s99', 'TV Show', 'Octonauts: Above & Beyond', NULL, 'Antonio Aakeel, Chipo Chung, Simon Foster, Teresa Gallagher, Simon Greenall, Kate Harbour, Paul Panting, Rob Rackstraw, William Vanderpuye, Helen Walsh, Keith Wickham, Andres Williams, Jo Wyatt', 'United Kingdom', 'September 7, 2021', '2021', 'TV-Y', '1 Season'),
('s100', 'TV Show', 'On the Verge', NULL, 'Julie Delpy, Elisabeth Shue, Sarah Jones, Alexia Landeau, Mathieu Demy, Troy Garity, Timm Sharp, Giovanni Ribisi', 'France, United States', 'September 7, 2021', '2021', 'TV-MA', '1 Season'),
('s101', 'TV Show', 'Tobot Galaxy Detectives', NULL, 'Austin Abell, Travis Turner, Cole Howard, Anna Cummer, Jesse Inocalla, Brian Dobson, Michael Adamthwaite, Joseph Girgis, Caitlyn Bairstow', NULL, 'September 7, 2021', '2019', 'TV-Y7', '2 Seasons'),
('s102', 'Movie', 'Untold: Breaking Point', 'Chapman Way, Maclain Way', NULL, 'United States', 'September 7, 2021', '2021', 'TV-MA', '80 min'),
('s103', 'TV Show', 'Countdown: Inspiration4 Mission to Space', 'Jason Hehir', NULL, NULL, 'September 6, 2021', '2021', 'TV-14', '1 Season'),
('s104', 'Movie', 'Shadow Parties', 'Yemi Amodu', 'Jide Kosoko, Omotola Jalade-Ekeinde, Yemi Blaq, Sola Sobowale, Ken Erics, Toyin Aimakhu, Segun Arinze, Jibola Dabo, Rotimi Salami, Pa Jimi Solanke, Rachael Okonkwo, Bassey Okon, Lucien Morgan, Magdalena Korpas', NULL, 'September 6, 2021', '2020', 'TV-MA', '117 min'),
('s105', 'TV Show', 'Tayo the Little Bus', NULL, 'Robyn Slade, Kami Desilets', 'South Korea', 'September 6, 2021', '2016', 'TV-Y', '2 Seasons'),
('s106', 'Movie', 'Angamaly Diaries', 'Lijo Jose Pellissery', 'Antony Varghese, Reshma Rajan, Binny Rinky Benjamin, Vineeth Vishwam, Kichu Tellus, Sreekanth Dasan, Sarath Kumar, Tito Wilson, Anandhu, Bitto Davis, Sinoj Varghese', 'India', 'September 5, 2021', '2017', 'TV-14', '128 min'),
('s107', 'TV Show', 'Bunk''d', NULL, 'Peyton List, Karan Brar, Skai Jackson, Miranda May, Kevin G. Quinn, Nathan Arenas, Nina Lu', 'United States', 'September 5, 2021', '2021', 'TV-G', '5 Seasons'),
('s108', 'Movie', 'A Champion Heart', 'David de Vos', 'Mandy Grace, David de Vos, Donna Rusch, Devan Key, Isabella Mancuso, Ariana Guido', 'United States', 'September 4, 2021', '2018', 'G', '90 min'),
('s109', 'TV Show', 'Dive Club', NULL, 'Aubri Ibrag, Sana''a Shaik, Miah Madden, Mercy Cornwall, Georgia-May Davis, Ryan Harrison, Josh Heuston, Alexander Grant', 'Australia', 'September 3, 2021', '2021', 'TV-G', '1 Season'),
('s110', 'TV Show', 'La casa de papel', NULL, 'Úrsula Corberó, Itziar Ituño, Álvaro Morte, Paco Tous, Enrique Arce, Pedro Alonso, María Pedraza, Alba Flores, Miguel Herrán, Jaime Lorente, Esther Acebo, Darko Peric, Kiti Mánver', 'Spain', 'September 3, 2021', '2021', 'TV-MA', '5 Seasons'),
('s111', 'TV Show', 'Money Heist: From Tokyo to Berlin', 'Luis Alfaro, Javier Gómez Santander', NULL, NULL, 'September 3, 2021', '2021', 'TV-MA', '1 Season'),
('s112', 'TV Show', 'Sharkdog', NULL, 'Liam Mitchell, Dee Bradley Baker, Grey Griffin, Josh McDermitt, Kari Wahlgren, Judy Alice Lee, Ali Mawji', 'United States, Singapore', 'September 3, 2021', '2021', 'TV-Y', '1 Season'),
('s113', 'Movie', 'Worth', 'Sara Colangelo', 'Michael Keaton, Stanley Tucci, Amy Ryan, Shunori Ramanathan, Ato Blankson-Wood, Tate Donovan, Laura Benanti, Chris Tardio', NULL, 'September 3, 2021', '2021', 'PG-13', '119 min'),
('s114', 'Movie', 'Afterlife of the Party', 'Stephen Herek', 'Victoria Justice, Midori Francis, Robyn Scott, Adam Garcia, Timothy Renouf, Gloria Garcia, Myfanwy Waring, Spencer Sutherland', NULL, 'September 2, 2021', '2021', 'TV-PG', '110 min'),
('s115', 'Movie', 'Anjaam', 'Rahul Rawail', 'Madhuri Dixit, Shah Rukh Khan, Tinnu Anand, Johny Lever, Kalpana Iyer, Himani Shivpuri, Sudha Chandran, Beena, Kiran Kumar', 'India', 'September 2, 2021', '1994', 'TV-14', '143 min'),
('s116', 'Movie', 'Bright Star', 'Jane Campion', 'Abbie Cornish, Ben Whishaw, Paul Schneider, Kerry Fox, Edie Martin, Thomas Brodie-Sangster, Claudie Blakley, Gerard Monaco, Antonia Campbell-Hughes, Samuel Roukin', 'United Kingdom, Australia, France', 'September 2, 2021', '2009', 'PG', '119 min'),
('s117', 'Movie', 'Dhanak', 'Nagesh Kukunoor', 'Krrish Chhabria, Hetal Gada, Vipin Sharma, Gulfam Khan, Suresh Menon, Vijay Maurya, Rajiv Lakshman, Ninad Kamat', 'India', 'September 2, 2021', '2015', 'TV-PG', '114 min'),
('s118', 'Movie', 'Final Account', 'Luke Holland', NULL, 'United Kingdom, United States', 'September 2, 2021', '2021', 'PG-13', '94 min'),
('s119', 'Movie', 'Gurgaon', 'Shanker Raman', 'Akshay Oberoi, Pankaj Tripathi, Ragini Khanna, Aamir Bashir, Shalini Vatsa, Ashish Verma', 'India', 'September 2, 2021', '2017', 'TV-14', '106 min'),
('s120', 'Movie', 'Here and There', 'JP Habac', 'Janine Gutierrez, JC Santos, Victor Anastacio, Yesh Burce, Lotlot De Leon', NULL, 'September 2, 2021', '2020', 'TV-MA', '99 min'),
('s121', 'TV Show', 'Heroes of Goo Jit Zu', NULL, 'Jon Allen, Kellen Goff, Joe Hernandez, Kaiji Tang', 'Australia', 'September 2, 2021', '2021', 'TV-Y7', '1 Season'),
('s122', 'TV Show', 'Hotel Del Luna', NULL, 'Lee Ji-eun, Yeo Jin-goo, Shin Jung-geun, Seo Yi-sook, Bae Hae-sun, Pyo Ji-hoon, Cho Hyun-chul, Kang Hong-suk, Lee Do-hyun, Lee Tae-seon, Kang Mina, Park You-na, Oh Ji-ho', NULL, 'September 2, 2021', '2019', 'TV-14', '1 Season'),
('s123', 'Movie', 'In the Cut', 'Jane Campion', 'Meg Ryan, Mark Ruffalo, Jennifer Jason Leigh, Nick Damici, Sharrieff Pugh, Kevin Bacon, Yaani King Mondschein, Heather Litteer', 'United Kingdom, Australia, France, United States', 'September 2, 2021', '2003', 'R', '118 min'),
('s124', 'TV Show', 'Luv Kushh', NULL, NULL, NULL, 'September 2, 2021', '2012', 'TV-Y7', '1 Season'),
('s125', 'TV Show', 'Pororo - The Little Penguin', NULL, NULL, 'South Korea', 'September 2, 2021', '2013', 'TV-Y7', '3 Seasons'),
('s126', 'TV Show', 'Q-Force', NULL, 'Sean Hayes, Wanda Sykes, Laurie Metcalf, David Harbour, Gary Cole, Patti Harrison, Matt Rogers', 'United States', 'September 2, 2021', '2021', 'TV-MA', '1 Season'),
('s127', 'Movie', 'Shikara', 'Vidhu Vinod Chopra', 'Aadil Khan, Sadia Khateeb, Zain Khan Durrani, Priyanshu Chatterjee, Bhavna Chauhan, Ashwin Dhar, Farid Azad Khan, Saghar Sehrai', 'India', 'September 2, 2021', '2020', 'TV-14', '115 min'),
('s128', 'Movie', 'A Cinderella Story', 'Mark Rosman', 'Hilary Duff, Chad Michael Murray, Jennifer Coolidge, Dan Byrd, Regina King, Julie Gonzalo, Lin Shaye, Madeline Zima, Andrea Avery, Mary Pat Gleason, Paul Rodriguez, Whip Hubley, Kevin Kilner, Erica Hubbard, Simon Helberg', 'United States, Canada', 'September 1, 2021', '2004', 'PG', '95 min'),
('s129', 'Movie', 'Agatha Christie''s Crooked House', 'Gilles Paquet-Brenner', 'Glenn Close, Terence Stamp, Max Irons, Gillian Anderson, Christina Hendricks, Stefanie Martini, Julian Sands, Honor Kneafsey, Christian McKay, Amanda Abbington', NULL, 'September 1, 2021', '2017', 'PG-13', '115 min'),
('s130', 'Movie', 'An Unfinished Life', 'Lasse Hallström', 'Robert Redford, Jennifer Lopez, Morgan Freeman, Josh Lucas, Damian Lewis, Camryn Manheim, Becca Gardner, Lynda Boyd, Rob Hayter, P. Lynn Johnson', 'Germany, United States', 'September 1, 2021', '2005', 'PG-13', '108 min'),
('s131', 'Movie', 'Barbie Big City Big Dreams', 'Scott Pleydell-Pearce', 'America Young, Amber May, Giselle Fernandez, Alejandro Saab, Dinora Walcott', NULL, 'September 1, 2021', '2021', 'TV-Y', '63 min'),
('s132', 'Movie', 'Blade Runner: The Final Cut', 'Ridley Scott', 'Harrison Ford, Rutger Hauer, Sean Young, Edward James Olmos, M. Emmet Walsh, Daryl Hannah, William Sanderson, Brion James, Joe Turkel, Joanna Cassidy, James Hong, Morgan Paull', 'United States', 'September 1, 2021', '1982', 'R', '117 min'),
('s133', 'TV Show', 'Brave Animated Series', NULL, 'Tseng Yun-fan, Kao Yun-shuo, Chiang Ching-yen, Meng Ching-fu, Huang Bai-wei, Ma Kuo-yao, Chen Yen-chun, Sun Ke-fang, Kai Yang-niu, Chen Yu-wen, Nick Liao, Lin Kai-ling, Mickey Huang, Liu Kuan-ting, Jiang Du-hui', NULL, 'September 1, 2021', '2021', 'TV-MA', '1 Season'),
('s134', 'Movie', 'Chappie', 'Neill Blomkamp', 'Sharlto Copley, Hugh Jackman, Sigourney Weaver, Dev Patel, Ninja, Yo-Landi Visser, Jose Pablo Cantillo, Brandon Auret, Johnny Selema, Maurice Carpede', 'South Africa, United States', 'September 1, 2021', '2015', 'R', '121 min'),
('s135', 'Movie', 'Clear and Present Danger', 'Phillip Noyce', 'Harrison Ford, Willem Dafoe, Anne Archer, Joaquim de Almeida, Henry Czerny, Harris Yulin, Donald Moffat, Miguel Sandoval, Benjamin Bratt, Dean Jones, Thora Birch, James Earl Jones, Raymond Cruz', 'United States, Mexico', 'September 1, 2021', '1994', 'PG-13', '142 min'),
('s136', 'Movie', 'Cliffhanger', 'Renny Harlin', 'Sylvester Stallone, John Lithgow, Michael Rooker, Janine Turner, Rex Linn, Caroline Goodall, Leon, Craig Fairbrass, Ralph Waite, Max Perlich, Paul Winfield', 'United States, Italy, France, Japan', 'September 1, 2021', '1993', 'R', '113 min'),
('s137', 'Movie', 'Cold Mountain', 'Anthony Minghella', 'Jude Law, Nicole Kidman, Renée Zellweger, Eileen Atkins, Brendan Gleeson, Philip Seymour Hoffman, Natalie Portman, Giovanni Ribisi, Donald Sutherland, Ray Winstone', 'United States, Italy, Romania, United Kingdom', 'September 1, 2021', '2003', 'R', '154 min'),
('s138', 'Movie', 'Crocodile Dundee in Los Angeles', 'Simon Wincer', 'Paul Hogan, Linda Kozlowski, Jere Burns, Jonathan Banks, Aida Turturro, Alec Wilson, Gerry Skilton, Steve Rackman, Serge Cockburn, Paul Rodriguez, Mark Adair-Rios, Tiriel Mora, Grant Piro, Mike Tyson', 'Australia, United States', 'September 1, 2021', '2001', 'PG', '95 min'),
('s139', 'Movie', 'Dear John', 'Lasse Hallström', 'Channing Tatum, Amanda Seyfried, Richard Jenkins, Henry Thomas, D.J. Cotrona, Cullen Moss, Gavin McCulley, Jose Lucena Jr., Keith Robinson, Scott Porter', 'United States', 'September 1, 2021', '2010', 'PG-13', '108 min'),
('s140', 'Movie', 'Do the Right Thing', 'Spike Lee', 'Danny Aiello, Ossie Davis, Ruby Dee, Richard Edson, Giancarlo Esposito, Spike Lee, Bill Nunn, John Turturro, Paul Benjamin, Frankie Faison, Samuel L. Jackson, Rosie Perez, Martin Lawrence, Miguel Sandoval', 'United States', 'September 1, 2021', '1989', 'R', '120 min'),
('s141', 'Movie', 'El patrón, radiografía de un crimen', 'Sebastián Schindel', 'Joaquín Furriel, Luis Ziembrowski, Guillermo Pfening, Mónica Lairana, Germán de Silva, Victoria Raposo, Andrea Garrote', 'Argentina, Venezuela', 'September 1, 2021', '2014', 'TV-MA', '100 min'),
('s142', 'Movie', 'Extraction', 'Steven C. Miller', 'Bruce Willis, Kellan Lutz, Gina Carano, D.B. Sweeney, Joshua Mikel, Steve Coulter, Dan Bilzerian, Heather Johansen', 'United States, United Kingdom, Canada', 'September 1, 2021', '2015', 'R', '82 min'),
('s143', 'Movie', 'Freedom Writers', 'Richard LaGravenese', 'Hilary Swank, Patrick Dempsey, Scott Glenn, Imelda Staunton, April L. Hernandez, Mario, Kristin Herrera, Jaclyn Ngan, Sergio Montalvo, Jason Finn, Deance Wyatt, Vanetta Smith', 'Germany, United States', 'September 1, 2021', '2007', 'PG-13', '124 min'),
('s144', 'Movie', 'Green Lantern', 'Martin Campbell', 'Ryan Reynolds, Blake Lively, Peter Sarsgaard, Mark Strong, Tim Robbins, Jay O. Sanders, Taika Waititi, Angela Bassett', 'United States', 'September 1, 2021', '2011', 'PG-13', '114 min'),
('s145', 'Movie', 'House Party', 'Reginald Hudlin', 'Christopher Reid, Christopher Martin, Robin Harris, Tisha Campbell, A.J. Johnson, Martin Lawrence, Paul Anthony, Bowlegged Lou, B-Fine, Edith Fields, Kelly Jo Minter, Clifton Powell, Verda Bridges', 'United States', 'September 1, 2021', '1990', 'R', '104 min'),
('s146', 'Movie', 'House Party 2', 'George Jackson, Doug McHenry', 'Christopher Reid, Christopher Martin, Martin Lawrence, Bowlegged Lou, Paul Anthony, B-Fine, Tisha Campbell, Kamron, Iman, Queen Latifah', 'United States', 'September 1, 2021', '1991', 'R', '94 min'),
('s147', 'Movie', 'House Party 3', 'Eric Meza', 'Christopher Reid, Christopher Martin, Tisha Campbell, David Edwards, Angela Means, Ketty Lester, Bernie Mac, Michael Colyar, Chris Tucker, Khandi Alexander', 'United States', 'September 1, 2021', '1994', 'R', '94 min'),
('s148', 'TV Show', 'How to Be a Cowboy', NULL, NULL, NULL, 'September 1, 2021', '2021', 'TV-PG', '1 Season'),
('s149', 'TV Show', 'HQ Barbers', 'Gerhard Mostert', 'Hakeem Kae-Kazim, Chioma Omeruah, Orukotan Adejola, Flora Chiedo, Emeka Nwagbaraocha, Anthony Oseyemi, Oluwabukola Thomas, Soibifaa Dokubo', NULL, 'September 1, 2021', '2020', 'TV-14', '1 Season'),
('s150', 'Movie', 'I Got the Hook Up', 'Michael Martin', 'Master P, Anthony Johnson, Gretchen Palmer, Frantz Turner, Richard Keats, Joe Estevez, William Knight, Anthony Boswell, Tommy ''Tiny'' Lister, Helen Martin, John Witherspoon, Mia X', 'United States', 'September 1, 2021', '1998', 'R', '93 min'),
('s151', 'Movie', 'In Too Deep', 'Michael Rymer', 'Omar Epps, LL Cool J, Nia Long, Stanley Tucci, Pam Grier, Hill Harper, Jake Weber, David Patrick Kelly, Veronica Webb, Ron Canada, Robert LaSardo, Gano Grills, Ivonne Coll, Don Harvey, Mya, Nasir ''Nas'' Jones, Jermaine Dupri', 'United States', 'September 1, 2021', '1999', 'R', '97 min'),
('s152', 'Movie', 'Initial D', 'Andrew Lau Wai-keung, Alan Mak', 'Jay Chou, Anne Suzuki, Edison Chen, Anthony Wong Chau-sang, Shawn Yue, Chapman To, Jordan Chan, Kenny Bee', 'China, Hong Kong', 'September 1, 2021', '2005', 'TV-14', '109 min'),
('s153', 'Movie', 'Janoskians: Untold and Untrue', 'Brett Weiner', 'Jai Brooks, Luke Brooks, James Yammouni, Daniel Sahyounie, Beau Brooks', 'United States', 'September 1, 2021', '2016', 'TV-MA', '88 min'),
('s154', 'TV Show', 'Kid-E-Cats', NULL, 'Lori Gardner, Kate Bristol, Billy Bob Thompson, Marc Thompson, Erica Schroeder', 'Russia', 'September 1, 2021', '2016', 'TV-Y', '2 Seasons'),
('s155', 'TV Show', 'Kuroko''s Basketball', NULL, 'Kensho Ono, Yuki Ono, Chiwa Saito, Yoshimasa Hosoya, Hirofumi Nojima, Kenji Hamada, Takuya Eguchi, Soichiro Hoshi, Tatsuhisa Suzuki, Go Inoue, Daisuke Ono, Ryohei Kimura, Junichi Suwabe, Kazuya Nakai, Fumiko Orikasa, Kenichi Suzumura, Kisho Taniyama, Hiroshi Kamiya', 'Japan', 'September 1, 2021', '2015', 'TV-MA', '3 Seasons'),
('s156', 'Movie', 'Labyrinth', 'Jim Henson', 'David Bowie, Jennifer Connelly, Frank Oz, Kevin Clash, Anthony Asbury, Dave Goelz, Brian Henson, Ron Mueck, Karen Prell, Shari Weiser', 'United Kingdom, United States', 'September 1, 2021', '1986', 'PG', '101 min'),
('s157', 'Movie', 'Letters to Juliet', 'Gary Winick', 'Amanda Seyfried, Christopher Egan, Gael García Bernal, Vanessa Redgrave, Franco Nero, Luisa Ranieri, Marina Massironi, Milena Vukotic, Marcia DeBonis, Luisa De Santis, Lidia Biondi, Giordano Formenti, Chris Egan', 'United States', 'September 1, 2021', '2010', 'PG', '105 min'),
('s158', 'Movie', 'Level 16', 'Danishka Esterhazy', 'Katie Douglas, Celina Martin, Peter Outerbridge, Sara Canning, Alexis Whelan, Amalia Williamson, Josette Halpert, Kiana Madeira', 'Canada', 'September 1, 2021', '2018', 'TV-14', '102 min'),
('s159', 'Movie', 'Love Don''t Cost a Thing', 'Troy Byer', 'Nick Cannon, Christina Milian, Kenan Thompson, Kal Penn, Steve Harvey, Al Thompson, Ashley Monique Clark, Elimu Nelson, Nichole Robinson, Melissa Schuman', 'United States', 'September 1, 2021', '2003', 'PG-13', '101 min'),
('s160', 'Movie', 'Love in a Puff', 'Pang Ho-cheung', 'Miriam Chin Wah Yeung, Shawn Yue, Singh Hartihan Bitto, Isabel Chan, Cheung Tat-ming, Matt Chow, Chui Tien-you, Queenie Chu, Charmaine Fong, Vincent Kok', 'Hong Kong', 'September 1, 2021', '2010', 'TV-MA', '103 min'),
('s161', 'TV Show', 'Major Dad', NULL, 'Gerald McRaney, Shanna Reed, Nicole Dubuc, Chelsea Hertford, Marisa Ryan, Matt Mulhern, Beverly Archer, Jon Cypher', 'United States', 'September 1, 2021', '1992', 'TV-PG', '4 Seasons'),
('s162', 'Movie', 'Mars Attacks!', 'Tim Burton', 'Jack Nicholson, Glenn Close, Annette Bening, Pierce Brosnan, Danny DeVito, Martin Short, Sarah Jessica Parker, Michael J. Fox, Rod Steiger, Tom Jones, Lukas Haas, Natalie Portman', 'United States', 'September 1, 2021', '1996', 'PG-13', '106 min'),
('s163', 'Movie', 'Marshall', 'Reginald Hudlin', 'Chadwick Boseman, Josh Gad, Kate Hudson, Sterling K. Brown, Dan Stevens, James Cromwell, Keesha Sharp, Roger Guenveur Smith, Derrick Baskin, Barrett Doss', 'United States, China, Hong Kong', 'September 1, 2021', '2017', 'PG-13', '118 min'),
('s164', 'Movie', 'My Boss''s Daughter', 'David Zucker', 'Ashton Kutcher, Tara Reid, Jeffrey Tambor, Andy Richter, Michael Madsen, Jon Abrahams, David Koechner, Carmen Electra, Kenan Thompson, Terence Stamp, Molly Shannon', 'United States', 'September 1, 2021', '2003', 'R', '86 min'),
('s165', 'Movie', 'Mystery Men', 'Kinka Usher', 'Ben Stiller, Hank Azaria, William H. Macy, Janeane Garofalo, Kel Mitchell, Paul Reubens, Wes Studi, Greg Kinnear, Geoffrey Rush, Lena Olin, Eddie Izzard, Artie Lange, Pras, Claire Forlani, Tom Waits', 'United States', 'September 1, 2021', '1999', 'PG-13', '121 min'),
('s166', 'TV Show', 'Oldsters', NULL, 'Patricio Contreras, Alejandro Goic, Sergio Hernández, Mariana Loyola Ruz, Alejandro Trejo, Daniel Alcaíno Cuevas, Nicolás Poblete, Susana Hidalgo, Gloria Münchmeyer', NULL, 'September 1, 2021', '2019', 'TV-MA', '1 Season'),
('s167', 'Movie', 'Once Upon a Time in America', 'Sergio Leone', 'Robert De Niro, James Woods, Elizabeth McGovern, Treat Williams, Tuesday Weld, Burt Young, Joe Pesci, Danny Aiello, William Forsythe, James Hayden', 'Italy, United States', 'September 1, 2021', '1984', 'R', '229 min'),
('s168', 'Movie', 'Open Season 2', 'Matthew O''Callaghan, Todd Wilderman', 'Joel McHale, Mike Epps, Jane Krakowski, Billy Connolly, Crispin Glover, Steve Schirripa, Georgia Engel, Diedrich Bader, Cody Cameron, Fred Stoller, Olivia Hack', 'United States, Canada', 'September 1, 2021', '2008', 'PG', '76 min'),
('s169', 'Movie', 'Osmosis Jones', 'Bobby Farrelly, Peter Farrelly', 'Chris Rock, Laurence Fishburne, David Hyde Pierce, Brandy Norwood, William Shatner, Ron Howard, Kid Rock, Ben Stein', 'United States', 'September 1, 2021', '2001', 'PG', '95 min'),
('s170', 'Movie', 'Poseidon', 'Wolfgang Petersen', 'Josh Lucas, Kurt Russell, Jacinda Barrett, Richard Dreyfuss, Emmy Rossum, Mía Maestro, Mike Vogel, Kevin Dillon, Freddy Rodríguez', 'United States', 'September 1, 2021', '2006', 'PG-13', '98 min'),
('s171', 'Movie', 'Rhyme & Reason', 'Peter Spirer', 'Too $hort, B-Real, Kurtis Blow, Da Brat, Grandmaster Caz, Sean "P. Diddy" Combs, Chuck D., Desiree Densiti, Dr. Dre, E-40, MC Eiht, Heavy D, Lauryn Hill, Ice-T, Wyclef Jean, Ras Kass, KRS-One, L.V., Mack 10, Craig Mack, Method Man, Keith Murray, Nasir ''Nas'' Jones, The Notorious B.I.G., Master P, Q-Tip, Raekwon, Redman, Senen Reyes, Busta Rhymes, RZA, DJ Scratch, Erick Sermon, Tupac Shakur, Adario Strange, Suave', 'United States', 'September 1, 2021', '1997', 'R', '89 min'),
('s172', 'Movie', 'Same Kind of Different as Me', 'Michael Carney', 'Greg Kinnear, Renée Zellweger, Djimon Hounsou, Jon Voight, Olivia Holt', 'United States', 'September 1, 2021', '2017', 'PG-13', '120 min'),
('s173', 'Movie', 'School of Rock', 'Richard Linklater', 'Jack Black, Joan Cusack, Mike White, Sarah Silverman, Lee Wilkof, Kate McGregor-Stewart, Adam Pascal, Suzzanne Douglas, Miranda Cosgrove, Kevin Alexander Clark, Joey Gaydos Jr., Robert Tsai, Veronica Afflerbach, Jordan-Claire Green', 'United States, Germany', 'September 1, 2021', '2003', 'PG-13', '110 min'),
('s174', 'Movie', 'Snervous Tyler Oakley', 'Amy Rice', 'Tyler Oakley', 'United States', 'September 1, 2021', '2015', 'PG-13', '83 min'),
('s175', 'Movie', 'Tears of the Sun', 'Antoine Fuqua', 'Bruce Willis, Monica Bellucci, Cole Hauser, Eamonn Walker, Johnny Messner, Nick Chinlund, Charles Ingram, Paul Francis, Chad Smith, Tom Skerritt, Malick Bowens, Awaovieyi Agie', 'United States', 'September 1, 2021', '2003', 'R', '121 min'),
('s176', 'Movie', 'The Blue Lagoon', 'Randal Kleiser', 'Brooke Shields, Christopher Atkins, Leo McKern, William Daniels, Elva Josephson, Glenn Kohan, Alan Hopgood, Gus Mercurio', 'United States', 'September 1, 2021', '1980', 'R', '105 min'),
('s177', 'Movie', 'The Golden Child', 'Michael Ritchie', 'Eddie Murphy, J.L. Reate, Charles Dance, Charlotte Lewis, Victor Wong, Randall Tex Cobb, James Hong, Shakti Chen, Tau Logo, Tiger Chung Lee', 'United States', 'September 1, 2021', '1986', 'PG-13', '94 min'),
('s178', 'Movie', 'The Guns of Navarone', 'J. Lee Thompson', 'Gregory Peck, David Niven, Anthony Quinn, Stanley Baker, Anthony Quayle, James Darren, Irene Papas, Gia Scala, James Robertson Justice, Richard Harris', 'United Kingdom, United States', 'September 1, 2021', '1961', 'TV-14', '156 min'),
('s179', 'Movie', 'The Interview', 'Evan Goldberg, Seth Rogen', 'James Franco, Seth Rogen, Lizzy Caplan, Randall Park, Diana Bang, Timothy Simons, Reese Alexander, James Yi', 'United States', 'September 1, 2021', '2014', 'R', '112 min'),
('s180', 'Movie', 'The Nutty Professor', 'Tom Shadyac', 'Eddie Murphy, Jada Pinkett Smith, James Coburn, Larry Miller, Dave Chappelle, John Ales, Patricia Wilson, Jamal Mixon', 'United States', 'September 1, 2021', '1996', 'PG-13', '95 min'),
('s181', 'Movie', 'The Nutty Professor II: The Klumps', 'Peter Segal', 'Eddie Murphy, Janet Jackson, Larry Miller, John Ales, Richard Gant, Anna Maria Horsford, Melinda McGraw, Jamal Mixon, Gabriel Williams, Chris Elliott', NULL, 'September 1, 2021', '2000', 'PG-13', '107 min'),
('s182', 'TV Show', 'Turning Point: 9/11 and the War on Terror', NULL, NULL, NULL, 'September 1, 2021', '2021', 'TV-14', '1 Season'),
('s183', 'Movie', 'Welcome Home Roscoe Jenkins', 'Malcolm D. Lee', 'Martin Lawrence, James Earl Jones, Joy Bryant, Margaret Avery, Mike Epps, Mo''Nique, Cedric the Entertainer, Nicole Ari Parker, Michael Clarke Duncan, Louis C.K.', 'United States', 'September 1, 2021', '2008', 'PG-13', '114 min'),
('s184', 'Movie', 'In the Line of Fire', 'Wolfgang Petersen', 'Clint Eastwood, John Malkovich, Rene Russo, Dylan McDermott, Gary Cole, Fred Thompson, John Mahoney, Gregory Alan Williams, Jim Curley, Sally Hughes', 'United States', 'August 31, 2021', '1993', 'R', '129 min'),
('s185', 'TV Show', 'Sparking Joy', NULL, 'Marie Kondo', 'United States', 'August 31, 2021', '2021', 'TV-PG', '1 Season'),
('s186', 'Movie', 'Untold: Crime & Penalties', 'Chapman Way, Maclain Way', NULL, NULL, 'August 31, 2021', '2021', 'TV-MA', '86 min'),
('s187', 'TV Show', 'Hometown Cha-Cha-Cha', NULL, 'Shin Min-a, Kim Seon-ho, Lee Sang-yi, Gong Min-jeung, Kim Young-ok, Cho Han-cheul, In Gyo-jin, Lee Bong-ryeon, Cha Cheong-hwa, Kang Hyung-suk', NULL, 'August 29, 2021', '2021', 'TV-14', '1 Season'),
('s188', 'TV Show', 'The Ingenuity of the Househusband', NULL, 'Kenjiro Tsuda', NULL, 'August 29, 2021', '2021', 'TV-G', '1 Season'),
('s189', 'Movie', '2 Alone in Paris', 'Ramzy Bedia, Éric Judor', 'Ramzy Bedia, Éric Judor, Benoît Magimel, Kristin Scott Thomas, Élodie Bouchez, Édouard Baer, Fred Testot, Omar Sy', 'France', 'August 28, 2021', '2008', 'TV-MA', '97 min'),
('s190', 'TV Show', 'Bread Barbershop', NULL, 'Um Sang-hyun, Park Yoon-hee, Kang Shi-hyun, Hong Bum-ki, Kim Hyun-wook, Lee In-suk, Song Ha-rim', NULL, 'August 28, 2021', '2020', 'TV-Y', '2 Seasons'),
('s191', 'Movie', 'Thimmarusu', 'Sharan Koppisetty', 'Satya Dev, Priyanka Jawalkar, Brahmaji', 'India', 'August 28, 2021', '2021', 'TV-14', '125 min'),
('s192', 'Movie', 'Wind River', 'Taylor Sheridan', 'Jeremy Renner, Elizabeth Olsen, Jon Bernthal, Gil Birmingham, Kelsey Asbille, Tantoo Cardinal, Teo Briones, Matthew Del Negro, Hugh Dillon, Julia Jones, James Jordan, Eric Lange, Martin Sensmeier, Mason Davis, Graham Greene', 'United Kingdom, Canada, United States', 'August 28, 2021', '2017', 'R', '107 min'),
('s193', 'Movie', 'C Kkompany', 'Sachin Yardi', 'Mithun Chakraborty, Tusshar Kapoor, Anupam Kher, Rajpal Yadav, Raima Sen, Dilip Prabhavalkar, Sanjay Mishra', 'India', 'August 27, 2021', '2008', 'TV-14', '127 min'),
('s194', 'TV Show', 'D.P.', NULL, 'Jung Hae-in, Koo Kyo-hwan, Kim Sung-kyun, Son Suk-ku', ', South Korea', 'August 27, 2021', '2021', 'TV-MA', '1 Season'),
('s195', 'TV Show', 'Deadly Sins', NULL, 'Frank Ramirez, Patricia Castañeda, Chela del Río, Patrick Delmas, María José Martínez, Robinson Díaz, Juan Ángel, Guillermo Olarte, Constanza Duque, Marcela Carvajal', NULL, 'August 27, 2021', '2002', 'TV-MA', '1 Season'),
('s196', 'Movie', 'EMI: Liya Hai To Chukana Padega', 'Saurabh Kabra', 'Sanjay Dutt, Arjun Rampal, Malaika Arora, Aashish Chaudhary, Neha Uberoi, Urmila Matondkar, Manoj Joshi, Daya Shankar Pandey, Pushkar Jog, Kulbhushan Kharbanda', 'India', 'August 27, 2021', '2008', 'TV-14', '128 min'),
('s197', 'Movie', 'He''s All That', 'Mark Waters', 'Addison Rae, Tanner Buchanan, Rachael Leigh Cook, Madison Pettis, Isabella Crovetti, Matthew Lillard, Peyton Meyer, Annie Jacob, Myra Molloy, Kourtney Kardashian', NULL, 'August 27, 2021', '2021', 'TV-14', '92 min'),
('s198', 'TV Show', 'I Heart Arlo', NULL, 'Michael J. Woodard, Mary Lambert, Jonathan Van Ness, Haley Tju, Brett Gelman, Tony Hale, Vincent Rodriguez III, Annie Potts, Jessica Williams, Melissa Villaseñor, Cathy Vu, Jennifer Coolidge, Flea', NULL, 'August 27, 2021', '2021', 'TV-Y7', '1 Season'),
('s199', 'TV Show', 'King of Boys: The Return of the King', 'Kemi Adetiba', 'Sola Sobowale, Toni Tones, Richard Mofe-Damijo, Efa Iwara, Titi Kuti, Tobechukwu "iLLbliss" Ejiofor, Remilekun "Reminisce" Safaru, Charles  "Charly Boy" Oputa, Nse Ikpe-Etim, Keppy Ekpenyong Bassey, Bimbo Manuel, Akin Lewis, Lord Frank, Osas Ighodaro, Taiwo Ajai-Lycett, Paul Sambo', 'Nigeria', 'August 27, 2021', '2021', 'TV-MA', '1 Season'),
('s200', 'Movie', 'Koi Aap Sa', 'Partho Mitra', 'Aftab Shivdasani, Natassha, Dipannita Sharma, Himanshu Mallik, Vaidya Advai, Pushy Anand, Shama Deshpande, Rajendra Gupta', 'India', 'August 27, 2021', '2006', 'TV-14', '135 min');

 
 
 
 
 
 
 
 



select "Varsha"  ,  "Varsha" ,  "Varsha" ;

--  while  loop 
/*WHILE condition DO
    statements;
END WHILE; */

-- print  numbers from 1 to  10 
DELIMITER //
CREATE PROCEDURE PrintNumbers()
BEGIN
    DECLARE i INT DEFAULT 1;
    WHILE i <= 10 DO
        SELECT i;
        SET i = i + 1;
    END WHILE;
END //
DELIMITER ;



call PrintNumbers() ;

-- print downward numbers from 10 to 1 
delimiter  //
create procedure downward_num()
begin 
declare  i  int default 10 ;
while i>=1  do
select i  ;
set i = i-1 ;
end  while  ;
end //
delimiter  ;
call downward_num() ;

--  print  even number  from 23 to 45  
delimiter //
create procedure even_num()
begin  
declare i  int default 23;
while  i<=45 do 
select i
where i%2 = 0  ;
set i  =  i+1 ;
end  while ;
end //
delimiter  ;
call  even_num() ;


delimiter //
create procedure even_num_23_to_45()
begin
declare i int default  24 ;
while  i<= 44 do 
select i  ;
set i =  i +2 ;
end  while ;
end //
delimiter  ;

call even_num_23_to_45() ;

--  print numbers divisible  by  3 and  5 between  100 to  300
delimiter //
create procedure num_div_3and5()
begin
declare i  int  default  100 ;
while  i  <= 300 do  
select  i  
where  i%3 = 0 and i%5 =0 ;
set i  =  i + 1 ;
end  while  ;
end //
delimiter  ;

call  num_div_3and5() ;


delimiter //
create procedure divisible_number()
begin
declare i int default 100 ;
while i<=300 do
if i%3 = 0 and i%5 = 0 then
select i  as divisible_number ;
end if ;
set i = i + 1 ;
end while ;
end //
delimiter ;

call divisible_number() ;


-- find  total of numbers from  1 to  10 
delimiter //
create procedure total()
begin 
declare i  int default  1 ; 
declare total int   default 0 ;
while  i  <= 10 do  
		set total  =  total +i ;
	    set  i  =  i+1 ;
        select total ;
end  while ;
end  //
delimiter ;

call total();

use day19 ;
-- find  count of numbers divisible by 7 from  1 to  70
delimiter //
create procedure num_Count()
begin 
declare i  int  default 1 ;
declare  count1 int default  0 ;
while i <= 70 do
      if i%7=0  then 
          set count1  =  count1 +1 ;
          end if  ;
	  set i  =  i +1  ;
end while  ; 
select count1 ;
end //
delimiter  ;

call num_Count();



-- find factorial of number  5
delimiter //
create procedure fact()
begin 
declare i  int  default 1 ;
declare  fact int default  1 ;
while i <= 5 do
          set fact =  fact*i ;
          set i  =  i +1  ;
end while  ; 
select fact ;
end //
delimiter  ;

call fact();


--  print  those characters which are present at  even position 


--  Repeat 
/* REPEAT
    statements;
UNTIL condition
END REPEAT;  */


#print numbers  from  1 to  5  
DELIMITER //
CREATE PROCEDURE PrintNumber()
BEGIN
    DECLARE i INT DEFAULT 1;
    REPEAT
        SELECT i;
        SET i = i + 1;
    UNTIL i > 5
    END REPEAT;
END //
DELIMITER ;  

call printnumber();

-- print downward numners from 10 to  1  using  repeat loop
delimiter  //
create procedure print_downward_num()
begin 
declare i  int default 10 ;
repeat 
     select  i ;
     set  i =  i-1 ; 
     until i <1  
 end repeat ;
 end // 
 delimiter  ;
 
     
call   print_downward_num() ;
end

-- find  factorial of  number using repeat loop
delimiter  //
create procedure factorial_number()
begin 
declare i  int  default 1 ;
declare fact  int default  1 ;
repeat
set fact  = fact*i ;
set i  =  i +1 ;
until  i  > 5
end  repeat  ;
select  fact ;
end //
delimiter  ;

call  factorial_number() ;


-- find count of even numbers from  1 to 1000 using repeat loop

delimiter //
create procedure even_number_count()
begin
declare i  int default 1  ;
declare cnt int default 0 ;
repeat 
if i %2 =0 then 
     set cnt = cnt + 1 ;
	 end if  ;
set i  =  i+1 ;
until  i > 1000  
end repeat  ;
select cnt ; 
end  //
delimiter  ;

call even_number_count() ;

DELIMITER //
CREATE PROCEDURE PrintNumber1()
BEGIN
    DECLARE i INT DEFAULT 1;

    REPEAT
        
        SET i = i + 1;
        SELECT i;
    UNTIL i > 5
    END REPEAT;
END //
DELIMITER ;  

call  printNUmber1() ;


DELIMITER //
CREATE PROCEDURE PrintNumber2()
BEGIN
    DECLARE i INT DEFAULT 1;
    REPEAT
        SET i = i + 1;
    UNTIL i > 5
    END REPEAT;
    SELECT i;
END //
DELIMITER ;  


call  printnumber2() ;

/* label_name: LOOP
    statements;

    IF condition THEN
        LEAVE label_name;
    END IF;
END LOOP; */



DELIMITER //

CREATE PROCEDURE PrintNumbers1to5()
BEGIN
    DECLARE i INT DEFAULT 1;

    myloop: LOOP
        SELECT i;
        SET i = i + 1;

        IF i > 5 THEN
            LEAVE myloop;
        END IF;
    END LOOP myloop;
END //

DELIMITER ; 



call   PrintNumbers1to5() ;


-- find sum of  numbers between 400 to 500

delimiter //
create procedure totalFrom400to500()
begin
declare i  int  default  400 ;
declare total  int default  0 ;
myloop  :  loop
set total  =  total +i ;
set i  =  i +1   ;
if  i >  500 then 
leave myloop  ;
end if  ;
end  loop  myloop ;
select total  ;
end //
delimiter  ;


call  totalFrom400to500() ;

use day19 ;
-- find  total  of numbers divisible by 3 from 3  to  300
delimiter //
create procedure totalNum3to300()
begin
declare i  int  default 3  ;
declare  total  int  default 0  ;
myloop  :  loop 
if i%3 = 0 then 
set  total  = total +i ;
end if  ;
set i  =  i  +1  ;
if  i >  300 then 
leave myloop  ;
end  if  ;
end loop  myloop ;
select  total ;
end //
delimiter  ;

call totalNum3to300() ;

--

delimiter //
create procedure totalNumDivisibleby3(in num1 int , in num2 int)
begin
declare i  int  default num1  ;
declare  total  int  default 0  ;
myloop  :  loop 
if i%3 = 0 then 
set  total  = total +i ;
end if  ;
set i  =  i  +1  ;
if  i >  num2 then 
leave myloop  ;
end  if  ;
end loop  myloop ;
select  total ;
end //
delimiter  ;


call totalNumDivisibleby3(23 , 300) ;
call totalNumDivisibleby3(3, 300) ;
call totalNumDivisibleby3(278, 300) ;
call totalNumDivisibleby3(2, 30) ;

---------------------------------------------
-- isnull  ,  ifnull  , coalesce , index , intersect 
-----------------------------------------------

use day15 ;
select * from emp ;
select age  , isnull(age) from emp  ;

select age , ifnull(age, "data is missing") from emp ;

select count(age_data)
from (select  ifnull(age, "data is missing") as age_data from emp) 
as t  
where  age_data  =  "data is missing";


select count(age)  from  emp
where age is  not  null ;

-- find  count of  missing age with the help  of  ifnull function

select age  from emp  
where age is  null ;


select * from emp ;

select age  , email  , concat(coalesce(age , email), "." ,"123","tcs.com")
from  emp  ;
SELECT * FROM PERSON;
SELECT * FROM DEPT;


--Part � A: 
--1. Combine information from Person and Department table using cross join or Cartesian product. 


	SELECT *
	FROM PERSON
	 CROSS JOIN DEPT;
	

--2. Find all persons with their department name 


		SELECT PERSON_NAME,DEPARTMENT_NAME
		FROM PERSON
		LEFT JOIN DEPT
		ON PERSON.DEPARTMENT_ID=DEPT.DEPARTMENTID

--3. Find all persons with their department name & code


		SELECT PERSON_NAME,DEPARTMENT_NAME,DEPARTMENT_CODE
		FROM PERSON
		LEFT JOIN DEPT
		ON PERSON.DEPARTMENT_ID=DEPT.DEPARTMENTID;

--4. Find all persons with their department code and location. 



       SELECT PERSON_NAME,LOCATION,DEPARTMENT_CODE
		FROM PERSON
		LEFT JOIN DEPT
		ON PERSON.DEPARTMENT_ID=DEPT.DEPARTMENTID;
			
--5. Find the detail of the person who belongs to Mechanical department. 


        SELECT *
		FROM PERSON
		LEFT JOIN DEPT
		ON PERSON.DEPARTMENT_ID=DEPT.DEPARTMENTID
		WHERE DEPARTMENT_NAME='MECHENICAL';
			
--6. Final person�s name, department code and salary who lives in Ahmedabad city.  



		SELECT PERSON_NAME,DEPARTMENT_CODE,SALARY,CITY
		FROM PERSON
		LEFT JOIN DEPT
		ON PERSON.DEPARTMENT_ID=DEPT.DEPARTMENTID
		WHERE CITY='AHEMDABAD';


--7. Find the person's name whose department is in C-Block. 


		SELECT PERSON_NAME,LOCATION
		FROM PERSON
		LEFT JOIN DEPT
		ON PERSON.DEPARTMENT_ID=DEPT.DEPARTMENTID
		WHERE LOCATION='C-BLOCK';
			
--8. Retrieve person name, salary & department name who belongs to Jamnagar city. 

        SELECT PERSON_NAME,DEPARTMENT_NAME,SALARY,CITY
		FROM PERSON
		LEFT JOIN DEPT
		ON PERSON.DEPARTMENT_ID=DEPT.DEPARTMENTID
		WHERE CITY='JAMNAGAR';


--9. Retrieve person�s detail who joined the Civil department after 1-Aug-2001. 



		SELECT *
		FROM PERSON
		LEFT JOIN DEPT
		ON PERSON.DEPARTMENT_ID=DEPT.DEPARTMENTID
		WHERE DEPARTMENT_NAME='CIVIL' AND JOINING_DATE>='2001-08-01';


--10. Display all the person's name with the department whose joining date difference with the current date 
--is more than 365 days. 


      SELECT PERSON_NAME,DEPARTMENT_NAME
		FROM PERSON
		LEFT JOIN DEPT
		ON PERSON.DEPARTMENT_ID=DEPT.DEPARTMENTID
		WHERE (GETDATE()-JOINING_DATE)>=365;



--11. Find department wise person counts. 


        SELECT DEPARTMENT_NAME, COUNT(*) AS TOTAL_COUNTS
		FROM PERSON
		LEFT JOIN DEPT
		ON PERSON.DEPARTMENT_ID=DEPT.DEPARTMENTID
		GROUP BY DEPARTMENT_NAME;



--12. Give department wise maximum & minimum salary with department name. 



         SELECT DEPARTMENT_NAME, MIN(SALARY) AS MIN_SALARY,MAX(SALARY) AS MAX_SALARY
		FROM PERSON
		LEFT JOIN DEPT
		ON PERSON.DEPARTMENT_ID=DEPT.DEPARTMENTID
		GROUP BY DEPARTMENT_NAME;


--13. Find city wise total, average, maximum and minimum salary. 


        SELECT CITY, MIN(SALARY) AS MIN_SALARY,MAX(SALARY) AS MAX_SALARY,AVG(SALARY) AS AVG_CITY,SUM(SALARY) AS TOTAL_SALARY
		FROM PERSON
		LEFT JOIN DEPT
		ON PERSON.DEPARTMENT_ID=DEPT.DEPARTMENTID
		GROUP BY CITY;


			
--14. Find the average salary of a person who belongs to Ahmedabad city. 

       SELECT PERSON_NAME, AVG(SALARY) AS AVG_SALARY
		FROM PERSON
		LEFT JOIN DEPT
		ON PERSON.DEPARTMENT_ID=DEPT.DEPARTMENTID
		WHERE CITY='AHEMDABAD'
		GROUP BY PERSON_NAME;
		
--15. Produce Output Like: <PersonName> lives in <City> and works in <DepartmentName> Department. (In 
--single column) 


            SELECT
			PERSON_NAME+' LIVES IN '+CITY+' AND WORKS IN '+DEPARTMENT_NAME+' DEPARTMENT .'
			FROM PERSON
		  LEFT JOIN DEPT
		  ON PERSON.DEPARTMENT_ID=DEPT.DEPARTMENTID;


--Part � B: 
--1. Produce Output Like: <PersonName> earns <Salary> from <DepartmentName> department monthly. (In 
--single column) 


              SELECT
			PERSON_NAME+' EARNS '+CAST(SALARY AS VARCHAR)+' FROM '+DEPARTMENT_NAME+' DEPARTMENT MONTHLY.'
			FROM PERSON
		  LEFT JOIN DEPT
		  ON PERSON.DEPARTMENT_ID=DEPT.DEPARTMENTID;



--2. Find city & department wise total, average & maximum salaries. 
 

         SELECT CITY,DEPARTMENT_NAME, MIN(SALARY) AS MIN_SALARY,MAX(SALARY) AS MAX_SALARY,AVG(SALARY) AS AVG_CITY,SUM(SALARY) AS TOTAL_SALARY
		FROM PERSON
		LEFT JOIN DEPT
		ON PERSON.DEPARTMENT_ID=DEPT.DEPARTMENTID
		GROUP BY CITY,DEPARTMENT_NAME;

            
--3. Find all persons who do not belong to any department.


			
       SELECT PERSON_NAME
		FROM PERSON
		LEFT JOIN DEPT
		ON PERSON.DEPARTMENT_ID=DEPT.DEPARTMENTID
		WHERE DEPARTMENT_NAME IS NULL;
		

--4. Find all departments whose total salary is exceeding 100000. 

  
				
       SELECT DEPARTMENT_NAME,SUM(SALARY) AS TOTAL_SALARY
		FROM PERSON
		LEFT JOIN DEPT
		ON PERSON.DEPARTMENT_ID=DEPT.DEPARTMENTID
		GROUP BY DEPARTMENT_NAME
		HAVING SUM(SALARY)>100000;

--Part � C: 
--1. List all departments who have no person. 


		SELECT DEPARTMENT_NAME
		FROM PERSON
		LEFT JOIN DEPT
		ON PERSON.DEPARTMENT_ID=DEPT.DEPARTMENTID
		GROUP BY DEPARTMENT_NAME
		HAVING COUNT(*)=0;

--2. List out department names in which more than two persons are working. 

        SELECT DEPARTMENT_NAME
		FROM PERSON
		LEFT JOIN DEPT
		ON PERSON.DEPARTMENT_ID=DEPT.DEPARTMENTID
		GROUP BY DEPARTMENT_NAME
		HAVING COUNT(*)>2;
    

			
--3. Give a 10% increment in the computer department employee�s salary. (Use Update)

		UPDATE PERSON
		SET SALARY=1.1*SALARY
		FROM PERSON
		LEFT JOIN DEPT
		ON PERSON.DEPARTMENT_ID=DEPT.DEPARTMENTID
		WHERE DEPARTMENT_NAME='COMPUTER';

CREATE DATABASE Matches;
USE matches;

SELECT 
    *
FROM
    teams_after;

SELECT 
    *
FROM
    player_info_after;

SELECT 
    *
FROM
    player_performance_after;

SELECT 
    *
FROM
    mathes_after;

SELECT 
    ï»¿Team_ID, Team_Name, League
FROM
    teams_after;

SELECT 
    Founded_Year, Country, Stadium_Capacity, Coach_Name
FROM
    teams_after;

SELECT 
    Referee, Stadium, Ticket_Price, Is_Playoff
FROM
    mathes_after;

SELECT 
    Age, Nationality, Injury_Status
FROM
    player_info_after;

SELECT 
    Team_Name, League
FROM
    teams_after
ORDER BY League;

SELECT 
    `Rating (1-10)`, Passes_Completed, Goals
FROM
    player_performance_after
ORDER BY Minutes_Played;


SELECT 
    *
FROM
    teams_after
WHERE
    League = 'Premier League';
    
SELECT 
    *
FROM
    player_info_after
WHERE
    Age > 30;
    
SELECT DISTINCT
    League
FROM
    teams_after;
      
SELECT 
    Team_Name
FROM
    teams_after;
    
SELECT 
    Team_Name AS Team, League AS Competition
FROM
    teams_after;
    
SELECT 
    *
FROM
    player_info_after
WHERE
    Age > 25 AND Injury_Status = 'Injured';

SELECT 
    *
FROM
    player_info_after
WHERE
    `Height (cm)` > 175
        OR Nationality = 'Germany';
        
SELECT 
    Name, Age
FROM
    player_info_after
WHERE
    Age BETWEEN 20 AND 25;
    
SELECT 
    *
FROM
    teams_after
WHERE
    League IN ('Premier League' , 'La Liga');
    
SELECT 
    *
FROM
    player_info_after
WHERE
    Name LIKE 'A%';
        
SELECT 
    *
FROM
    player_info_after
WHERE
    Name NOT LIKE '%son%';
    
SELECT 
    *
FROM
    player_performance_after
WHERE
    Assists IS NOT NULL;
    
SELECT 
    *
FROM
    player_performance_after
WHERE
    Goals IS NOT NULL;
    
SELECT 
    *
FROM
    player_info_after
ORDER BY Age DESC
LIMIT 5;
            
SELECT 
    Name, Age
FROM
    player_info_after
ORDER BY Age DESC;

SELECT 
    Name, Age, `Height (cm)`
FROM
    player_info_after
ORDER BY `Height (cm)` , Age DESC;

SELECT 
    Name, Age, Age + 1 AS Age_Next_Year
FROM
    player_info_after;
            
SELECT 
    CONCAT(Name, ' - ', Nationality) AS Player_Info
FROM
    player_info_after;
        
SELECT 
    Name, LENGTH(Name) AS Name_Length
FROM
    player_info_after;
    
SELECT 
    UPPER(Name) AS Upper_Name, LOWER(Nationality) AS Lower_Nationality
FROM
    player_info_after;    
    
SELECT 
    Name, ROUND(Age, 0) AS Rounded_Age
FROM
    player_info_after;
    
SELECT 
    COUNT(*)
FROM
    matches_after;
  
SELECT 
    AVG(`Height (cm)`) AS Avg_Height,
    MAX(`Height (cm)`) AS Max_Height,
    MIN(`Height (cm)`) AS Min_Height
FROM
    player_info_after;
    
SELECT 
    p.Name, p.Age, t.Team_Name
FROM
    player_info_after p
        JOIN
    teams_after t ON  t.ï»¿Team_ID = p.Team_ID ;
    
SELECT 
    p.Name, t.Team_Name, t.League
FROM
    player_info_after p
        JOIN
    teams_after t ON p.Team_ID = t.ï»¿Team_ID
WHERE
    t.League = 'La Liga';
        
SELECT 
    p.Name, p.Age, t.Team_Name
FROM
    player_info_after p
        JOIN
    teams_after t ON p.Team_ID = t.ï»¿Team_ID
ORDER BY p.Age DESC;

SELECT 
    p.Name, pp.Goals, pp.Assists
FROM
    player_performance_after pp
        JOIN
    player_info_after p ON pp.ï»¿Player_ID = p.ï»¿Player_ID;
    
SELECT 
    p.Name, t.Team_Name, pp.Goals, pp.Assists
FROM
    player_performance_after pp
        JOIN
    player_info_after p ON pp.ï»¿Player_ID = p.ï»¿Player_ID
        JOIN
    teams_after t ON p.Team_ID = t.ï»¿Team_ID;
    
SELECT 
    p.Name, pp.Goals
FROM
    player_performance_after pp
        JOIN
    player_info_after p ON pp.ï»¿Player_ID = p.ï»¿Player_ID
WHERE
    pp.Goals > 0;
    
    










  
    


    
    
  
   
    
    
    








   
    

 








create database ipl;
use ipl;
SHOW TABLES;
SHOW TABLES;
DESC players_info_2024;
DESC ipl_teams_2024_info;
ALTER TABLE ipl_teams_2024_info
RENAME TO teams_2024_info;
ALTER TABLE players
RENAME TO players_2024;
RENAME TABLE `ipl_ballbyball2008_2024(updated)`  TO deliveries;
show tables;
RENAME TABLE team_performance_2024 to team_performance;
show tables;

DESC deliveries;
DESC teams_2024_info;
DESC players_2024;
DESC team_performance;

SELECT COLUMN_NAME, TABLE_NAME 
FROM INFORMATION_SCHEMA.COLUMNS 
WHERE TABLE_SCHEMA = 'ipl'
ORDER BY TABLE_NAME, ORDINAL_POSITION;



select striker , sum(runs_scored) as total_runs
from deliveries 
group by striker
order by total_runs desc
limit 1;


select `Bowling team` , sum(extras) as total_extras
from deliveries
group by `Bowling team`
order by total_extras  asc
limit 1 ;

select `batting team`, sum(runs_scored) as total_team_runs
from deliveries
group by `batting team`
order by total_team_runs desc ;

select Bowler,
    ROUND(SUM(runs_scored + extras) / (COUNT(*) / 6.0), 2) AS economy_rate
FROM deliveries
WHERE `type of extras` NOT IN ('wide', 'no ball')
GROUP BY Bowler
HAVING COUNT(*) >= 120
ORDER BY economy_rate ASC
LIMIT 5;

select striker , count(*) as balls_faced
from deliveries
where `type of extras` != 'wide'
group by striker
order by `balls_faced` desc
limit 1 ;

select `bowling team` , count(distinct concat(`match id` , `ball no`)) as total_overs
from deliveries
group by `bowling team`
order by total_overs  desc
limit 1;


select Striker,
       ROUND(SUM(runs_scored) / COUNT(*), 2) AS avg_runs_per_ball
FROM deliveries
GROUP BY Striker
ORDER BY avg_runs_per_ball DESC;


SELECT 
    Teams,
    COUNT(CASE WHEN TRIM(win_margin) = TRIM(Teams) THEN 1 END) AS wins,
    COUNT(*) AS total_matches,
    ROUND(
        COUNT(CASE WHEN TRIM(win_margin) = TRIM(Teams) THEN 1 END) * 100.0 / COUNT(*),
    2) AS win_percentage
FROM team_performance
GROUP BY Teams
ORDER BY win_percentage DESC;


SELECT `Player Name`, `player role`
FROM players_2024
WHERE `Player role` = 'Allrounder';


SELECT `Batting team`,
       ROUND(SUM(runs_scored) / COUNT(DISTINCT CONCAT(`Match id`, `Innings No`, `Ball No`)), 2) AS avg_runs_per_over
FROM deliveries
GROUP BY `Batting team`
ORDER BY avg_runs_per_over DESC;



















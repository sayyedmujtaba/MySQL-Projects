create table psl_complete_data2 like psl_complete_data;
insert into psl_complete_data2
select *
from psl_complete_data2
;

-- all venues
select venue
from psl_complete_data2
group by venue;

-- all batters in PSL
SELECT COUNT(DISTINCT batter)
FROM psl_complete_data2;

-- all bowlers in PSL
SELECT COUNT(DISTINCT bowler)
FROM psl_complete_data2;

-- all player of matches in PSL
SELECT COUNT(DISTINCT player_of_match)
FROM psl_complete_data2;

-- venues per season
select season, venue
from psl_complete_data2
where season = 2020 
group by season, venue;

-- matches in a specific venue
select row_number() over(order by match_id, `date`, season) as match_num,
match_id, `date`, season, venue, inning, batting_team, bowling_team, winner, win_by, match_type, player_of_match
from psl_complete_data2
where venue like "%Dubai%" and inning = 1
group by match_id, `date`, season, venue, inning, batting_team, bowling_team, winner, win_by, match_type, player_of_match
;

-- M amir vs babar azam
select season, venue, batter, batting_team,`over`, bowler,
row_number() over() as row_num
from psl_complete_data2
where is_wicket = 'True' and bowler = 'Mohammad Amir' and batter like 'Babar%'
;

-- every single match
select row_number() over(order by match_id, `date`, season) as match_num,
match_id, `date`, season, venue, inning, batting_team, bowling_team, winner, win_by, match_type, player_of_match
from psl_complete_data2
where inning=1
group by match_id, `date`, season, venue, inning, batting_team, bowling_team, winner, win_by, match_type, player_of_match
order by match_id, `date`, season asc
;

-- non regular matches details
select match_id, `date`, season, venue, inning, batting_team, bowling_team, winner, win_by, match_type, player_of_match,
row_number() over(order by match_id, `date`, season) as row_num
from psl_complete_data2
where inning=1 and match_type != 'Regular'
group by match_id, `date`, season, venue, inning, batting_team, bowling_team, winner, win_by, match_type, player_of_match
order by match_id, season asc
;

-- Details for final matches
select match_id, `date`, season, venue, inning, batting_team, bowling_team, winner, win_by, match_type, player_of_match,
row_number() over(order by match_id, `date`, season) as row_num
from psl_complete_data2
where inning=1 and match_type = 'FINAL'
group by match_id, `date`, season, venue, inning, batting_team, bowling_team, winner, win_by, match_type, player_of_match
order by match_id, season asc
;

-- matches of a specific season
select match_id, `date`, season, venue, inning, batting_team, bowling_team, winner, win_by, match_type, player_of_match,
row_number() over(order by match_id, `date`, season) as row_num
from psl_complete_data2
where inning=1 and season = 2016
group by match_id, `date`, season, venue, inning, batting_team, bowling_team, winner, win_by, match_type, player_of_match
;

-- number of matches played per season
select season, count(distinct match_id) as total_matches_played
from psl_complete_data2
where inning = 1
group by season
order by season
;

-- hoghest numbers of POTM for each player
with potm_counts as
(
	select player_of_match as POTM, count(distinct match_id) as totalPOTM
	from psl_complete_data2
	where player_of_match is not null
	group by POTM
	order by totalPOTM desc
)
select 
	row_number() over(order by totalPOTM desc) as S_No,
	rank() over(order by totalPOTM desc) as ranking,
	POTM,
	totalPOTM
from potm_counts
-- where totalPOTM >= 5
order by totalPOTM desc
;

-- lets check every single match with a specific player of match
-- every single match
select row_number() over(order by match_id, `date`, season) as match_num,
match_id, `date`, season, venue, inning, batting_team, bowling_team, winner, win_by, match_type, player_of_match
from psl_complete_data2
where inning=1 and player_of_match like '%saim%'
group by match_id, `date`, season, venue, inning, batting_team, bowling_team, winner, win_by, match_type, player_of_match
order by match_id, `date`, season asc
;

-- Matches won by depending the target
select row_number() over(order by match_id, `date`, season) as match_num,
match_id, `date`, season, venue, inning, batting_team, bowling_team, winner, win_by, match_type, player_of_match
from psl_complete_data2
where inning=1 and win_by like '%runs%' -- here we can also add the match won at a specific venue
group by match_id, `date`, season, venue, inning, batting_team, bowling_team, winner, win_by, match_type, player_of_match
order by match_id, `date`, season asc
;

-- matches won by chasing the target
select row_number() over(order by match_id, `date`, season) as match_num,
match_id, `date`, season, venue, inning, batting_team, bowling_team, winner, win_by, match_type, player_of_match
from psl_complete_data2
where inning=2 and win_by like '%wickets%' -- here we can also add the match won at a specific venue
group by match_id, `date`, season, venue, inning, batting_team, bowling_team, winner, win_by, match_type, player_of_match
order by match_id, `date`, season asc
;
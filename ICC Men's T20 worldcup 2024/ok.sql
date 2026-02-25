DROP TABLE IF EXISTS raw_matches;

CREATE TABLE raw_matches (
    match_no VARCHAR(20),
    match_date VARCHAR(50),      -- Changed to VARCHAR to handle "Saturday, Jun 1"
    venue VARCHAR(255),
    team1 VARCHAR(100),
    team2 VARCHAR(100),
    stage VARCHAR(50),raw_matchesraw_matches
    toss_winner VARCHAR(100),
    toss_decision VARCHAR(20),
    first_innings_score INT,
    first_innings_wickets INT,   -- Added: Column J in image
    second_innings_score INT,
    second_innings_wickets INT,  -- Added: Column L in image
    winner VARCHAR(100),
    method VARCHAR(50),          -- Added: Column N in image
    won_by VARCHAR(20),          -- Added: Column O in image
    winning_margin INT,          -- Added: Column P in image
    top_scorer VARCHAR(100),
    highest_score INT,
    best_bowler VARCHAR(100),
    wickets_taken INT,
    runs_given INT,
    player_of_match VARCHAR(100)
);
INSERT INTO Teams (team_name)
SELECT DISTINCT team1 FROM raw_matches
UNION
SELECT DISTINCT team2 FROM raw_matches
UNION
SELECT DISTINCT winner FROM raw_matches;

INSERT INTO Venues (venue_name)
SELECT DISTINCT venue FROM raw_matches;

INSERT INTO Matches
(match_no, match_date, venue_id, team1_id, team2_id,
 toss_winner_id, toss_decision, winner_id, stage)

SELECT
    r.match_no,
    -- This function converts the text string to a real MySQL date
    STR_TO_DATE(r.match_date, '%W,%M %e,%Y'), 
    v.venue_id,
    t1.team_id,
    t2.team_id,
    tw.team_id,
    r.toss_decision,
    w.team_id,
    r.stage

FROM raw_matches r
JOIN Venues v ON r.venue = v.venue_name
JOIN Teams t1 ON r.team1 = t1.team_name
JOIN Teams t2 ON r.team2 = t2.team_name
JOIN Teams tw ON r.toss_winner = tw.team_name
JOIN Teams w ON r.winner = w.team_name;

Insert into innings (match_id, innings_number, score)
select m.match_id, 1, r.first_innings_score
from raw_matches r
JOIN Matches m ON r.match_no = m.match_no;

INSERT INTO Player_Performance
(match_id, top_scorer, highest_score,
 best_bowler, wickets_taken, runs_given, player_of_match)

SELECT
    m.match_id,
    r.top_scorer,
    r.highest_score,
    r.best_bowler,
    r.wickets_taken,
    r.runs_given,
    r.player_of_match

FROM raw_matches r
JOIN Matches m ON r.match_no = m.match_no;


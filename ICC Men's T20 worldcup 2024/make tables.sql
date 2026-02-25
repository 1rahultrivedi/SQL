create database worldcup;
use worldcup;
create table teams(
	team_id int primary key auto_increment,
    team_name varchar(100) unique
);

CREATE TABLE Venues (
    venue_id INT PRIMARY KEY AUTO_INCREMENT,
    venue_name VARCHAR(255),
    city VARCHAR(100),
    country VARCHAR(100)
);

CREATE TABLE Matches (
    match_id INT PRIMARY KEY AUTO_INCREMENT,
    match_no VARCHAR(20),
    match_date DATE,
    venue_id INT,
    team1_id INT,
    team2_id INT,
    stage VARCHAR(50),
    toss_winner_id INT,
    toss_decision VARCHAR(20),
    winner_id INT,
    method VARCHAR(50),
    win_type VARCHAR(20),
    win_margin INT,
    FOREIGN KEY (venue_id) REFERENCES Venues(venue_id),
    FOREIGN KEY (team1_id) REFERENCES Teams(team_id),
    FOREIGN KEY (team2_id) REFERENCES Teams(team_id),
    FOREIGN KEY (toss_winner_id) REFERENCES Teams(team_id),
    FOREIGN KEY (winner_id) REFERENCES Teams(team_id)
);

use worldcup;
	CREATE TABLE Innings (
    innings_id INT PRIMARY KEY AUTO_INCREMENT,
    match_id INT,
    innings_number INT,
    score INT,
    wickets INT,
    FOREIGN KEY (match_id) REFERENCES Matches(match_id)
);

CREATE TABLE Player_Performance (
    performance_id INT PRIMARY KEY AUTO_INCREMENT,
    match_id INT,
    top_scorer VARCHAR(100),
    highest_score INT,
    best_bowler VARCHAR(100),
    wickets_taken INT,
    runs_given INT,
    player_of_match VARCHAR(100),
    FOREIGN KEY (match_id) REFERENCES Matches(match_id)
);
	
    

CREATE TABLE raw_table (
    `Match No.` VARCHAR(50),
    `Date` VARCHAR(100),
    `Venue` VARCHAR(255),
    `1st Team` VARCHAR(100),
    `2nd Team` VARCHAR(100),
    `Stage` VARCHAR(50),
    `Toss Winning` VARCHAR(100),
    `Toss Decision` VARCHAR(50),
    `First Innings Score` VARCHAR(50),
    `Fall of wickets First Innings` VARCHAR(50),
    `Second Innings Score` VARCHAR(50),
    `Fall of wickets Second Innings` VARCHAR(50),
    `Winners` VARCHAR(100),
    `Method` VARCHAR(50),
    `Won by` VARCHAR(50),
    `Winning Margin` VARCHAR(50),
    `Top Scorer` VARCHAR(100),
    `Highest Score` VARCHAR(50),
    `Best Bowler` VARCHAR(100),
    `Best Bowler Figure(Wickets Taken)` VARCHAR(50),
    `Best Bowler Figure(Runs Recieved)` VARCHAR(50),
    `Player Of The Match` VARCHAR(100)
);

LOAD DATA INFILE 'C:/path/to/your/ICC Mens T20 Worldcup.csv'
INTO TABLE raw_table
FIELDS TERMINATED BY ',' 
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;




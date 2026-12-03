CREATE TABLE athletes (
    id INTEGER PRIMARY KEY GENERATED ALWAYS AS IDENTITY,
    name TEXT,
    sport TEXT
);

INSERT INTO athletes (name, sport) VALUES
  ('LeBron James', 'Basketball'),
  ('Serena Williams', 'Tennis'),
  ('Michael Jordan', 'Basketball'),
  ('Kobe Bryant', 'Basketball'),
  ('Cristiano Ronaldo', 'Soccer'),
  ('Lionel Messi', 'Soccer'),
  ('Tom Brady', 'Football'),
  ('Usain Bolt', 'Track and Field');
-- Do not modify above this line. --

-- WHERE is used to filter based on specified arguments. Basically an IF -- 

SELECT name, sport from athletes WHERE sport = 'Basketball'




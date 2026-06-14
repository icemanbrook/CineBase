DROP TABLE IF EXISTS reviews;
DROP TABLE IF EXISTS movies;

CREATE TABLE movies (
    id       INTEGER PRIMARY KEY,
    title    TEXT NOT NULL,
    year     INTEGER,
    rating   REAL,
    genre    TEXT,
    plot     TEXT,
    cast     TEXT,
    director TEXT,
    duration INTEGER
);

CREATE TABLE reviews (
    id       INTEGER PRIMARY KEY AUTOINCREMENT,
    movie_id INTEGER,
    author   TEXT,
    stars    INTEGER,
    body     TEXT,
    FOREIGN KEY(movie_id) REFERENCES movies(id)
);

-- ROMANCE (17)
INSERT INTO movies VALUES (1,  'Titanic',                    1997, 7.9, 'Romance', 'A poor artist and a rich socialite fall in love aboard the ill-fated RMS Titanic.',                          'Leonardo DiCaprio, Kate Winslet, Billy Zane',            'James Cameron',       194);
INSERT INTO movies VALUES (2,  'The Notebook',               2004, 7.8, 'Romance', 'A poor young man falls for a rich girl and they struggle against her family to be together.',                'Ryan Gosling, Rachel McAdams, James Garner',             'Nick Cassavetes',     123);
INSERT INTO movies VALUES (3,  'Pride and Prejudice',        2005, 7.8, 'Romance', 'Sparks fly between headstrong Elizabeth Bennet and the wealthy arrogant Mr. Darcy.',                         'Keira Knightley, Matthew Macfadyen, Judi Dench',         'Joe Wright',          129);
INSERT INTO movies VALUES (4,  'La La Land',                 2016, 8.0, 'Romance', 'A jazz musician and an aspiring actress fall in love in Los Angeles while chasing their dreams.',            'Ryan Gosling, Emma Stone, John Legend',                  'Damien Chazelle',     128);
INSERT INTO movies VALUES (5,  'Before Sunrise',             1995, 8.1, 'Romance', 'A young American and a French woman spend a magical night walking and talking through Vienna.',              'Ethan Hawke, Julie Delpy',                               'Richard Linklater',   101);
INSERT INTO movies VALUES (6,  'Casablanca',                 1942, 8.5, 'Romance', 'A cynical American nightclub owner reunites with a lost love in WWII Casablanca.',                          'Humphrey Bogart, Ingrid Bergman, Paul Henreid',          'Michael Curtiz',      102);
INSERT INTO movies VALUES (7,  'Eternal Sunshine',           2004, 8.3, 'Romance', 'A couple undergoes a procedure to erase each other from their memories after a painful breakup.',           'Jim Carrey, Kate Winslet, Tom Wilkinson',                'Michel Gondry',       108);
INSERT INTO movies VALUES (8,  'Amelie',                     2001, 8.3, 'Romance', 'A shy Parisian waitress decides to secretly change the lives of those around her for the better.',          'Audrey Tautou, Mathieu Kassovitz, Rufus',                'Jean-Pierre Jeunet',  122);
INSERT INTO movies VALUES (9,  'Roman Holiday',              1953, 8.0, 'Romance', 'A princess on a secret holiday in Rome falls for an American journalist.',                                  'Audrey Hepburn, Gregory Peck, Eddie Albert',             'William Wyler',       118);
INSERT INTO movies VALUES (10, 'About Time',                 2013, 7.8, 'Romance', 'A young man with the ability to time travel tries to improve his love life and the lives of his family.',   'Domhnall Gleeson, Rachel McAdams, Bill Nighy',           'Richard Curtis',      123);
INSERT INTO movies VALUES (11, 'When Harry Met Sally',       1989, 7.7, 'Romance', 'Two friends ponder whether men and women can ever truly just be friends over the course of many years.',    'Billy Crystal, Meg Ryan, Carrie Fisher',                 'Rob Reiner',           95);
INSERT INTO movies VALUES (12, 'Her',                        2013, 8.0, 'Romance', 'A lonely writer develops an unlikely relationship with an artificial intelligence operating system.',        'Joaquin Phoenix, Scarlett Johansson, Amy Adams',         'Spike Jonze',         126);
INSERT INTO movies VALUES (13, 'Call Me By Your Name',       2017, 7.9, 'Romance', 'A romance blossoms between a teenage boy and a handsome scholar visiting his family in 1980s Italy.',       'Timothee Chalamet, Armie Hammer, Michael Stuhlbarg',     'Luca Guadagnino',     132);
INSERT INTO movies VALUES (14, 'Brokeback Mountain',         2005, 7.7, 'Romance', 'Two cowboys develop a complex romantic relationship that spans over two decades.',                           'Heath Ledger, Jake Gyllenhaal, Anne Hathaway',           'Ang Lee',             134);
INSERT INTO movies VALUES (15, 'Portrait of a Lady on Fire', 2019, 8.1, 'Romance', 'A painter and her reluctant subject develop a passionate connection in 18th century France.',               'Noemie Merlant, Adele Haenel, Luana Bajrami',            'Celine Sciamma',      122);
INSERT INTO movies VALUES (16, 'Crazy Rich Asians',          2018, 6.9, 'Romance', 'An American professor accompanies her boyfriend to Singapore and discovers he is from an ultra-rich family.','Constance Wu, Henry Golding, Michelle Yeoh',             'Jon M. Chu',          120);
INSERT INTO movies VALUES (17, 'Notting Hill',               1999, 7.1, 'Romance', 'A London bookshop owner falls in love with the world most famous movie star.',                              'Hugh Grant, Julia Roberts, Richard McCabe',              'Roger Michell',       124);

-- ACTION (17)
INSERT INTO movies VALUES (18, 'The Dark Knight',            2008, 9.0, 'Action',  'Batman battles the Joker a criminal mastermind who is plunging Gotham City into complete anarchy.',         'Christian Bale, Heath Ledger, Aaron Eckhart',            'Christopher Nolan',   152);
INSERT INTO movies VALUES (19, 'Mad Max Fury Road',          2015, 8.1, 'Action',  'A woman rebels against a tyrannical ruler in the post-apocalyptic wasteland alongside a mysterious drifter.','Tom Hardy, Charlize Theron, Nicholas Hoult',            'George Miller',       120);
INSERT INTO movies VALUES (20, 'Die Hard',                   1988, 8.2, 'Action',  'A New York cop tries to save his wife and others taken hostage in an LA skyscraper on Christmas Eve.',      'Bruce Willis, Alan Rickman, Bonnie Bedelia',             'John McTiernan',      132);
INSERT INTO movies VALUES (21, 'John Wick',                  2014, 7.4, 'Action',  'An ex-hitman comes out of retirement to track the gangsters who killed his dog and stole his car.',         'Keanu Reeves, Michael Nyqvist, Alfie Allen',             'Chad Stahelski',      101);
INSERT INTO movies VALUES (22, 'Gladiator',                  2000, 8.5, 'Action',  'A betrayed Roman general fights his way through the gladiatorial arena to seek revenge on the corrupt emperor.','Russell Crowe, Joaquin Phoenix, Connie Nielsen',       'Ridley Scott',        155);
INSERT INTO movies VALUES (23, 'Avengers Endgame',           2019, 8.4, 'Action',  'The surviving Avengers assemble once more to reverse Thanos devastating actions and restore the universe.',  'Robert Downey Jr., Chris Evans, Scarlett Johansson',     'Anthony Russo',       181);
INSERT INTO movies VALUES (24, 'Top Gun Maverick',           2022, 8.3, 'Action',  'After 30 years Maverick is called back to train a new generation of Top Gun graduates for a deadly mission.','Tom Cruise, Miles Teller, Jennifer Connelly',           'Joseph Kosinski',     131);
INSERT INTO movies VALUES (25, 'Kill Bill Vol 1',            2003, 8.1, 'Action',  'A former assassin known as the Bride seeks revenge on the team that tried to kill her on her wedding day.',  'Uma Thurman, Lucy Liu, Vivica A. Fox',                   'Quentin Tarantino',   111);
INSERT INTO movies VALUES (26, 'The Matrix',                 1999, 8.7, 'Action',  'A computer hacker discovers reality is a simulation and joins a rebellion against machine overlords.',       'Keanu Reeves, Laurence Fishburne, Carrie-Anne Moss',     'The Wachowskis',      136);
INSERT INTO movies VALUES (27, 'Edge of Tomorrow',           2014, 7.9, 'Action',  'A soldier relives the same day of brutal alien combat over and over gaining more skill each iteration.',    'Tom Cruise, Emily Blunt, Bill Paxton',                   'Doug Liman',          113);
INSERT INTO movies VALUES (28, 'The Bourne Identity',        2002, 7.9, 'Action',  'A man found at sea with no memory must figure out who he is while being hunted by professional assassins.',  'Matt Damon, Franka Potente, Chris Cooper',               'Doug Liman',          119);
INSERT INTO movies VALUES (29, 'Heat',                       1995, 8.3, 'Action',  'A veteran LAPD detective and a brilliant bank robber share mutual respect as they hunt each other.',        'Al Pacino, Robert De Niro, Val Kilmer',                  'Michael Mann',        170);
INSERT INTO movies VALUES (30, 'Speed',                      1994, 7.2, 'Action',  'A young LAPD officer must keep a city bus above 50 mph or a bomb planted by a madman will explode.',        'Keanu Reeves, Sandra Bullock, Dennis Hopper',            'Jan de Bont',         116);
INSERT INTO movies VALUES (31, 'The Raid',                   2011, 7.6, 'Action',  'A SWAT team becomes trapped inside a rundown apartment building controlled by a ruthless drug lord.',       'Iko Uwais, Ananda George, Ray Sahetapy',                 'Gareth Evans',        101);
INSERT INTO movies VALUES (32, 'Black Panther',              2018, 7.3, 'Action',  'The king of Wakanda faces a powerful challenger who wants to weaponize their advanced technology.',         'Chadwick Boseman, Michael B. Jordan, Lupita Nyongo',     'Ryan Coogler',        134);
INSERT INTO movies VALUES (33, 'Crouching Tiger Hidden Dragon',2000,7.9,'Action',  'Two warriors in pursuit of a stolen magical sword cross paths in an epic tale of ancient China.',           'Chow Yun-fat, Michelle Yeoh, Zhang Ziyi',                'Ang Lee',             120);
INSERT INTO movies VALUES (34, 'Mission Impossible Fallout', 2018, 7.7, 'Action',  'Ethan Hunt races against time after a mission goes dangerously wrong with nuclear plutonium at stake.',    'Tom Cruise, Henry Cavill, Ving Rhames',                  'Christopher McQuarrie',147);

-- THRILLER (16)
INSERT INTO movies VALUES (35, 'The Silence of the Lambs',   1991, 8.6, 'Thriller','An FBI trainee enlists the help of cannibalistic genius Hannibal Lecter to catch another serial killer.',   'Jodie Foster, Anthony Hopkins, Scott Glenn',             'Jonathan Demme',      118);
INSERT INTO movies VALUES (36, 'Parasite',                   2019, 8.5, 'Thriller','A poor family schemes to infiltrate the household of a wealthy family with increasingly dark consequences.',  'Song Kang-ho, Lee Sun-kyun, Cho Yeo-jeong',             'Bong Joon-ho',        132);
INSERT INTO movies VALUES (37, 'Se7en',                      1995, 8.6, 'Thriller','Two detectives hunt a serial killer who uses the seven deadly sins as his disturbing modus operandi.',       'Brad Pitt, Morgan Freeman, Gwyneth Paltrow',             'David Fincher',       127);
INSERT INTO movies VALUES (38, 'Gone Girl',                  2014, 8.1, 'Thriller','A man becomes the prime suspect when his wife mysteriously disappears on their fifth wedding anniversary.',   'Ben Affleck, Rosamund Pike, Neil Patrick Harris',        'David Fincher',       149);
INSERT INTO movies VALUES (39, 'Get Out',                    2017, 7.7, 'Thriller','A Black man visits his white girlfriend family estate and uncovers a profoundly disturbing secret.',         'Daniel Kaluuya, Allison Williams, Bradley Whitford',     'Jordan Peele',        104);
INSERT INTO movies VALUES (40, 'Oldboy',                     2003, 8.4, 'Thriller','A man imprisoned for 15 years without explanation is suddenly freed and obsessively hunts his captors.',     'Choi Min-sik, Yoo Ji-tae, Gang Hye-jung',               'Park Chan-wook',      120);
INSERT INTO movies VALUES (41, 'Prisoners',                  2013, 8.1, 'Thriller','A desperate father takes the law into his own hands when his daughter vanishes and police stall.',           'Hugh Jackman, Jake Gyllenhaal, Viola Davis',             'Denis Villeneuve',    153);
INSERT INTO movies VALUES (42, 'No Country for Old Men',     2007, 8.1, 'Thriller','A hunter stumbles upon drug money in the Texas desert and is relentlessly pursued by a methodical killer.',  'Tommy Lee Jones, Javier Bardem, Josh Brolin',            'Coen Brothers',       122);
INSERT INTO movies VALUES (43, 'Knives Out',                 2019, 7.9, 'Thriller','A sharp detective investigates the mysterious death of a wealthy patriarch from a dysfunctional family.',    'Daniel Craig, Chris Evans, Ana de Armas',                'Rian Johnson',        130);
INSERT INTO movies VALUES (44, 'The Sixth Sense',            1999, 8.1, 'Thriller','A child psychologist works with a troubled boy who claims he is visited by the dead who do not know it.',   'Bruce Willis, Haley Joel Osment, Toni Collette',         'M. Night Shyamalan',  107);
INSERT INTO movies VALUES (45, 'Memento',                    2000, 8.4, 'Thriller','A man with short-term memory loss uses notes and tattoos to hunt down the killer of his wife.',             'Guy Pearce, Carrie-Anne Moss, Joe Pantoliano',           'Christopher Nolan',   113);
INSERT INTO movies VALUES (46, 'Nightcrawler',               2014, 7.9, 'Thriller','A driven and morally hollow young man plunges into the ruthless world of LA crime journalism.',             'Jake Gyllenhaal, Rene Russo, Bill Paxton',               'Dan Gilroy',          117);
INSERT INTO movies VALUES (47, 'A Quiet Place',              2018, 7.5, 'Thriller','A family struggles to survive in a post-apocalyptic world where blind creatures hunt purely by sound.',      'Emily Blunt, John Krasinski, Millicent Simmonds',        'John Krasinski',       90);
INSERT INTO movies VALUES (48, 'Hereditary',                 2018, 7.3, 'Thriller','After their grandmother dies disturbing secrets about the family history begin to surface with terrifying results.','Toni Collette, Milly Shapiro, Gabriel Byrne',        'Ari Aster',           127);
INSERT INTO movies VALUES (49, 'Shutter Island',             2010, 8.1, 'Thriller','A US Marshal investigates a remote island psychiatric facility after one of its most dangerous patients vanishes.','Leonardo DiCaprio, Mark Ruffalo, Ben Kingsley',      'Martin Scorsese',     138);
INSERT INTO movies VALUES (50, 'Zodiac',                     2007, 7.7, 'Thriller','A cartoonist reporter and detective become obsessed with the unsolved Zodiac killer case in 1970s San Francisco.','Jake Gyllenhaal, Mark Ruffalo, Robert Downey Jr.',    'David Fincher',       157);

-- REVIEWS
INSERT INTO reviews(movie_id,author,stars,body) VALUES (1,'CineMax99',5,'An absolute masterpiece. The love story hits different on every rewatch.');
INSERT INTO reviews(movie_id,author,stars,body) VALUES (1,'FilmNerd42',4,'Visually stunning. The ending wrecks me every single time.');
INSERT INTO reviews(movie_id,author,stars,body) VALUES (1,'MovieBuff',3,'Great spectacle but some of the dialogue feels a little dated now.');
INSERT INTO reviews(movie_id,author,stars,body) VALUES (2,'RomanceQueen',5,'Ryan Gosling and Rachel McAdams have incredible on-screen chemistry.');
INSERT INTO reviews(movie_id,author,stars,body) VALUES (2,'CasualViewer',4,'Classic tearjerker. Gets you every single time without fail.');
INSERT INTO reviews(movie_id,author,stars,body) VALUES (4,'MusicLover',5,'The music the cinematography the performances - all absolutely perfect.');
INSERT INTO reviews(movie_id,author,stars,body) VALUES (4,'DreamChaser',5,'A love letter to dreamers everywhere. Bittersweet and stunningly beautiful.');
INSERT INTO reviews(movie_id,author,stars,body) VALUES (5,'WalkAndTalk',5,'The most romantic film ever made. Just two people talking and walking in Vienna.');
INSERT INTO reviews(movie_id,author,stars,body) VALUES (6,'ClassicFan',5,'Timeless. Bogarts performance is simply one of the all-time greats in cinema.');
INSERT INTO reviews(movie_id,author,stars,body) VALUES (7,'Mindblown2024',5,'A heartbreaking look at love and memory. Utterly unique and completely devastating.');
INSERT INTO reviews(movie_id,author,stars,body) VALUES (12,'FutureLove',5,'Joaquin Phoenix makes you believe every single word. Haunting and deeply tender.');
INSERT INTO reviews(movie_id,author,stars,body) VALUES (15,'ArtHouseFan',5,'One of the most visually stunning and emotionally resonant films in recent memory.');
INSERT INTO reviews(movie_id,author,stars,body) VALUES (18,'GothamFan',5,'Heath Ledgers Joker is the greatest performance in superhero cinema history.');
INSERT INTO reviews(movie_id,author,stars,body) VALUES (18,'ActionJunkie',5,'Redefined what superhero films could be. A near-perfect film from start to finish.');
INSERT INTO reviews(movie_id,author,stars,body) VALUES (18,'NightOwl',4,'Incredibly tense throughout every scene. The interrogation scenes are unforgettable.');
INSERT INTO reviews(movie_id,author,stars,body) VALUES (19,'FuriosaFan',5,'Two hours of pure relentless adrenaline. George Miller is an absolute genius.');
INSERT INTO reviews(movie_id,author,stars,body) VALUES (19,'CinemaCritic',5,'Practical effects real stakes real danger - this is how action films should be made.');
INSERT INTO reviews(movie_id,author,stars,body) VALUES (22,'RomanFan',5,'Russell Crowe is utterly commanding. The gladiatorial fights are simply breathtaking.');
INSERT INTO reviews(movie_id,author,stars,body) VALUES (22,'EpicLover',4,'My name is Maximus Decimus Meridius. That scene alone is worth five stars.');
INSERT INTO reviews(movie_id,author,stars,body) VALUES (26,'RedPill',5,'Changed cinema forever. Nothing was quite the same after this film in 1999.');
INSERT INTO reviews(movie_id,author,stars,body) VALUES (26,'PhilosophyNerd',5,'Philosophy action and style blended into something genuinely extraordinary and unique.');
INSERT INTO reviews(movie_id,author,stars,body) VALUES (29,'CrimeLover',5,'When Pacino and De Niro finally share the screen together it is pure electric cinema.');
INSERT INTO reviews(movie_id,author,stars,body) VALUES (35,'CrimeFan',5,'Anthony Hopkins in just 16 minutes of screen time and you never forget him. Ever.');
INSERT INTO reviews(movie_id,author,stars,body) VALUES (35,'ThrillSeeker',5,'Clarice and Hannibals scenes together are the stuff of pure cinematic legend.');
INSERT INTO reviews(movie_id,author,stars,body) VALUES (36,'KoreanCinema',5,'Bong Joon-ho crafts a flawless class warfare thriller. Deserved every single award it received.');
INSERT INTO reviews(movie_id,author,stars,body) VALUES (36,'ShockedViewer',5,'The third act hits like a freight train. A true masterclass in escalating tension.');
INSERT INTO reviews(movie_id,author,stars,body) VALUES (37,'SevenDeadly',5,'What is in the box - one of the most haunting film finales ever committed to screen.');
INSERT INTO reviews(movie_id,author,stars,body) VALUES (37,'Fincher4Ever',5,'David Fincher at his absolute darkest and best. Dark relentless and absolutely brilliant.');
INSERT INTO reviews(movie_id,author,stars,body) VALUES (45,'MementoFan',5,'Told entirely in reverse chronological order and it still makes complete sense. Pure genius.');
INSERT INTO reviews(movie_id,author,stars,body) VALUES (49,'IslandMystery',5,'DiCaprio delivers one of his best ever performances. Mind-bending right to the last frame.');

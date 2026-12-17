-- https://drawsql.app/draw?t=9be88787-4a58-4bcd-a29a-21a922f48de6&view=1

INSERT INTO
  players (
    username,
    email,
    char_name,
    level,
    is_active,
    status,
    balance,
    distance,
    category,
    badges,
    metadata
  )
VALUES
  (
    'shadow01',
    'shadow01@mail.com',
    'Shadow Knight',
    15,
    TRUE,
    'active',
    1200.50,
    545.75,
    'warrior',
    ARRAY['starter', 'fighter'],
    '{"rank":"silver","region":"NA"}'
  ),
  (
    'heroic02',
    'heroic02@mail.com',
    'Captain Blaze',
    25,
    TRUE,
    'active',
    3500.00,
    1200.40,
    'hero',
    ARRAY['veteran', 'leader'],
    '{"rank":"gold","region":"EU"}'
  ),
  (
    'super03',
    'super03@mail.com',
    'Thunder X',
    40,
    TRUE,
    'active',
    8000.25,
    2500.12,
    'super_hero',
    ARRAY['elite', 'champion'],
    '{"rank":"diamond","region":"ASIA"}'
  ),
  (
    'warrior04',
    'warrior04@mail.com',
    'Iron Sword',
    12,
    FALSE,
    'inactive',
    500.00,
    200.00,
    'warrior',
    ARRAY['starter'],
    '{"rank":"bronze","region":"NA"}'
  ),
  (
    'hero05',
    'hero05@mail.com',
    'Fire Falcon',
    18,
    TRUE,
    'active',
    1750.75,
    720.50,
    'hero',
    ARRAY['fighter'],
    '{"rank":"silver","region":"EU"}'
  ),
  (
    'super06',
    'super06@mail.com',
    'Sky Guardian',
    35,
    TRUE,
    'active',
    6200.00,
    1980.25,
    'super_hero',
    ARRAY['elite'],
    '{"rank":"platinum","region":"ASIA"}'
  ),
  (
    'blade07',
    'blade07@mail.com',
    'Dark Blade',
    22,
    TRUE,
    'active',
    2900.50,
    870.30,
    'warrior',
    ARRAY['veteran'],
    '{"rank":"gold","region":"NA"}'
  ),
  (
    'storm08',
    'storm08@mail.com',
    'Storm Rider',
    28,
    TRUE,
    'banned',
    0.00,
    1100.75,
    'hero',
    ARRAY['leader'],
    '{"rank":"gold","region":"EU"}'
  ),
  (
    'nova09',
    'nova09@mail.com',
    'Nova Strike',
    45,
    TRUE,
    'active',
    9900.99,
    3250.80,
    'super_hero',
    ARRAY['champion', 'legend'],
    '{"rank":"master","region":"ASIA"}'
  ),
  (
    'titan10',
    'titan10@mail.com',
    'Titan King',
    30,
    FALSE,
    'inactive',
    4200.00,
    1455.55,
    'warrior',
    ARRAY['elite'],
    '{"rank":"platinum","region":"NA"}'
  ),
  (
    'phoenix11',
    'phoenix11@mail.com',
    'Phoenix Rise',
    26,
    TRUE,
    'active',
    3400.80,
    980.25,
    'hero',
    ARRAY['fighter', 'leader'],
    '{"rank":"gold","region":"EU"}'
  ),
  (
    'dragon12',
    'dragon12@mail.com',
    'Dragon Lord',
    50,
    TRUE,
    'active',
    15000.00,
    5000.00,
    'super_hero',
    ARRAY['legend', 'champion'],
    '{"rank":"grandmaster","region":"ASIA"}'
  ),
  (
    'wolf13',
    'wolf13@mail.com',
    'White Wolf',
    17,
    TRUE,
    'active',
    1450.00,
    600.10,
    'warrior',
    ARRAY['starter'],
    '{"rank":"silver","region":"NA"}'
  ),
  (
    'eagle14',
    'eagle14@mail.com',
    'Golden Eagle',
    20,
    TRUE,
    'active',
    2300.00,
    850.45,
    'hero',
    ARRAY['fighter'],
    '{"rank":"silver","region":"EU"}'
  ),
  (
    'ghost15',
    'ghost15@mail.com',
    'Ghost Hunter',
    32,
    FALSE,
    'banned',
    100.00,
    1675.90,
    'super_hero',
    ARRAY['elite'],
    '{"rank":"platinum","region":"NA"}'
  ),
  (
    'lion16',
    'lion16@mail.com',
    'Lion Heart',
    24,
    TRUE,
    'active',
    2800.00,
    940.50,
    'warrior',
    ARRAY['veteran'],
    '{"rank":"gold","region":"ASIA"}'
  ),
  (
    'hawk17',
    'hawk17@mail.com',
    'Silver Hawk',
    14,
    TRUE,
    'active',
    1100.25,
    480.75,
    'hero',
    ARRAY['starter'],
    '{"rank":"bronze","region":"EU"}'
  ),
  (
    'viper18',
    'viper18@mail.com',
    'Viper Fang',
    38,
    TRUE,
    'active',
    7100.40,
    2400.60,
    'super_hero',
    ARRAY['champion'],
    '{"rank":"diamond","region":"NA"}'
  ),
  (
    'ranger19',
    'ranger19@mail.com',
    'Night Ranger',
    19,
    FALSE,
    'inactive',
    1800.90,
    710.30,
    'warrior',
    ARRAY['fighter'],
    '{"rank":"silver","region":"ASIA"}'
  ),
  (
    'zeus20',
    'zeus20@mail.com',
    'Zeus Prime',
    55,
    TRUE,
    'active',
    20000.00,
    6500.90,
    'super_hero',
    ARRAY['legend', 'immortal'],
    '{"rank":"supreme","region":"GLOBAL"}'
  );

--select All player
select * from players

--Using Column Alias
select char_name as "Charcter Name" from players

--Sort Player by Level
select * from players
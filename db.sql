create table users (
    id integer PRIMARY KEY AUTOINCREMENT, 
    name text not null, 
    email text  UNIQUE not null,
    password text not null,
    hsk_level integer DEFAULT 1,
    created_at TEXT DEFAULT CURRENT_TIMESTAMP,
    CHECK (hsk_level BETWEEN 1 AND 6)

)

create table texts (
    id integer PRIMARY KEY AUTOINCREMENT, 
    title text not null, 
    chinese_text text not null,
    pinyin text ,
    translation text,
    hsk_level integer not null,
    created_at TEXT DEFAULT CURRENT_TIMESTAMP,
    CHECK (hsk_level BETWEEN 1 AND 6)
    
)

create table vocabulary (
    id integer PRIMARY KEY AUTOINCREMENT, 
    user_id integer not null,

    
    word text not null, 
    pinyin text not null,
    translation text,

    example text,
    correct_tone integer,
    times_practiced INTEGER DEFAULT 0,

    created_at TEXT DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (user_id) REFERENCES users(id)
        ON DELETE CASCADE,
    CHECK (times_practiced >= 0)
    CHECK (correct_tone BETWEEN 1 AND 5)
    UNIQUE (user_id, word )

)
create table progress (
    id integer PRIMARY KEY AUTOINCREMENT, 
    user_id integer not null,


    total_attempts INTEGER DEFAULT 0,
    correct_tones INTEGER DEFAULT 0,
    incorrect_tones INTEGER DEFAULT 0,


    practice_date TEXT DEFAULT CURRENT_TIMESTAMP,

    FOREIGN KEY (user_id) REFERENCES users(id)
        ON DELETE CASCADE,
    CHECK (total_attempts >= 0)
)
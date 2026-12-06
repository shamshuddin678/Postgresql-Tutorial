--  on_delete cascade - if we delete the users then ralted to that posts,comments also deleted automatiaclly

-- Here the relation is users -> posts , posts -> comments

CREATE TABLE posts (
    id UUID PRIMARY KEY DEFAULT gen_random_uuid(),
    user_id UUID NOT NULL REFERENCES users(id) ON DELETE CASCADE, -- deleting a user deletes their posts and comments too.
    title TEXT NOT NULL,
    body TEXT,
    status TEXT NOT NULL DEFAULT 'draft'
        CHECK (status IN ('draft', 'published', 'archived')),
    published_at TIMESTAMPTZ,
    metadata JSONB NOT NULL DEFAULT '{}',
    created_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);

create table comments(
    id uuid primary key default gen_random_uuid(),
    post_id uuid not null references posts(id) on delete cascade, -- Here it will have foreign key .references id of posts table.
    user_id uuid not null references users(id) on delete cascade, -- Here it will have foreign key .references id of users table.
    body text not null,
    created_by timestamptz not null default now()
);

select column_name,data_type,is_nullable,column_default
from information_schema.columns where table_name = 'comments';


-- 1. Insert first published post for Raju

INSERT INTO posts (user_id, title, body, status, published_at, metadata)
SELECT id, 'My First Post', 'Hello world!', 'published', NOW(),
       '{"featured": true, "reading_time_minutes": 2, "tags": ["intro", "hello-world"]}'
FROM users
WHERE email = 'raju@gmail.com';


-- 2. Insert draft post for Raju

INSERT INTO posts (user_id, title, body, status, published_at, metadata)
SELECT id, 'Drafts Thoughts', 'Not ready yet', 'draft', NULL, '{}'
FROM users
WHERE email = 'raju@gmail.com';


-- 3. Insert published post for Harry

INSERT INTO posts (user_id, title, body, status, published_at, metadata)
SELECT id, 'Ronny''s Post', 'Some content', 'published', NOW(),
       '{"featured": false, "reading_time_minutes": 5, "tags": ["opinion"]}'
FROM users
WHERE email = 'harry98@gmail.com';

UPDATE posts
SET title = 'Harry''s Post'
WHERE title = 'Ronny''s Post';


-- 4. Harry comments on Raju's first post

INSERT INTO comments (post_id, user_id, body)
SELECT p.id, u.id, 'Great post!'
FROM posts p, users u
WHERE p.title = 'My First Post'
  AND u.email = 'harry98@gmail.com';


-- 5. Proxy comments on Raju's first post

INSERT INTO comments (post_id, user_id, body)
SELECT p.id, u.id, 'Thanks for sharing'
FROM posts p, users u
WHERE p.title = 'My First Post'
  AND u.email = 'proxy21@gmail.com';

select * from posts;
select * from comments;
CREATE SCHEMA pj1 AUTHORIZATION postgres;
-- pj1.region definition

-- Drop table

-- DROP TABLE region;

CREATE TABLE region (
id Serial4 NOT NULL,
region_name varchar(20) NOT NULL,
region_detail_name varchar(20) NULL,
created_at timestamptz default current_timestamp NOT NULL,
updated_at timestamptz NULL,
deleted_at timestamptz NULL,
CONSTRAINT region_pk PRIMARY KEY (id)
);

-- pj1."user" definition

-- Drop table

-- DROP TABLE "user";

CREATE TABLE "user" (
id Serial4 NOT NULL,
user_name text NOT NULL,
user_password text NOT NULL,
user_nickname text NOT NULL,
user_email text NULL,
user_permission text NOT NULL,
region varchar(20) NULL,
region_detail varchar(20) NULL,
created_at timestamptz default current_timestamp NOT NULL,
updated_at timestamptz NULL,
deleted_at timestamptz NULL,
CONSTRAINT user_pk PRIMARY KEY (id),
CONSTRAINT user_user_name_unique UNIQUE (user_name),
CONSTRAINT user_nickname_unique UNIQUE (user_nickname)
);

-- pj1.community definition

-- Drop table

-- DROP TABLE community;

CREATE TABLE community (
    id Serial4 NOT NULL,
    community_name text NOT NULL,
    community_region_id int4 NULL,
    simple_introduce varchar(50) NOT NULL,
    introduce text NOT NULL,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NULL,
    deleted_at timestamptz NULL,
    CONSTRAINT community_pk PRIMARY KEY (id),
    CONSTRAINT community_region_fk FOREIGN KEY (community_region_id) REFERENCES region(id)
);

-- pj1.community_has_user definition

-- Drop table

-- DROP TABLE community_has_user;

CREATE TABLE community_has_user (
    id Serial4 NOT NULL,
    community_id int4 NOT NULL,
    user_id int4 NOT NULL,    
    "rank" varchar(10) NOT NULL,
    CONSTRAINT community_has_user_pk PRIMARY KEY (id),
    CONSTRAINT community_has_user_community_fk FOREIGN KEY (community_id) REFERENCES community(id),
    CONSTRAINT community_has_user_user_fk FOREIGN KEY (user_id) REFERENCES "user"(id)
);

-- pj1.community_like definition

-- Drop table

-- DROP TABLE community_like;

-- 4. 커뮤니티 좋아요 (Community Like) 테이블
CREATE TABLE community_like (
    id Serial4 NOT NULL,
    community_id int4 NOT NULL,
    user_id int4 NOT NULL,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT community_like_pk PRIMARY KEY (id),
    CONSTRAINT community_like_community_fk FOREIGN KEY (community_id) REFERENCES community(id) ON DELETE CASCADE,
    CONSTRAINT community_like_user_fk FOREIGN KEY (user_id) REFERENCES "user"(id) ON DELETE CASCADE,
    CONSTRAINT community_like_unique UNIQUE (community_id, user_id)
);

-- pj1.user_pet definition

-- Drop table

-- DROP TABLE user_pet;

CREATE TABLE user_pet (
id Serial4 NOT NULL,
user_id int4 not null,
pet_name varchar(10) NOT NULL,
pet_birth timestamptz NULL,
pet_weight int4 NULL,
pet_image text NULL,
pet_allergy text NULL,
created_at timestamptz default current_timestamp NOT NULL,
updated_at timestamptz NULL,
deleted_at timestamptz NULL,
CONSTRAINT user_pet_pk PRIMARY KEY (id),
CONSTRAINT user_pet_user_fk FOREIGN KEY (user_id) REFERENCES "user"
);

-- pj1.user_pet_walk definition

-- Drop table

-- DROP TABLE user_pet_walk;

CREATE TABLE user_pet_walk (
id Serial4 NOT NULL,
pet_id int4 not null,
distance int4 NOT NULL,
average_speed int4 NOT NULL,
start_at timestamptz NOT NULL,
end_at timestamptz NOT NULL,
CONSTRAINT user_pet_walk_pk PRIMARY KEY (id),
CONSTRAINT user_pet_walk_pet_fk FOREIGN KEY (pet_id) REFERENCES user_pet(id)
);

-- pj1.category definition

-- Drop table

-- DROP TABLE category;

CREATE TABLE category (
id Serial4 NOT NULL,
"name" varchar(20) NOT NULL,
CONSTRAINT category_pk PRIMARY KEY (id),
CONSTRAINT category_community_fk FOREIGN KEY (id) REFERENCES community(id)
);

-- pj1.post definition

-- Drop table

-- DROP TABLE post;

CREATE TABLE post (
    id Serial4 NOT NULL,
    category_id int4 NOT NULL,   
    community_id int4 NOT NULL,  
    user_id int4 NOT NULL,      
    title text NOT NULL,
    "content" text NOT NULL,
    image text NULL,
    view_count int4 NOT NULL DEFAULT 0,
    created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at timestamptz NULL,
    deleted_at timestamptz NULL,
    CONSTRAINT post_pk PRIMARY KEY (id),
    CONSTRAINT post_category_fk FOREIGN KEY (category_id) REFERENCES category(id),
    CONSTRAINT post_community_fk FOREIGN KEY (community_id) REFERENCES community(id),
    CONSTRAINT post_user_fk FOREIGN KEY (user_id) REFERENCES "user"(id)
);

-- pj1.post_reaction definition

-- Drop table

-- DROP TABLE post_reaction;

CREATE TABLE post_reaction (
id Serial4 NOT NULL,
"type" text NOT NULL,
post_id int4 NOT NULL,
user_id int4 NOT NULL,
created_at timestamptz default current_timestamp NOT NULL,
CONSTRAINT post_reaction_pk PRIMARY KEY (id),
CONSTRAINT post_reaction_post_fk FOREIGN KEY (post_id) REFERENCES post(id),
CONSTRAINT post_reaction_user_fk FOREIGN KEY (user_id) REFERENCES "user"(id)
);

-- pj1."comment" definition

-- Drop table

-- DROP TABLE "comment";

CREATE TABLE "comment" (
id Serial4 NOT NULL,
post_id int4 not null,
user_id int4 not null,
parent_comment_id int4 NULL,
"comment" text NOT NULL,
created_at timestamptz NOT NULL DEFAULT CURRENT_TIMESTAMP,
updated_at timestamptz NULL,
deleted_at timestamptz NULL,
CONSTRAINT comment_pk PRIMARY KEY (id),
CONSTRAINT comment_post_fk FOREIGN KEY (post_id) REFERENCES post(id),
CONSTRAINT comment_user_fk FOREIGN KEY (user_id) REFERENCES "user"(id),
CONSTRAINT comment_parent_fk FOREIGN KEY (parent_comment_id) REFERENCES "comment"(id)

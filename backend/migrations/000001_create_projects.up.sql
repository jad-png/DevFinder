CREATE TABLE projects (
                          id BIGSERIAL PRIMARY KEY,

                          name TEXT NOT NULL,
                          repository_url TEXT NOT NULL,
                          branch TEXT NOT NULL DEFAULT 'main',

                          created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),
                          updated_at TIMESTAMPTZ NOT NULL DEFAULT NOW()
);
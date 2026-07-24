CREATE TABLE deployments (
                             id BIGSERIAL PRIMARY KEY,

                             project_id BIGINT NOT NULL,

                             commit_sha TEXT,
                             docker_image TEXT,
                             container_id TEXT,

                             status TEXT NOT NULL CHECK (
                                 status IN (
                                        'pending',
                                        'running',
                                        'success',
                                        'failed'
                                 )
                             ),

                             started_at TIMESTAMPTZ,
                             finished_at TIMESTAMPTZ,

                             created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

                             CONSTRAINT fk_deployments_project
                                 FOREIGN KEY (project_id)
                                     REFERENCES projects(id)
                                     ON DELETE CASCADE
);
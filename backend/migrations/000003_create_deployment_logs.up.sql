CREATE TABLE deployment_logs (
                                 id BIGSERIAL PRIMARY KEY,

                                 deployment_id BIGINT NOT NULL,

                                 level TEXT NOT NULL,
                                 message TEXT NOT NULL,

                                 created_at TIMESTAMPTZ NOT NULL DEFAULT NOW(),

                                 CONSTRAINT fk_logs_deployment
                                     FOREIGN KEY (deployment_id)
                                         REFERENCES deployments(id)
                                         ON DELETE CASCADE
);
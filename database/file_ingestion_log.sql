CREATE TABLE file_ingestion_log (
    log_id SERIAL PRIMARY KEY,
    file_name VARCHAR(255) NOT NULL,
    bucket_name VARCHAR(100) NOT NULL,
    object_key VARCHAR(500) NOT NULL,
    logical_path VARCHAR(255),
    source VARCHAR(255),
    status VARCHAR(50),
    processed_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    message TEXT
);

CREATE DATABASE dw_sistema_ventas;

\c dw_sistema_ventas;

CREATE SCHEMA IF NOT EXISTS primary_data;
CREATE SCHEMA IF NOT EXISTS current_data;
CREATE SCHEMA IF NOT EXISTS history_data;
CREATE SCHEMA IF NOT EXISTS index_data;

SET search_path TO primary_data, current_data, history_data, index_data, public;

CREATE TABLE primary_data.system_config (
    config_id SERIAL PRIMARY KEY,
    config_name VARCHAR(100) NOT NULL UNIQUE,
    config_value TEXT,
    description TEXT,
    last_updated TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE primary_data.audit_log (
    audit_id BIGSERIAL PRIMARY KEY,
    table_name VARCHAR(100) NOT NULL,
    operation VARCHAR(10) NOT NULL,
    record_id INTEGER,
    change_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    user_name VARCHAR(100)
);
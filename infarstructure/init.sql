-- PostgreSQL for the teaching demo.
CREATE SCHEMA IF NOT EXISTS raw;
CREATE SCHEMA IF NOT EXISTS serving;

CREATE TABLE IF NOT EXISTS raw.customers (
    customer_id INTEGER PRIMARY KEY,
    age INTEGER NOT NULL,
    region TEXT NOT NULL,
    plan_type TEXT NOT NULL,
    contract_type TEXT NOT NULL,
    tenure_months INTEGER NOT NULL,
    monthly_fee DOUBLE PRECISION NOT NULL,
    autopay INTEGER NOT NULL,
    churned INTEGER NOT NULL
);

CREATE TABLE IF NOT EXISTS raw.daily_activity (
    customer_id INTEGER NOT NULL,
    activity_date DATE NOT NULL,
    usage_minutes DOUBLE PRECISION NOT NULL,
    data_gb DOUBLE PRECISION NOT NULL,
    support_calls INTEGER NOT NULL,
    late_payments INTEGER NOT NULL,
    event_count BIGINT NOT NULL,
    PRIMARY KEY (customer_id, activity_date)
);
CREATE INDEX IF NOT EXISTS ix_daily_activity_date ON raw.daily_activity (activity_date);

CREATE TABLE IF NOT EXISTS raw.live_events (
    event_id TEXT PRIMARY KEY,
    customer_id INTEGER NOT NULL,
    created_at TIMESTAMPTZ NOT NULL,
    event_type TEXT NOT NULL,
    usage_minutes DOUBLE PRECISION NOT NULL DEFAULT 0,
    data_gb DOUBLE PRECISION NOT NULL DEFAULT 0,
    support_call INTEGER NOT NULL DEFAULT 0,
    late_payment INTEGER NOT NULL DEFAULT 0,
    scored BOOLEAN NOT NULL DEFAULT FALSE
);
CREATE INDEX IF NOT EXISTS ix_live_events_scored ON raw.live_events (scored, customer_id);

CREATE TABLE IF NOT EXISTS serving.predictions (
    customer_id INTEGER PRIMARY KEY,
    churn_probability DOUBLE PRECISION NOT NULL,
    risk_level TEXT NOT NULL,
    model_version TEXT NOT NULL,
    updated_at TIMESTAMPTZ NOT NULL DEFAULT now()
);
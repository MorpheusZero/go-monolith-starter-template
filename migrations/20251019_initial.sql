-- ############################
-- Official Schema
--
-- https://snowlynxsoftware.net 
--
-- Copyright 2025. Snow Lynx Software, LLC. All Rights Reserved.
-- ############################

-- AUTH

CREATE TABLE IF NOT EXISTS users (
    id INTEGER AUTO_INCREMENT PRIMARY KEY,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    modified_at TIMESTAMP,
    is_archived BOOLEAN DEFAULT false,
    email TEXT UNIQUE NOT NULL,
    display_name TEXT NOT NULL,
    avatar_url TEXT,
    profile_text TEXT,
    is_verified BOOLEAN DEFAULT false,
    password_hash TEXT,
    last_login TIMESTAMP
);

CREATE INDEX idx_users_email ON users (email);

CREATE TABLE IF NOT EXISTS user_login_history (
    id INTEGER AUTO_INCREMENT PRIMARY KEY,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    modified_at TIMESTAMP,
    is_archived BOOLEAN DEFAULT false,
    user_id INTEGER,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

-- // USERS
INSERT INTO users (email, display_name)
VALUES ('snowlynxsoftware@gmail.com', 'SNOW')
ON DUPLICATE KEY UPDATE id=id;

-- // SETTINGS

CREATE TABLE IF NOT EXISTS app_settings (
    id INTEGER AUTO_INCREMENT PRIMARY KEY,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    modified_at TIMESTAMP,
    is_archived BOOLEAN DEFAULT false,  
    allow_registrations BOOLEAN DEFAULT true,
    allow_send_emails BOOLEAN DEFAULT false,
    is_maintenance_mode BOOLEAN DEFAULT false,
    maintenance_mode_message TEXT DEFAULT 'The system is currently undergoing maintenance. Please check back later.'
);


-- Create feature_flags table
CREATE TABLE IF NOT EXISTS feature_flags (
    id INTEGER AUTO_INCREMENT PRIMARY KEY,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    modified_at TIMESTAMP,
    is_archived BOOLEAN DEFAULT false,
    key TEXT UNIQUE NOT NULL,
    enabled BOOLEAN DEFAULT false,
    description TEXT NOT NULL
);

CREATE INDEX idx_feature_flags_key ON feature_flags (key);
CREATE INDEX idx_feature_flags_enabled ON feature_flags (enabled);

-- Remove old feature_flags column from app_settings (cleanup)
ALTER TABLE app_settings DROP COLUMN IF EXISTS feature_flags;

-- Insert initial feature flags
INSERT INTO feature_flags (key, enabled, description)
VALUES
    ('prelaunch_mode', true, 'When enabled, prevents new user registrations while showing welcome/coming soon page')
ON DUPLICATE KEY UPDATE key=key;
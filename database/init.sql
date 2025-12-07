-- database/init.sql
CREATE TABLE IF NOT EXISTS items (
    id SERIAL PRIMARY KEY,
    content TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO items (content) VALUES ('Tâche 1: Configurer Docker'), ('Tâche 2: Créer l''API');
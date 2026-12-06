-- Criar a tabela antes de iniciar as réplicas e evitar a criação simultânea pelo Flask.
CREATE TABLE IF NOT EXISTS game (
    game_id TEXT PRIMARY KEY,
    password TEXT,
    attempts INTEGER
);

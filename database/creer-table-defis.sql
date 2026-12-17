-- Défis entre amis WorkShadow
CREATE TABLE IF NOT EXISTS challenges (
    id INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    challenger_id INT UNSIGNED NOT NULL,
    challenged_id INT UNSIGNED NOT NULL,
    scenario_id INT UNSIGNED NOT NULL,
    challenger_score INT NULL,
    challenged_score INT NULL,
    created_at DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_challenges_challenged (challenged_id),
    INDEX idx_challenges_challenger (challenger_id)
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

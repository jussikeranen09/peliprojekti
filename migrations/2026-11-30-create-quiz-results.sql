CREATE TABLE VisaTulokset (
    tulosID INT UNSIGNED AUTO_INCREMENT PRIMARY KEY,
    UserID INT NOT NULL,
    VisaTunniste CHAR(32) NOT NULL,
    Oikeita INT UNSIGNED NOT NULL,
    Kysymyksia INT UNSIGNED NOT NULL,
    Tehty TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_visatulokset_kayttaja_visa (UserID, VisaTunniste),
    CONSTRAINT fk_visatulokset_kayttaja
        FOREIGN KEY (UserID) REFERENCES kayttajat (UserID)
        ON DELETE CASCADE
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4;

GRANT SELECT, INSERT ON peliprojekti.VisaTulokset TO 'user'@'%';
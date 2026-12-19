CREATE TABLE jamo (

    -- Identity
    id                          BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name                        VARCHAR(20) NOT NULL,
    symbol                      VARCHAR(1) NOT NULL UNIQUE,
    romanisation                VARCHAR(20) NOT NULL,
    jamo_type                   VARCHAR(20) NOT NULL,

    -- Linguistic Properties
    manner              VARCHAR(20),
    can_be_choseong     BOOLEAN NOT NULL,
    can_be_jungseong    BOOLEAN NOT NULL,
    can_be_jongseong    BOOLEAN NOT NULL,
    complex             BOOLEAN NOT NULL,

    -- Constraints
    CONSTRAINT chk_jamo_type CHECK (jamo_type IN ('CONSONANT', 'VOWEL')),
    CONSTRAINT chk_manner CHECK (manner IN ('PLAIN', 'ASPIRATED', 'TENSE')),
    CONSTRAINT chk_manner_consonant_only CHECK ( (jamo_type = 'CONSONANT' AND manner IS NOT NULL)
                                                 OR (jamo_type = 'VOWEL' AND manner is NULL) )


);
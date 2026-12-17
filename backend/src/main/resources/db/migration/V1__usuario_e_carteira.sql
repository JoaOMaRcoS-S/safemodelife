CREATE TABLE usuario(
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nome VARCHAR(120) NOT NULL,
    email VARCHAR(160) NOT NULL,
    senha_hash VARCHAR(100) NOT NULL,
    status VARCHAR(10) NOT NULL DEFAULT 'ATIVO',
    criado_em timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT uk_usuario_email UNIQUE (email),
    CONSTRAINT ck_usuario_status CHECK ( status IN ('ATIVO', 'INATIVO'))
);

CREATE TABLE carteira (
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    nome VARCHAR(80) NOT NULL,
    tipo VARCHAR(15) NOT NULL,
    dono_id BIGINT NOT NULL,
    criado_em timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT fk_carteira_dono FOREIGN KEY (dono_id) REFERENCES usuario (id),
    CONSTRAINT ck_carteira_tipo CHECK (tipo IN ('PESSOAL', 'COMPARTILHADA'))
);

CREATE UNIQUE INDEX uk_carteira_pessoal_por_dono ON carteira (dono_id) WHERE tipo = 'PESSOAL';

CREATE TABLE membro_carteira(
    id BIGINT GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    carteira_id BIGINT NOT NULL,
    usuario_id BIGINT NOT NULL,
    papel VARCHAR(10) NOT NULL,
    desde timestamptz NOT NULL DEFAULT now(),
    CONSTRAINT fk_membro_carteira FOREIGN KEY (carteira_id) REFERENCES carteira (id) ON DELETE CASCADE,
    CONSTRAINT fk_membro_usuario FOREIGN KEY (usuario_id) REFERENCES usuario (id),
    CONSTRAINT uk_membro_carteira_usuario UNIQUE (carteira_id, usuario_id),
    CONSTRAINT ck_membro_papel CHECK ( papel IN ('DONO', 'MEMBRO'))
);

CREATE INDEX ix_membro_usuario ON membro_carteira (usuario_id);
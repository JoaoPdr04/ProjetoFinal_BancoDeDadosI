--Modelo de Dados (DDL)

\c postgres;
DROP DATABASE IF EXISTS gestao_revocast;
CREATE DATABASE gestao_revocast;
\c gestao_revocast;

CREATE TABLE episodio
(
    id_episodio INTEGER NOT NULL,
    numero_ep INTEGER NOT NULL,
    titulo VARCHAR(150) NOT NULL,
    formato VARCHAR(50) NOT NULL,
    data_gravacao DATE NOT NULL,
    status_ep VARCHAR(50) NOT NULL, 
    descricao VARCHAR(500) NOT NULL
);

ALTER TABLE episodio
ADD CONSTRAINT pk_episodio PRIMARY KEY (id_episodio),
ADD CONSTRAINT uq_episodio UNIQUE (numero_ep),
ADD CONSTRAINT ck_episodio_formato CHECK (formato IN ('In Loco', 'Online'));

CREATE TABLE etapa_producao
(
    id_etapa INTEGER NOT NULL,
    etapa VARCHAR(100) NOT NULL,
    ordem INTEGER NOT NULL
);

ALTER TABLE etapa_producao
ADD CONSTRAINT pk_etapa PRIMARY KEY (id_etapa),
ADD CONSTRAINT ck_etapa_ordem CHECK (ordem > 0);


CREATE TABLE membro
(
    id_membro INTEGER NOT NULL,
    nome VARCHAR(150) NOT NULL,
    curso VARCHAR(100) NOT NULL,
    prontuario VARCHAR(20) NOT NULL
);

ALTER TABLE membro
ADD CONSTRAINT pk_membro PRIMARY KEY (id_membro),
ADD CONSTRAINT uq_prontuario UNIQUE (prontuario);


CREATE TABLE convidado
(
    id_convidado INTEGER NOT NULL,
    nome VARCHAR(150) NOT NULL,
    email VARCHAR(100) NOT NULL,
    especialidade VARCHAR(50) NOT NULL,
    vinculo_institucional VARCHAR(100) NOT NULL
);

ALTER TABLE convidado
ADD CONSTRAINT pk_convidado PRIMARY KEY (id_convidado),
ADD CONSTRAINT uq_email UNIQUE (email);


CREATE TABLE equipamento
(
    id_equipamento INTEGER NOT NULL,
    nome VARCHAR(150) NOT NULL,
    categoria VARCHAR(100) NOT NULL,
    patrimonio VARCHAR(50) NOT NULL,
    local_armazenamento VARCHAR(100) NOT NULL,
    status_eq VARCHAR(100) NOT NULL
);

ALTER TABLE equipamento
ADD CONSTRAINT pk_equipamento PRIMARY KEY (id_equipamento);

CREATE TABLE tarefa
(
    id_tarefa INTEGER,
    descricao VARCHAR(100) NOT NULL,
    status_t VARCHAR(20) NOT NULL,
    prazo DATE NOT NULL,
    data_conclusao DATE,
    id_etapa INTEGER NOT NULL,
    id_episodio INTEGER NOT NULL,
    id_membro INTEGER NOT NULL
);

ALTER TABLE tarefa
ADD CONSTRAINT pk_tarefa PRIMARY KEY (id_tarefa), 
ADD CONSTRAINT fk_tarefa_etapa FOREIGN KEY (id_etapa) REFERENCES etapa_producao (id_etapa) ON DELETE RESTRICT,
-- impede excluir uma etapa de produção enquanto existirem tarefas classificadas nela
ADD CONSTRAINT fk_tarefa_episodio FOREIGN KEY (id_episodio) REFERENCES episodio (id_episodio) ON DELETE CASCADE,
-- se o episódio for excluído, todas as tarefas preparatórias vinculadas a ele são removidas automaticamente
ADD CONSTRAINT fk_tarefa_membro FOREIGN KEY (id_membro) REFERENCES membro (id_membro) ON DELETE RESTRICT;
-- não permite excluir um membro que possui tarefas sob sua responsabilidade

CREATE TABLE corte
(
    id_corte INTEGER,
    titulo VARCHAR(100) NOT NULL,
    status_c VARCHAR(20) NOT NULL,
    id_episodio INTEGER NOT NULL,
    id_membro INTEGER NOT NULL
);

ALTER TABLE corte
ADD CONSTRAINT pk_corte PRIMARY KEY (id_corte), 
ADD CONSTRAINT fk_corte_episodio FOREIGN KEY (id_episodio) REFERENCES episodio (id_episodio) ON DELETE CASCADE,
-- como o corte é derivado do episódio, a exclusão do episódio remove seus respectivos cortes
ADD CONSTRAINT fk_corte_membro FOREIGN KEY (id_membro) REFERENCES membro (id_membro) ON DELETE RESTRICT;
-- preserva o histórico de autoria, impedindo a exclusão de um membro que editou cortes cadastrados

CREATE TABLE equipe_episodio (
    id_episodio INT NOT NULL,
    id_membro INT NOT NULL,
    funcao VARCHAR(50) NOT NULL,
    
    CONSTRAINT pk_equipe_episodio PRIMARY KEY (id_episodio, id_membro, funcao),
    CONSTRAINT fk_equipe_ep_episodio FOREIGN KEY (id_episodio) REFERENCES episodio (id_episodio) ON DELETE CASCADE,
    --não é possível ter uma equipe para um episódio deletado
    CONSTRAINT fk_equipe_ep_membro FOREIGN KEY (id_membro) REFERENCES membro (id_membro) ON DELETE RESTRICT
    --não é possível deletar um membro que esta compondo uma equipe
);

CREATE TABLE participacao_convidado (
    id_episodio INT NOT NULL,
    id_convidado INT NOT NULL,
    tema_abordado VARCHAR(150) NOT NULL,
    confirmado BOOLEAN NOT NULL DEFAULT FALSE,
    status VARCHAR(30) NOT NULL,
    
    CONSTRAINT pk_participacao_convidado PRIMARY KEY (id_episodio, id_convidado),
    CONSTRAINT fk_part_conv_episodio FOREIGN KEY (id_episodio) REFERENCES episodio (id_episodio) ON DELETE CASCADE,
    --não é possível participar deb um episódio que foi deletado 
    CONSTRAINT fk_part_conv_convidado FOREIGN KEY (id_convidado) REFERENCES convidado (id_convidado) ON DELETE RESTRICT
    --não é possivel deletar um convidado que esta como participante
);

CREATE TABLE uso_equipamento (
    id_episodio INT NOT NULL,
    id_equipamento INT NOT NULL,
    estado_devolucao VARCHAR(30) NOT NULL,
    
    CONSTRAINT pk_uso_equipamento PRIMARY KEY (id_episodio, id_equipamento),
    CONSTRAINT fk_uso_equip_episodio FOREIGN KEY (id_episodio) REFERENCES episodio (id_episodio) ON DELETE CASCADE,
    --porque se o episódio for deletado não foi possível ter o uso do equipamento
    CONSTRAINT fk_uso_equip_equipamento FOREIGN KEY (id_equipamento) REFERENCES equipamento (id_equipamento) ON DELETE RESTRICT
    --não deixa excluir um equipamento se ele estiver em uso
);


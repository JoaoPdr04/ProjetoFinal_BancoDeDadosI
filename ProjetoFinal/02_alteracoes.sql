ALTER TABLE membro
ADD COLUMN telefone INTEGER NOT NULL;

ALTER TABLE tarefa
ADD CONSTRAINT ck_tarefa_status CHECK (status_t IN ('Pendente', 'Em Andamento', 'Concluída'));
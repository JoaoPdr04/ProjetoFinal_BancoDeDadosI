-- alterações do membro e remoção do 'not null' da data_conclusao

ALTER TABLE membro
ADD COLUMN telefone VARCHAR(20) NOT NULL;

ALTER TABLE tarefa
ALTER COLUMN data_conclusao DROP NOT NULL,
ADD CONSTRAINT ck_tarefa_conclusao 
CHECK ((status_t = 'concluida') = (data_conclusao IS NOT NULL));


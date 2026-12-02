-- teste de integridade

-- Regra testada: pk_membro (id_membro) e uq_prontuario (prontuario)
-- Resultado esperado: Rejeição por violação de unicidade (duplicate key value)
-- ----------------------------------------------------------------------------
INSERT INTO membro (id_membro, nome, curso, prontuario, telefone)
VALUES (1, 'Aluno Duplicado Teste', 'Engenharia de Computação', 'BI300101X', '(18) 99999-0000');

-- Regra testada: fk_corte_episodio (id_episodio precisa existir em episodio)
-- Resultado esperado: Rejeição por violação de chave estrangeira
-- ----------------------------------------------------------------------------
INSERT INTO corte (id_corte, titulo, status_c, id_episodio, id_membro)
VALUES (99, 'Corte de Episódio Fantasma', 'pendente', 999, 1);

-- Regra testada: Coluna titulo definida como NOT NULL na tabela episodio
-- Resultado esperado: Rejeição por tentativa de inserir NULL em campo obrigatório
-- ----------------------------------------------------------------------------
INSERT INTO episodio (id_episodio, numero_ep, titulo, formato, data_gravacao, status_ep, descricao)
VALUES (99, 99, NULL, 'Online', '2026-11-20', 'planejamento', 'Teste sem título.');

-- Regra testada: ck_tarefa_conclusao ((status_t = 'concluida') = (data_conclusao IS NOT NULL))
-- Resultado esperado: Rejeição ao tentar cadastrar tarefa 'concluida' sem data_conclusao
-- ----------------------------------------------------------------------------
INSERT INTO tarefa (id_tarefa, descricao, status_t, prazo, data_conclusao, id_etapa, id_episodio, id_membro)
VALUES (99, 'Tarefa concluída sem data', 'concluida', '2026-11-25', NULL, 1, 1, 1);

-- Regra testada: fk_tarefa_membro e fk_corte_membro (ON DELETE RESTRICT)
-- Resultado esperado: Rejeição ao tentar excluir um membro que possui tarefas/cortes vinculados
-- ----------------------------------------------------------------------------
DELETE FROM membro
WHERE id_membro = 1;
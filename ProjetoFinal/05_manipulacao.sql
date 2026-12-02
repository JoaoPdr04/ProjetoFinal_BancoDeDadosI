-- atualizações e deletes

-- Objetivo: Concluir a tarefa 7 (cortes do Episódio 5), preenchendo status_t e
-- data_conclusao simultaneamente para respeitar a constraint ck_tarefa_conclusao.

-- Conferência ANTES:
SELECT id_tarefa, descricao, status_t, data_conclusao
FROM tarefa
WHERE id_tarefa = 7;

UPDATE tarefa
SET status_t = 'concluida',
    data_conclusao = '2026-08-27'
WHERE id_tarefa = 7;

-- Conferência DEPOIS:
SELECT id_tarefa, descricao, status_t, data_conclusao
FROM tarefa
WHERE id_tarefa = 7;


-- Objetivo: Atualizar para 'gravado' o status de participação de todos os 
-- convidados vinculados ao Episódio 4, que já teve sua gravação concluída.

-- Conferência ANTES:
SELECT id_episodio, id_convidado, tema_abordado, status
FROM participacao_convidado
WHERE id_episodio = 4;

UPDATE participacao_convidado
SET status = 'gravado'
WHERE id_episodio = 4
  AND status = 'confirmado';

-- Conferência DEPOIS:
SELECT id_episodio, id_convidado, tema_abordado, status
FROM participacao_convidado
WHERE id_episodio = 4;


-- Objetivo: Adiar em 7 dias (+ INTERVAL '7 days') o prazo de todas as tarefas
-- que ainda estão pendentes ('pendente'), dando mais folga à equipe.

-- Conferência ANTES:
SELECT id_tarefa, descricao, status_t, prazo
FROM tarefa
WHERE status_t = 'pendente';

UPDATE tarefa
SET prazo = prazo + INTERVAL '7 days'
WHERE status_t = 'pendente';

-- Conferência DEPOIS:
SELECT id_tarefa, descricao, status_t, prazo
FROM tarefa
WHERE status_t = 'pendente';


-- Objetivo: Remover o corte 6 ('Liderança feminina nos projetos'), que estava
-- em edição e foi descartado do cronograma de postagens.

-- Conferência ANTES:
SELECT id_corte, titulo, status_c, id_episodio
FROM corte
WHERE id_corte = 6;

DELETE FROM corte
WHERE id_corte = 6;

-- Conferência DEPOIS:
SELECT id_corte, titulo, status_c, id_episodio
FROM corte
WHERE id_corte = 6;


-- Objetivo: Remover da equipe do Episódio 2 os membros que atuaram como 
-- 'Apresentadora' (ajuste de registro de escala).

-- Conferência ANTES:
SELECT id_episodio, id_membro, funcao
FROM equipe_episodio
WHERE id_episodio = 2;

DELETE FROM equipe_episodio
WHERE id_episodio = 2
  AND funcao = 'Apresentadora';

-- Conferência DEPOIS:
SELECT id_episodio, id_membro, funcao
FROM equipe_episodio
WHERE id_episodio = 2;


-- Objetivo: Excluir o Episódio 6 (planejamento cancelado). Como as tabelas
-- 'tarefa' e 'participacao_convidado' possuem ON DELETE CASCADE apontando para
-- 'episodio', seus registros filhos serão removidos automaticamente.

-- Conferência ANTES (verificando o episódio pai e seus registros filhos):
SELECT id_episodio, numero_ep, titulo FROM episodio WHERE id_episodio = 6;
SELECT id_tarefa, descricao, id_episodio FROM tarefa WHERE id_episodio = 6;
SELECT id_convidado, tema_abordado, id_episodio FROM participacao_convidado WHERE id_episodio = 6;

DELETE FROM episodio
WHERE id_episodio = 6;

-- Conferência DEPOIS (todos devem retornar 0 linhas):
SELECT id_episodio, numero_ep, titulo FROM episodio WHERE id_episodio = 6;
SELECT id_tarefa, descricao, id_episodio FROM tarefa WHERE id_episodio = 6;
SELECT id_convidado, tema_abordado, id_episodio FROM participacao_convidado WHERE id_episodio = 6;
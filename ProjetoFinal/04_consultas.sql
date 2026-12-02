-- consultas

-- consultas com filtros variados
-- Q01: Quais episódios foram gravados no formato 'In Loco' e já estão publicados?
SELECT numero_ep, titulo, data_gravacao, status_ep
FROM episodio
WHERE formato = 'In Loco'
  AND status_ep = 'publicado';

-- Q02: Quais tarefas ainda não foram concluídas (estão sem data de conclusão)?
SELECT id_tarefa, descricao, status_t, prazo
FROM tarefa
WHERE data_conclusao IS NULL;

-- Q03: Quais convidados possuem vínculo institucional como 'Docente IFSP' ou 'Egresso'?
SELECT nome, email, especialidade, vinculo_institucional
FROM convidado
WHERE vinculo_institucional IN ('Docente IFSP', 'Egresso');

-- Q04: Quais episódios gravados no ano de 2026 abordam temas ligados à 
--      engenharia, tecnologia ou programação?
SELECT numero_ep, titulo, data_gravacao, status_ep
FROM episodio
WHERE data_gravacao BETWEEN '2026-01-01' AND '2026-12-31'
  AND (titulo ILIKE '%engenharia%' OR titulo ILIKE '%tech%' OR titulo ILIKE '%programação%');

-- consulta de order by
-- Q05: Quais são as 3 tarefas não concluídas com o prazo mais urgente?
SELECT id_tarefa, descricao, status_t, prazo
FROM tarefa
WHERE status_t <> 'concluida'
ORDER BY prazo ASC;

-- consulta de inner join
-- Q06: Quais cortes já foram publicados, a qual episódio pertencem e quem os editou?
SELECT 
    e.numero_ep,
    e.titulo AS titulo_episodio,
    c.titulo AS titulo_corte,
    m.nome AS editor_responsavel
FROM corte c
INNER JOIN episodio e ON c.id_episodio = e.id_episodio
INNER JOIN membro m ON c.id_membro = m.id_membro
WHERE c.status_c = 'publicado'
ORDER BY e.numero_ep ASC;

-- Q07: Qual é o cronograma completo de tarefas, mostrando o episódio, a etapa 
--      de produção (ordenada pelo fluxo) e o membro responsável?
SELECT 
    e.numero_ep,
    et.ordem,
    et.etapa,
    t.descricao AS tarefa,
    t.status_t,
    m.nome AS responsavel
FROM tarefa t
INNER JOIN episodio e ON t.id_episodio = e.id_episodio
INNER JOIN etapa_producao et ON t.id_etapa = et.id_etapa
INNER JOIN membro m ON t.id_membro = m.id_membro
ORDER BY e.numero_ep ASC, et.ordem ASC;

-- consulta de left join
-- Q08: Listar todos os episódios cadastrados e seus respectivos cortes 
--      (incluindo episódios que ainda não possuem nenhum corte produzido).
SELECT 
    e.numero_ep,
    e.titulo AS episodio,
    e.status_ep,
    c.id_corte,
    c.titulo AS corte,
    c.status_c
FROM episodio e
LEFT JOIN corte c ON e.id_episodio = c.id_episodio
ORDER BY e.numero_ep ASC;

-- consultas com funções de agregação
-- Q09: Quantas tarefas cada membro possui sob sua responsabilidade, e qual é a 
--      data do prazo mais próximo e mais distante de cada um?
SELECT 
    m.nome AS membro,
    COUNT(t.id_tarefa) AS total_tarefas,
    MIN(t.prazo) AS primeiro_prazo,
    MAX(t.prazo) AS ultimo_prazo
FROM membro m
INNER JOIN tarefa t ON m.id_membro = t.id_membro
GROUP BY m.id_membro, m.nome
ORDER BY total_tarefas DESC;

-- Q10: Quantos episódios existem em cada status de produção?
SELECT 
    status_ep,
    COUNT(id_episodio) AS quantidade_episodios
FROM episodio
GROUP BY status_ep
ORDER BY quantidade_episodios DESC;

-- uma consulta com agrupamento e filtro de grupos por HAVING
-- Q11: Quais membros participaram da equipe técnica/apresentação de 2 ou mais 
--      episódios distintos?
SELECT 
    m.nome AS membro,
    m.curso,
    COUNT(ee.id_episodio) AS total_participacoes
FROM membro m
INNER JOIN equipe_episodio ee ON m.id_membro = ee.id_membro
GROUP BY m.id_membro, m.nome, m.curso
HAVING COUNT(ee.id_episodio) >= 2
ORDER BY total_participacoes DESC;

-- Q12: Quais membros ainda não editaram nenhum corte de episódio?
SELECT id_membro, nome, curso, prontuario
FROM membro
WHERE id_membro NOT IN (
    SELECT DISTINCT id_membro
    FROM corte
);
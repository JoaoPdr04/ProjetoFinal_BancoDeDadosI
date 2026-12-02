-- Carga inicial de dados fictícios (DML)

INSERT INTO episodio (id_episodio, numero_ep, titulo, formato, data_gravacao, status_ep, descricao) VALUES
(1, 1, 'Estreia: Bastidores da Atlética', 'In Loco', '2025-09-22', 'publicado', 'Estreia do podcast apresentando os projetos universitários.'),
(2, 2, 'Engenheiro do Futuro e IA', 'In Loco', '2025-11-11', 'publicado', 'Como a inteligência artificial transforma o mercado de engenharia.'),
(3, 3, 'Carreira Tech e Primeiro Estágio', 'Online', '2026-03-15', 'publicado', 'Dicas práticas para conquistar vagas de estágio em tecnologia.'),
(4, 4, 'Iniciação Científica na Graduação', 'In Loco', '2026-05-10', 'gravado', 'A importância da pesquisa acadêmica desde os primeiros semestres.'),
(5, 5, 'Mulheres na Engenharia e Liderança', 'In Loco', '2026-08-20', 'em edicao', 'Bate-papo sobre representatividade e gestão de equipes.'),
(6, 6, 'Maratona de Programação e Algoritmos', 'Online', '2026-10-05', 'planejamento', 'Preparação para competições de programação universitária.');

INSERT INTO etapa_producao (id_etapa, etapa, ordem) VALUES
(1, 'Planejamento e Pauta', 1),
(2, 'Artes e Identidade Visual', 2),
(3, 'Marketing e Divulgação', 3),
(4, 'Gravação no Estúdio', 4),
(5, 'Pós-Produção e Cortes', 5);

INSERT INTO membro (id_membro, nome, curso, prontuario, telefone) VALUES
(1, 'Lucas Henrique Almeida', 'Engenharia de Computação', 'BI300101X', '(18) 99101-1001'),
(2, 'Mariana Silva Costa', 'Engenharia de Computação', 'BI300102X', '(18) 99102-1002'),
(3, 'Gabriel Santos Oliveira', 'Engenharia de Computação', 'BI300103X', '(18) 99103-1003'),
(4, 'Beatriz Rocha Fernandes', 'Administração', 'BI300104X', '(18) 99104-1004'),
(5, 'Thiago Mendes Pereira', 'Engenharia de Computação', 'BI300105X', '(18) 99105-1005');

INSERT INTO convidado (id_convidado, nome, email, especialidade, vinculo_institucional) VALUES
(1, 'Prof. Dr. Carlos Eduardo Nogueira', 'carlos.nogueira@exemplo.edu.br', 'Sistemas Inteligentes', 'Docente IFSP'),
(2, 'Camila Martins Azevedo', 'camila.azevedo@exemplo.com', 'Engenharia de Software', 'Egressa'),
(3, 'Rafael Tavares Lima', 'rafael.lima@exemplo.com', 'Arquitetura em Nuvem', 'Profissional Externo'),
(4, 'Profa. Dra. Helena Souza Prado', 'helena.prado@exemplo.edu.br', 'Pesquisa e Extensão', 'Docente IFSP'),
(5, 'Eduardo Vasconcelos Pinto', 'eduardo.pinto@exemplo.com', 'Programação Competitiva', 'Egresso');

INSERT INTO tarefa (id_tarefa, descricao, status_t, prazo, data_conclusao, id_etapa, id_episodio, id_membro) VALUES
(1, 'Definir pauta e perguntas do Episódio 1', 'concluida', '2025-09-15', '2025-09-14', 1, 1, 1),
(2, 'Criar arte de divulgação feed Ep 1', 'concluida', '2025-09-18', '2025-09-18', 2, 1, 2),
(3, 'Roteiro técnico sobre IA para Ep 2', 'concluida', '2025-11-05', '2025-11-04', 1, 2, 1),
(4, 'Postar teaser nas redes sociais Ep 2', 'concluida', '2025-11-09', '2025-11-09', 3, 2, 4),
(5, 'Configurar OBS para gravação online Ep 3', 'concluida', '2026-03-14', '2026-03-14', 4, 3, 3),
(6, 'Editar vídeo completo do Ep 4', 'concluida', '2026-05-18', '2026-05-17', 5, 4, 5),
(7, 'Finalizar cortes verticais do Ep 5', 'em andamento', '2026-08-28', NULL, 5, 5, 5),
(8, 'Criar capa de thumbnail do Ep 5', 'pendente', '2026-08-29', NULL, 2, 5, 2),
(9, 'Alinhar pauta com convidado do Ep 6', 'em andamento', '2026-09-28', NULL, 1, 6, 1),
(10, 'Preparar artes de divulgação do Ep 6', 'pendente', '2026-10-01', NULL, 2, 6, 4);

INSERT INTO corte (id_corte, titulo, status_c, id_episodio, id_membro) VALUES
(1, 'Como nasceu a ideia do podcast', 'publicado', 1, 5),
(2, 'O maior desafio da graduação', 'publicado', 1, 5),
(3, 'A IA vai substituir engenheiros?', 'publicado', 2, 3),
(4, 'Dicas para o primeiro estágio em TI', 'publicado', 3, 5),
(5, 'Como conseguir bolsa de iniciação científica', 'publicado', 4, 3),
(6, 'Liderança feminina nos projetos', 'em edicao', 5, 5);

INSERT INTO equipe_episodio (id_episodio, id_membro, funcao) VALUES
(1, 1, 'Direção Geral'),
(1, 2, 'Apresentadora'),
(1, 3, 'Direção Técnica'),
(2, 1, 'Direção Geral'),
(2, 2, 'Apresentadora'),
(2, 4, 'Apresentadora'),
(3, 3, 'Direção Técnica'),
(4, 1, 'Roteirista');

INSERT INTO participacao_convidado (id_episodio, id_convidado, tema_abordado, status) VALUES
(1, 1, 'História e impacto da extensão universitária', 'gravado'),
(2, 2, 'Inteligência Artificial aplicada à indústria', 'gravado'),
(3, 3, 'Processos seletivos e carreira em Cloud', 'gravado'),
(4, 4, 'Metodologia científica na engenharia', 'confirmado'),
(4, 5, 'Maratonas de programação e pesquisa', 'confirmado'),
(6, 5, 'Estratégias para maratonas de programação', 'convidado');
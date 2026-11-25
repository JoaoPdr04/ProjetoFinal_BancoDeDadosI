--inserção de dados no banco
/*
INSERT INTO episodio VALUES ('1', '01', 'Estreia', 'In Loco', '2025-09-22', 'Completo', 
'Estreia do RevoCast com os fundadores da Atlética.');
INSERT INTO episodio VALUES ('2', '02', 'Engenheiro do Futuro', 'In Loco', '2025-11-11', 'Completo', 
'Como as IAs tem tranformado o mundo.');

INSERT INTO etapa_producao VALUES ('1', 'definir tema', '1');
INSERT INTO etapa_producao VALUES ('2', 'alinhamento com convidado', '2');

INSERT INTO membro VALUES ('1', 'João Pedro Ferreira de Oliveira', 'Eng. da Computação', 'BI3033XXX');
INSERT INTO membro VALUES ('2', 'Laura Riitano do Patrocinio', 'Eng. da Computação', 'BI3033YYY');

INSERT INTO convidado VALUES ('1', 'José Augusto', 'joseaugusto@gmail.com', 'eng. da computação', 'Fundador da Atlética');
INSERT INTO convidado VALUES ('2', 'Reanto Barros', 'renatobarros@gmail.com', 'cientista da computação', 'Professor do IFSP');

INSERT INTO equipamento VALUES ('1', 'Câmera Canon', 'Fotografia', 'IFSP', 'LabStudio', 'Em ordem');
INSERT INTO equipamento VALUES ('2', 'Placa de Captura', 'Fotografia', 'IFSP', 'LabStudio', 'Em ordem');

INSERT INTO tarefa VALUES ('1', 'Tema definido para o episódio 2', 'Incompleto', '2025-11-09', NULL, '1', '2', '1');
INSERT INTO tarefa VALUES ('2', 'Arte para o Instagram', 'Completo', '2025-11-04', '2025-11-03', '2', '2', '2');

INSERT INTO corte VALUES ('1', 'Corte 1', 'Completo', '1', '1');
INSERT INTO corte VALUES ('2', 'Corte 2', 'Completo', '1', '1');

INSERT INTO equipe_episodio VALUES ('1', '1', 'Diretor');
INSERT INTO equipe_episodio VALUES ('1', '2', 'Apresentadora');

INSERT INTO participacao_convidado VALUES ('1', '1', 'Criação da Atlética', TRUE);
INSERT INTO participacao_convidado VALUES ('2', '2', 'Inteligência Artificial', FALSE);

INSERT INTO uso_equipamento VALUES ('1', '1', 'Em ordem');
INSERT INTO uso_equipamento VALUES ('1', '2', 'Em ordem');
*/

INSERT INTO episodio (id_episodio, numero_ep, titulo, formato, data_gravacao, status_ep, descricao) VALUES
(1, 1, 'Estreia: Bastidores da Atlética', 'In Loco', '2025-09-22', 'Publicado', 'Estreia do podcast apresentando os projetos universitários.'),
(2, 2, 'Engenheiro do Futuro e IA', 'In Loco', '2025-11-11', 'Publicado', 'Como a inteligência artificial transforma o mercado de engenharia.'),
(3, 3, 'Carreira Tech e Primeiro Estágio', 'Online', '2026-03-15', 'Publicado', 'Dicas práticas para conquistar vagas de estágio em tecnologia.'),
(4, 4, 'Iniciação Científica na Graduação', 'In Loco', '2026-05-10', 'Publicado', 'A importância da pesquisa acadêmica desde os primeiros semestres.'),
(5, 5, 'Mulheres na Engenharia e Liderança', 'In Loco', '2026-08-20', 'Em Edição', 'Bate-papo sobre representatividade e gestão de equipes.'),
(6, 6, 'Maratona de Programação e Algoritmos', 'Online', '2026-10-05', 'Planejamento', 'Preparação para competições de programação universitária.');

INSERT INTO etapa_producao (id_etapa, etapa, ordem) VALUES
(1, 'Planejamento e Pauta', 1),
(2, 'Artes e Identidade Visual', 2),
(3, 'Marketing e Divulgação', 3),
(4, 'Gravação no Estúdio', 4),
(5, 'Pós-Produção e Cortes', 5);

--pensar porque não tinha dado certo o telefone
INSERT INTO membro (id_membro, nome, curso, prontuario) VALUES
(1, 'Lucas Henrique Almeida', 'Engenharia de Computação', 'BI300101X'),
(2, 'Mariana Silva Costa', 'Engenharia de Computação', 'BI300102X'),
(3, 'Gabriel Santos Oliveira', 'Engenharia de Computação', 'BI300103X'),
(4, 'Beatriz Rocha Fernandes', 'Administração', 'BI300104X'),
(5, 'Thiago Mendes Pereira', 'Engenharia de Computação', 'BI300105X');

INSERT INTO convidado (id_convidado, nome, email, especialidade, vinculo_institucional) VALUES
(1, 'Prof. Dr. Carlos Eduardo Nogueira', 'carlos.nogueira@exemplo.edu.br', 'Sistemas Inteligentes', 'Docente IFSP'),
(2, 'Camila Martins Azevedo', 'camila.azevedo@exemplo.com', 'Engenharia de Software', 'Egressa'),
(3, 'Rafael Tavares Lima', 'rafael.lima@exemplo.com', 'Arquitetura em Nuvem', 'Profissional Externo'),
(4, 'Profa. Dra. Helena Souza Prado', 'helena.prado@exemplo.edu.br', 'Pesquisa e Extensão', 'Docente IFSP'),
(5, 'Eduardo Vasconcelos Pinto', 'eduardo.pinto@exemplo.com', 'Programação Competitiva', 'Egresso');

INSERT INTO equipamento (id_equipamento, nome, categoria, patrimonio, local_armazenamento, status_eq) VALUES
(1, 'Câmera DSLR Canon EOS', 'Vídeo', 'PAT-202501', 'Armário Estúdio A', 'Disponível'),
(2, 'Placa de Captura HDMI 4K', 'Vídeo', 'PAT-202502', 'Armário Estúdio A', 'Disponível'),
(3, 'Microfone Direcional RODE', 'Áudio', 'PAT-202503', 'Armário Estúdio A', 'Disponível'),
(4, 'Kit Iluminação LED Estúdio', 'Iluminação', 'PAT-202504', 'Sala Técnica', 'Disponível'),
(5, 'Tripé Profissional Hidráulico', 'Vídeo', 'PAT-202505', 'Sala Técnica', 'Manutenção'),
(6, 'Gravador Portátil Reserva', 'Áudio', 'PAT-202506', 'Armário Estúdio B', 'Disponível');

INSERT INTO tarefa (id_tarefa, descricao, status_t, prazo, data_conclusao, id_etapa, id_episodio, id_membro) VALUES
(1, 'Definir pauta e perguntas do Episódio 1', 'Concluída', '2025-09-15', '2025-09-14', 1, 1, 1),
(2, 'Criar arte de divulgação feed Ep 1', 'Concluída', '2025-09-18', '2025-09-18', 2, 1, 2),
(3, 'Roteiro técnico sobre IA para Ep 2', 'Concluída', '2025-11-05', '2025-11-04', 1, 2, 1),
(4, 'Postar teaser nas redes sociais Ep 2', 'Concluída', '2025-11-09', '2025-11-09', 3, 2, 4),
(5, 'Configurar OBS para gravação online Ep 3', 'Concluída', '2026-03-14', '2026-03-14', 4, 3, 3),
(6, 'Editar vídeo completo do Ep 4', 'Concluída', '2026-05-18', '2026-05-17', 5, 4, 5),
(7, 'Finalizar cortes verticais do Ep 5', 'Em Andamento', '2026-08-28', NULL, 5, 5, 5),
(8, 'Criar capa de thumbnail do Ep 5', 'Pendente', '2026-08-29', NULL, 2, 5, 2),
(9, 'Alinhar pauta com convidado do Ep 6', 'Em Andamento', '2026-09-28', NULL, 1, 6, 1),
(10, 'Preparar artes de divulgação do Ep 6', 'Pendente', '2026-10-01', NULL, 2, 6, 4);

INSERT INTO corte (id_corte, titulo, status_c, id_episodio, id_membro) VALUES
(1, 'Como nasceu a ideia do podcast', 'Publicado', 1, 5, 'Instagram', 1450),
(2, 'O maior desafio da graduação', 'Publicado', 1, 5, 'TikTok', 2300),
(3, 'A IA vai substituir engenheiros?', 'Publicado', 2, 3, 'YouTube', 3100),
(4, 'Dicas para o primeiro estágio em TI', 'Publicado', 3, 5, 'Instagram', 1890),
(5, 'Como conseguir bolsa de iniciação científica', 'Publicado', 4, 3, 'YouTube', 980),
(6, 'Liderança feminina nos projetos', 'Em Edição', 5, 5, 'TikTok', 0);

INSERT INTO equipe_episodio (id_episodio, id_membro, funcao) VALUES
(1, 1, 'Direção Geral'),
(1, 2, 'Apresentadora'),
(1, 3, 'Direção Técnica'),
(2, 1, 'Direção Geral'),
(2, 2, 'Apresentadora'),
(2, 4, 'Apresentadora'),
(3, 3, 'Direção Técnica'),
(4, 1, 'Roteirista');

INSERT INTO participacao_convidado (id_episodio, id_convidado, tema_abordado, confirmado, status) VALUES
(1, 1, 'História e impacto da extensão universitária', TRUE, 'Participou'),
(2, 2, 'Inteligência Artificial aplicada à indústria', TRUE, 'Participou'),
(3, 3, 'Processos seletivos e carreira em Cloud', TRUE, 'Participou'),
(4, 4, 'Metodologia científica na engenharia', TRUE, 'Participou'),
(6, 5, 'Estratégias para maratonas de programação', FALSE, 'Convidado');

INSERT INTO uso_equipamento (id_episodio, id_equipamento, estado_devolucao) VALUES
(1, 1, 'Excelente'),
(1, 3, 'Excelente'),
(2, 1, 'Excelente'),
(2, 2, 'Excelente'),
(2, 4, 'Excelente'),
(4, 3, 'Atenção');
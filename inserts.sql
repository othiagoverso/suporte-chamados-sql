USE suporte_chamados;

-- Clientes
INSERT INTO cliente (id_cliente, nome, telefone, email, empresa) VALUES
(1, 'João Silva',      '(11) 99999-0001', 'joao.silva@lojacentral.com', 'Loja Central'),
(2, 'Maria Souza',     '(11) 99999-0002', 'maria.souza@maxiinfo.com',   'Maxi Info'),
(3, 'Carlos Pereira',  '(11) 99999-0003', 'carlos.pereira@supershop.com', 'Super Shop'),
(4, 'Ana Lima',        '(11) 99999-0004', 'ana.lima@mercadotop.com',    'Mercado Top'),
(5, 'Thiago Costa',    '(11) 99999-0005', 'thiago.costa@varejomais.com','Varejo Mais');

-- Tecnicos
INSERT INTO tecnico (id_tecnico, nome, especialidade) VALUES
(1, 'Thiago Lima',  'Fiscal e NFe'),
(2, 'Bruna Alves',  'Instalação e Banco de Dados'),
(3, 'Rafael Souza', 'Rede e Desempenho');

-- Categorias de problema
INSERT INTO categoria_problema (id_categoria, nome_categoria, descricao) VALUES
(1, 'Erro Fiscal',            'Problemas na emissão de NFe, SAT ou CF-e'),
(2, 'Instalação',             'Instalação inicial ou reinstalação do sistema'),
(3, 'Desempenho',             'Sistema lento ou travando'),
(4, 'Treinamento Usuário',    'Dúvidas de uso e operação do sistema');

-- Chamados
INSERT INTO chamado (id_chamado, id_cliente, id_tecnico, id_categoria, data_abertura, data_fechamento, status) VALUES
(1001, 1, 1, 1, '2025-11-20 09:30:00', '2025-11-20 10:10:00', 'Finalizado'),
(1002, 2, 2, 2, '2025-11-21 14:15:00', NULL,                  'Em andamento'),
(1003, 3, 3, 3, '2025-11-21 15:00:00', NULL,                  'Aberto'),
(1004, 4, 1, 4, '2025-11-22 08:45:00', '2025-11-22 09:30:00', 'Finalizado'),
(1005, 5, 2, 1, '2025-11-22 10:00:00', NULL,                  'Aberto'),
(1006, 1, 3, 3, '2025-11-23 11:20:00', NULL,                  'Em andamento');

-- Acoes de atendimento
INSERT INTO acao_atendimento (id_acao, id_chamado, data_hora, descricao, tipo_acao) VALUES
(1, 1001, '2025-11-20 09:35:00', 'Validado erro 1052 na emissão de NFe', 'Análise'),
(2, 1001, '2025-11-20 09:50:00', 'Reconfigurado certificado digital',    'Correção'),
(3, 1002, '2025-11-21 14:20:00', 'Iniciada instalação remota do sistema', 'Instalação'),
(4, 1004, '2025-11-22 08:55:00', 'Realizado treinamento rápido no módulo de vendas', 'Treinamento'),
(5, 1006, '2025-11-23 11:30:00', 'Coletados logs de lentidão no servidor', 'Análise'),
(6, 1006, '2025-11-23 11:50:00', 'Aplicado índice em tabela de vendas',    'Otimização');

-- Anexos
INSERT INTO anexo (id_anexo, id_chamado, nome_arquivo, tipo_arquivo, caminho_arquivo) VALUES
(1, 1001, 'print_erro_1052.png', 'imagem', '/anexos/1001/print_erro_1052.png'),
(2, 1002, 'log_instalacao.txt',  'texto',  '/anexos/1002/log_instalacao.txt'),
(3, 1006, 'print_lentidao.png',  'imagem', '/anexos/1006/print_lentidao.png');

-- Avaliacoes
INSERT INTO avaliacao (id_avaliacao, id_chamado, nota, comentario) VALUES
(1, 1001, 5, 'Atendimento rápido e objetivo'),
(2, 1004, 4, 'Treinamento bom, poderia ter mais exemplos práticos');


SELECT *
FROM chamado
WHERE status = 'Aberto'
ORDER BY data_abertura DESC;




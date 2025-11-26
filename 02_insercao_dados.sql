USE DB_MILATATTOO;

-- Inserindo Clientes
INSERT INTO CLIENTE (nome, telefone, dataNascimento, alergias) VALUES 
('Lucas Silva', '(11) 99999-1234', '1995-05-20', 'Nenhuma'),
('Mariana Souza', '(21) 98888-5678', '1988-10-15', 'Alergia a Látex'),
('Pedro Paulo', '(31) 97777-4321', '2000-01-30', 'Tinta vermelha'),
('Ana Clara', '(11) 91234-5678', '1992-07-08', 'Nenhuma');

-- Inserindo Artistas
INSERT INTO ARTISTA (nome, especialidade, telefone) VALUES 
('Mila Oliveira', 'Realismo', '(11) 95555-0001'),
('Daniel Santos', 'Old School', '(11) 95555-0002'),
('Fernanda Lima', 'Body Piercing', '(11) 95555-0003');

-- Inserindo Agendamentos
INSERT INTO AGENDAMENTO (ID_CLIENTE, ID_ARTISTA, dataHora, status) VALUES 
(1, 1, '2023-11-20 14:00:00', 'Concluído'),
(2, 2, '2023-11-21 10:00:00', 'Cancelado'),
(3, 3, '2023-11-22 16:00:00', 'Confirmado'),
(4, 1, '2023-12-01 09:00:00', 'Confirmado'),
(1, 2, '2023-11-15 15:00:00', 'Concluído');

-- Inserindo Procedimentos (Apenas para agendamentos concluídos)
INSERT INTO PROCEDIMENTO (ID_AGENDAMENTO, valorProcedimento, descricao, dataConclusao) VALUES 
(1, 850.00, 'Tatuagem realista de leão no antebraço.', '2023-11-20'),
(5, 400.00, 'Tatuagem de âncora na panturrilha.', '2023-11-15');
USE DB_MILATATTOO;

-- === CONSULTAS (SELECT) ===
-- 1. Listar agenda futura com nomes de clientes e artistas
SELECT A.dataHora, C.nome AS Cliente, ART.nome AS Artista, A.status
FROM AGENDAMENTO A
JOIN CLIENTE C ON A.ID_CLIENTE = C.ID_CLIENTE
JOIN ARTISTA ART ON A.ID_ARTISTA = ART.ID_ARTISTA
WHERE A.dataHora >= NOW();

-- 2. Relatório de faturamento por artista
SELECT ART.nome, SUM(P.valorProcedimento) AS Total_Faturado
FROM ARTISTA ART
JOIN AGENDAMENTO A ON ART.ID_ARTISTA = A.ID_ARTISTA
JOIN PROCEDIMENTO P ON A.ID_AGENDAMENTO = P.ID_AGENDAMENTO
GROUP BY ART.nome;

-- 3. Clientes com alergias (para alerta médico)
SELECT nome, alergias FROM CLIENTE WHERE alergias != 'Nenhuma';


-- === ATUALIZAÇÕES (UPDATE) ===
-- 1. Atualizar telefone de cliente
UPDATE CLIENTE SET telefone = '(11) 99888-7777' WHERE nome = 'Lucas Silva';

-- 2. Cancelar um agendamento específico
UPDATE AGENDAMENTO SET status = 'Cancelado' WHERE ID_AGENDAMENTO = 4;

-- 3. Corrigir valor de um procedimento
UPDATE PROCEDIMENTO SET valorProcedimento = 450.00 WHERE ID_AGENDAMENTO = 5;


-- === EXCLUSÕES (DELETE) ===
-- 1. Remover agendamentos cancelados antigos (limpeza)
-- Nota: MySQL pode bloquear delete sem WHERE key, use com cuidado
DELETE FROM AGENDAMENTO WHERE status = 'Cancelado' AND ID_AGENDAMENTO = 2;

-- 2. Remover artista que saiu do estúdio (apenas se não tiver agendamentos vinculados)
-- Exemplo hipotético, pois a FK impediria se houver dados
-- DELETE FROM ARTISTA WHERE nome = 'Fernanda Lima';
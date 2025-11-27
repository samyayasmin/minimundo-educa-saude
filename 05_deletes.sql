DELETE FROM Certificado
WHERE Data_Emissao < '2025-03-15';

DELETE FROM Inscricao
WHERE Status_Pagamento = 'Confirmado';

DELETE FROM Aluno
WHERE ID_Aluno NOT IN (2);
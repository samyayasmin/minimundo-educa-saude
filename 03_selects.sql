SELECT 
    A.Nome_Aluno,
    C.Nome_Curso,
    I.Status_Conclusao
FROM Inscricao I
JOIN Aluno A ON A.ID_Aluno = I.ID_Aluno
JOIN Turma T ON T.ID_Turma = I.ID_Turma
JOIN Curso C ON C.ID_Curso = T.ID_Curso;

SELECT 
    I.Nome_Instrutor,
    T.ID_Turma,
    T.Data_Inicio,
    T.Data_Fim
FROM Instrutor I
LEFT JOIN Turma T ON T.ID_Instrutor = I.ID_Instrutor;

SELECT * FROM Aluno WHERE Nome_Aluno LIKE '%Ana%';

SELECT Nome_Curso, Valor FROM Curso ORDER BY Valor DESC;

SELECT 
    C.ID_Certificado,
    I.ID_Aluno,
    C.Data_Emissao
FROM Certificado C
JOIN Inscricao I ON I.ID_Inscricao = C.ID_Inscricao
WHERE C.Data_Emissao BETWEEN '2025-03-01' AND '2025-03-31';

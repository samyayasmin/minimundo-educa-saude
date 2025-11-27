INSERT INTO Aluno (Nome_Aluno, CPF, Email, Data_Nascimento, Profissao) VALUES
('Ana Souza', '123.456.789-10', 'ana@email.com', '2000-05-10', 'Estudante'),
('Carlos Lima', '987.654.321-00', 'carlos@email.com', '1998-11-22', 'Auxiliar');

INSERT INTO Instrutor (Nome_Instrutor, CPF, Especialidade, Email) VALUES
('Dr. João Mendes', '111.222.333-44', 'Enfermagem', 'joao@edu.com'),
('Dra. Maria Félix', '555.666.777-88', 'Primeiros Socorros', 'maria@edu.com');

INSERT INTO Curso (Nome_Curso, Carga_Horaria, Ementa, Valor) VALUES
('Primeiros Socorros', 40, 'Curso básico.', 299.90),
('Enfermagem Avançada', 80, 'Técnicas avançadas.', 799.90);

INSERT INTO Turma (ID_Curso, ID_Instrutor, Data_Inicio, Data_Fim, Maximo_Vagas, Plataforma_Local) VALUES
(1, 1, '2025-02-10', '2025-03-10', 30, 'Online'),
(2, 2, '2025-03-01', '2025-04-15', 25, 'Presencial');

INSERT INTO Inscricao (ID_Aluno, ID_Turma, Data_Inscricao, Status_Pagamento, Frequencia_Total, Nota_Final, Status_Conclusao) VALUES
(1, 1, '2025-02-01', 'Confirmado', 95, 8.5, 'Aprovado'),
(2, 1, '2025-02-05', 'Pendente', 70, NULL, 'Em Curso');

INSERT INTO Certificado (ID_Inscricao, Codigo_Validacao, Data_Emissao) VALUES
(1, 'ABC123-2025', '2025-03-11');

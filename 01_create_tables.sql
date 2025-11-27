CREATE TABLE Aluno (
    ID_Aluno SERIAL PRIMARY KEY,
    Nome_Aluno VARCHAR(100) NOT NULL,
    CPF VARCHAR(14) UNIQUE NOT NULL,
    Email VARCHAR(120),
    Data_Nascimento DATE,
    Profissao VARCHAR(80)
);

CREATE TABLE Instrutor (
    ID_Instrutor SERIAL PRIMARY KEY,
    Nome_Instrutor VARCHAR(100) NOT NULL,
    CPF VARCHAR(14) UNIQUE NOT NULL,
    Especialidade VARCHAR(100),
    Email VARCHAR(120)
);

CREATE TABLE Curso (
    ID_Curso SERIAL PRIMARY KEY,
    Nome_Curso VARCHAR(120) NOT NULL,
    Carga_Horaria INT NOT NULL,
    Ementa TEXT,
    Valor NUMERIC(10,2)
);

CREATE TABLE Turma (
    ID_Turma SERIAL PRIMARY KEY,
    ID_Curso INT NOT NULL REFERENCES Curso(ID_Curso),
    ID_Instrutor INT NOT NULL REFERENCES Instrutor(ID_Instrutor),
    Data_Inicio DATE,
    Data_Fim DATE,
    Maximo_Vagas INT,
    Plataforma_Local VARCHAR(80)
);

CREATE TABLE Inscricao (
    ID_Inscricao SERIAL PRIMARY KEY,
    ID_Aluno INT NOT NULL REFERENCES Aluno(ID_Aluno),
    ID_Turma INT NOT NULL REFERENCES Turma(ID_Turma),
    Data_Inscricao DATE,
    Status_Pagamento VARCHAR(20),
    Frequencia_Total INT,
    Nota_Final NUMERIC(4,2),
    Status_Conclusao VARCHAR(20)
);

CREATE TABLE Certificado (
    ID_Certificado SERIAL PRIMARY KEY,
    ID_Inscricao INT NOT NULL REFERENCES Inscricao(ID_Inscricao),
    Codigo_Validacao VARCHAR(50) UNIQUE,
    Data_Emissao DATE
);

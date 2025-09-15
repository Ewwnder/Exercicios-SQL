CREATE TABLE Paciente
(
	CPF VARCHAR(14) PRIMARY KEY,
	nome VARCHAR(50),
	endereco VARCHAR(155),
	dataNascimento DATE,
)

CREATE TABLE Medicos
(
	CRM VARCHAR(13) PRIMARY KEY,
	CPF VARCHAR(14),
	nome VARCHAR(50),
	endereco VARCHAR(155),
	dataNascimento DATE,
	especialidade VARCHAR(100),
	cargo VARCHAR(40),
	salario DECIMAL(10,2),
	SysStartTime datetime2 generated always as row start not null,
	SysEndTime datetime2 generated always as row end not null,
	period for system_time (SysStartTime, SysEndTime)
	)
	with
	(
		SYSTEM_VERSIONING = ON (history_table = dbo.HistoricoMedicos)
	)


CREATE TABLE Consulta
(
	id_consulta INT PRIMARY KEY IDENTITY,
	CPF_Paciente VARCHAR(14),
	CRM_Medico VARCHAR(13),
	dataAtendimento DATETIME,
	SysStartTime datetime2 generated always as row start not null,
	SysEndTime datetime2 generated always as row end not null,
	period for system_time (SysStartTime, SysEndTime),

	FOREIGN KEY (CPF_Paciente) REFERENCES Paciente(CPF),
	FOREIGN KEY (CRM_Medico) REFERENCES Medicos(CRM)
	)
	with
	(
		SYSTEM_VERSIONING = ON (history_table = dbo.HistoricoConsulta)
	)

	


CREATE TABLE Exames
(
	id_exame INT PRIMARY KEY IDENTITY,
	id_consulta INT,
	dataExame DATETIME,
	tipoExame VARCHAR(50),
	descricaoExame VARCHAR(255),

	FOREIGN KEY (id_consulta) REFERENCES Consulta(id_consulta)
)


INSERT INTO Paciente(CPF, nome, endereco, dataNascimento)
VALUES
('263.901.903-42', 'Gabriel Toalha', 'Runeterra - Ionia', '2002-12-03')

INSERT INTO Medicos (CRM, CPF, nome, endereco, dataNascimento, especialidade, cargo, salario)
VALUES
('CRM/SP 123','167.974.999-24', 'Adilson Pestana', 'Rua das IAs', '1973-05-10', 'Psicologia', 'Diretor', 10000)

INSERT INTO Consulta (CPF_Paciente, CRM_Medico, dataAtendimento)
VALUES
('263.901.903-42', 'CRM/SP 123', 2025-08-28)



select * from Medicos
for system_time all

update Medicos set CPF = '163.134.123-31' where CRM='CRM/SP 123'

SELECT * FROM dbo.HistoricoMedicos

SELECT * FROM Consulta
for system_time all

SELECT * FROM dbo.HistoricoConsulta

update Consulta set dataAtendimento = 28-08-2025 where id_consulta = 2
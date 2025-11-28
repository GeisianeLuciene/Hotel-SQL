-- 1. CONFIGURAÇÃO INICIAL (Limpeza)
PRAGMA foreign_keys = OFF;
DROP TABLE IF EXISTS Hospede_Reserva;
DROP TABLE IF EXISTS Pagamento;
DROP TABLE IF EXISTS Reserva;
DROP TABLE IF EXISTS Hospede;
DROP TABLE IF EXISTS Quarto;
DROP TABLE IF EXISTS Tipo_Quarto;
PRAGMA foreign_keys = ON;

-- 2. CRIAÇÃO DAS TABELAS (DDL)

CREATE TABLE Tipo_Quarto (
    Id_Tipo INTEGER PRIMARY KEY AUTOINCREMENT,
    Nome_Tipo TEXT NOT NULL,
    Descricao TEXT,
    Capacidade_Max INTEGER NOT NULL,
    Preco_Diaria_Padrao REAL NOT NULL
);

CREATE TABLE Quarto (
    Num_Quarto TEXT PRIMARY KEY NOT NULL,
    Andar INTEGER NOT NULL,
    Status TEXT NOT NULL,
    Id_Tipo INTEGER NOT NULL,
    FOREIGN KEY (Id_Tipo) REFERENCES Tipo_Quarto(Id_Tipo)
);

CREATE TABLE Hospede (
    Cpf TEXT PRIMARY KEY NOT NULL,
    Nome TEXT NOT NULL,
    Telefone TEXT,
    Email TEXT
);

CREATE TABLE Reserva (
    Id_Reserva INTEGER PRIMARY KEY AUTOINCREMENT,
    Data_Checkin_Previsto DATE NOT NULL,
    Data_Checkout_Previsto DATE NOT NULL,
    Valor_Total REAL NOT NULL,
    Status TEXT NOT NULL,
    Num_Quarto TEXT NOT NULL,
    FOREIGN KEY (Num_Quarto) REFERENCES Quarto(Num_Quarto)
);

CREATE TABLE Pagamento (
    Id_Pagamento INTEGER PRIMARY KEY AUTOINCREMENT,
    Valor_Pago REAL NOT NULL,
    Forma_Pagamento TEXT NOT NULL,
    Data_Pagamento DATE NOT NULL,
    Id_Reserva INTEGER NOT NULL,
    FOREIGN KEY (Id_Reserva) REFERENCES Reserva(Id_Reserva)
);

CREATE TABLE Hospede_Reserva (
    Cpf_Hospede TEXT NOT NULL,
    Id_Reserva INTEGER NOT NULL,
    Funcao TEXT,
    PRIMARY KEY (Cpf_Hospede, Id_Reserva),
    FOREIGN KEY (Cpf_Hospede) REFERENCES Hospede(Cpf),
    FOREIGN KEY (Id_Reserva) REFERENCES Reserva(Id_Reserva)
);

-- 3. INSERÇÃO DE DADOS (DML)

INSERT INTO Tipo_Quarto (Id_Tipo, Nome_Tipo, Descricao, Capacidade_Max, Preco_Diaria_Padrao) VALUES 
(1, 'Standard', 'Quarto básico', 2, 250.00),
(2, 'Luxo', 'Com hidromassagem', 3, 450.00),
(3, 'Suíte Master', 'Vista mar', 4, 800.00);

INSERT INTO Quarto (Num_Quarto, Andar, Status, Id_Tipo) VALUES 
('101', 1, 'Livre', 1),   
('102', 1, 'Ocupado', 1), 
('201', 2, 'Livre', 2),   
('301', 3, 'Limpeza', 3); 

INSERT INTO Hospede (Cpf, Nome, Telefone, Email) VALUES 
('111.222.333-44', 'Carlos Silva', '(11) 99999-1111', 'carlos@email.com'),
('555.666.777-88', 'Mariana Souza', '(21) 98888-2222', 'mariana@email.com'),
('999.888.777-66', 'Roberto Mendes', '(31) 97777-3333', 'roberto@email.com');

INSERT INTO Reserva (Id_Reserva, Data_Checkin_Previsto, Data_Checkout_Previsto, Valor_Total, Status, Num_Quarto) VALUES 
(1, '2023-11-01', '2023-11-05', 1000.00, 'Finalizada', '101'),
(2, '2023-12-10', '2023-12-15', 2250.00, 'Ativa', '102'),
(3, '2024-01-20', '2024-01-25', 4000.00, 'Confirmada', '301');

INSERT INTO Pagamento (Valor_Pago, Forma_Pagamento, Data_Pagamento, Id_Reserva) VALUES 
(500.00, 'Pix', '2023-11-01', 1),
(500.00, 'Cartão Crédito', '2023-11-05', 1),
(2250.00, 'Cartão Crédito', '2023-12-10', 2);

INSERT INTO Hospede_Reserva (Cpf_Hospede, Id_Reserva, Funcao) VALUES 
('111.222.333-44', 1, 'Principal'),      
('555.666.777-88', 2, 'Principal'),      
('999.888.777-66', 2, 'Acompanhante'),   
('999.888.777-66', 3, 'Principal');
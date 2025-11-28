-- === 3 UPDATES (Atualizações) ===

-- 1. O hóspede Carlos mudou de telefone
UPDATE Hospede 
SET Telefone = '(11) 90000-9999' 
WHERE Cpf = '111.222.333-44';

-- 2. O Quarto 102 foi desocupado e precisa de limpeza
UPDATE Quarto 
SET Status = 'Limpeza' 
WHERE Num_Quarto = '102';

-- 3. A Reserva 2 teve um desconto, mudando o valor
UPDATE Reserva 
SET Valor_Total = 2000.00 
WHERE Id_Reserva = 2;


-- === 3 DELETES (Exclusões) ===

-- 1. Cancelar um pagamento duplicado
DELETE FROM Pagamento 
WHERE Id_Pagamento = 1;

-- 2. Remover um tipo de quarto teste (Criamos e apagamos para não dar erro de FK)
INSERT INTO Tipo_Quarto (Nome_Tipo, Descricao, Capacidade_Max, Preco_Diaria_Padrao) VALUES ('Teste', 'Teste', 1, 0);
DELETE FROM Tipo_Quarto 
WHERE Nome_Tipo = 'Teste';

-- 3. Remover um hóspede específico da tabela associativa
DELETE FROM Hospede_Reserva 
WHERE Cpf_Hospede = '999.888.777-66' AND Id_Reserva = 2;
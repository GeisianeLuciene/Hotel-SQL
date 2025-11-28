-- 1. Listar Quartos e seus Tipos (Verificando se o JOIN funciona)
SELECT Q.Num_Quarto, Q.Status, T.Nome_Tipo, T.Preco_Diaria_Padrao
FROM Quarto Q
JOIN Tipo_Quarto T ON Q.Id_Tipo = T.Id_Tipo;

-- 2. Quem está na Reserva nº 2? (Verificando a tabela associativa)
SELECT R.Id_Reserva, H.Nome, HR.Funcao
FROM Reserva R
JOIN Hospede_Reserva HR ON R.Id_Reserva = HR.Id_Reserva
JOIN Hospede H ON HR.Cpf_Hospede = H.Cpf
WHERE R.Id_Reserva = 2;

-- 3. Quanto dinheiro entrou? (Somando a tabela Pagamento)
SELECT SUM(Valor_Pago) AS Total_Receita
FROM Pagamento;
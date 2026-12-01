-- 1. Listar todos os dados das pessoas cadastradas.
SELECT * FROM Pessoa;

-- 2. Listar nome, e-mail e data de nascimento das pessoas.
SELECT nome, email, data_nasc FROM Pessoa;

-- 3. Listar da terceira à oitava pessoa (ordenadas por CPF, pois não há data de cadastro).
SELECT nome, email, data_nasc
FROM Pessoa
ORDER BY cpf
LIMIT 6 OFFSET 2;

-- 4. Listar nome, e-mail e idade das pessoas.
SELECT nome, email, EXTRACT(YEAR FROM AGE(CURRENT_DATE, data_nasc)) AS idade
FROM Pessoa;

-- 5. Listar a quantidade de agendamentos.
SELECT COUNT(*) AS quantidade_agendamentos FROM Agendamento;

-- 6. Listar data/hora das consultas e valores com desconto de 5% em reais.
SELECT dt_consulta,
       'R$ ' || TO_CHAR(valor_consulta * 0.95, 'FM999999990.00') AS valor_com_desconto
FROM Agendamento;

-- 7. Listar nome, CPF e e-mail dos pacientes sem plano de saúde.
SELECT p.nome, p.cpf, p.email
FROM Pessoa p
JOIN Paciente pa ON pa.cpf = p.cpf
WHERE pa.plano_saude = FALSE;

-- 8. Listar agendamentos realizados no mesmo mês e ano da consulta.
SELECT * FROM Agendamento
WHERE DATE_TRUNC('month', dt_agendamento) = DATE_TRUNC('month', dt_consulta);

-- 9. Listar CPF, nome e e-mail dos pacientes sem telefone.
SELECT p.cpf, p.nome, p.email
FROM Pessoa p
JOIN Paciente pa ON pa.cpf = p.cpf
WHERE p.telefone IS NULL;

-- 10. Listar datas das consultas com valores entre R$ 50 e R$ 100.
SELECT CAST(dt_consulta AS DATE) AS data_consulta
FROM Agendamento
WHERE valor_consulta BETWEEN 50.00 AND 100.00;

-- 11. Listar CPF, nome e e-mail dos pacientes que moram em Natal.
SELECT p.cpf, p.nome, p.email
FROM Pessoa p
JOIN Paciente pa ON pa.cpf = p.cpf
WHERE p.endereco ILIKE '%Natal%';

-- 12. Listar CPF, nome, e-mail e data de nascimento dos pacientes por nascimento.
SELECT p.cpf, p.nome, p.email, p.data_nasc
FROM Pessoa p
JOIN Paciente pa ON pa.cpf = p.cpf
ORDER BY p.data_nasc;

-- 13. Listar a quantidade de pacientes sem plano de saúde.
SELECT COUNT(*) AS quantidade_pacientes
FROM Paciente
WHERE plano_saude = FALSE;

-- 14. Listar o maior e o menor valor das consultas de cada dia.
SELECT CAST(dt_consulta AS DATE) AS data_consulta,
       MAX(valor_consulta) AS maior_valor,
       MIN(valor_consulta) AS menor_valor
FROM Agendamento
GROUP BY CAST(dt_consulta AS DATE)
ORDER BY data_consulta;

-- 15. Listar a média dos valores das consultas marcadas para dezembro.
SELECT ROUND(AVG(valor_consulta), 2) AS media_valores
FROM Agendamento
WHERE EXTRACT(MONTH FROM dt_consulta) = 12;

-- 16. Listar nome e e-mail das pessoas com consulta no dia do aniversário.
SELECT DISTINCT p.nome, p.email
FROM Pessoa p
JOIN Agendamento a ON a.cpf_paciente = p.cpf
WHERE EXTRACT(DAY FROM p.data_nasc) = EXTRACT(DAY FROM a.dt_consulta)
  AND EXTRACT(MONTH FROM p.data_nasc) = EXTRACT(MONTH FROM a.dt_consulta);

-- 17. Listar nome, e-mail, CPF dos médicos e suas especialidades.
SELECT p.nome, p.email, m.cpf, e.descricao AS especialidade
FROM Medico m
JOIN Pessoa p ON p.cpf = m.cpf
LEFT JOIN Medico_Especialidade me ON me.cpf_medico = m.cpf
LEFT JOIN Especialidade e ON e.id = me.id_especialidade;

-- 18. Listar a quantidade de consultas de cada médico, incluindo os sem consultas.
SELECT m.cpf, p.nome, COUNT(a.dt_consulta) AS quantidade_consultas
FROM Medico m
JOIN Pessoa p ON p.cpf = m.cpf
LEFT JOIN Agendamento a ON a.cpf_medico = m.cpf
GROUP BY m.cpf, p.nome;

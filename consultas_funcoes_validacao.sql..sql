USE nova_era_motors;

-- CONSULTA 1: FUNCOES DE DATA
-- Tabela: veiculos
-- Campos: marca, modelo e ano
-- CURDATE() retorna a data atual e YEAR() extrai o ano.
-- O calculo mostra a diferenca aproximada entre os anos.

SELECT
    marca,
    modelo,
    ano,
    CURDATE() AS data_atual,
    YEAR(CURDATE()) - ano AS diferenca_de_anos
FROM veiculos
ORDER BY ano DESC;


-- CONSULTA 2: FUNCOES DE TEXTO
-- Tabela: clientes
-- TRIM() remove espacos das extremidades.
-- UPPER() coloca o nome em maiusculas.
-- LOWER() coloca o email em minusculas.

SELECT
    id_cliente,
    UPPER(TRIM(nome)) AS nome_padronizado,
    LOWER(TRIM(email)) AS email_padronizado
FROM clientes
ORDER BY nome;


-- CONSULTA 3: VALIDACAO DE DADOS
-- Tabela: clientes
-- Verifica nomes, CPFs e emails nulos ou vazios.
-- Se nao retornar linhas, esses problemas nao foram encontrados.

SELECT
    id_cliente,
    nome,
    cpf,
    email
FROM clientes
WHERE nome IS NULL
   OR TRIM(nome) = ''
   OR cpf IS NULL
   OR TRIM(cpf) = ''
   OR email IS NULL
   OR TRIM(email) = ''
ORDER BY id_cliente;
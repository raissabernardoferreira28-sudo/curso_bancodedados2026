--  Exibir o nome e e-mail de todos os clientes. Ordenar o resultado por nome
Select cli_nome, cli_email
from cliente
order by cli_nome asc;

-- Exibir o nome e e-mail dos clientes que possuem email do gmail
Select cli_nome, cli_email
From cliente
Where cli_email like '%@gmail.com';

-- Exibir o nome dos clientes que não possuem email
Select cli_nome 
From cliente
Where cli_email is null;

-- Exibir o Status e o nome do cliente
Select cli_nome, cli_status
From cliente;

-- Quantos clientes estão ativos?
Select count (*) as cli_status
From cliente
Where cli_status = 'A';

-- Quantos clientes estão inativos?
Select count(*) as cli_status
From cliente
Where cli_status = 'I';

-- Exibir a quantidade de clientes por Status
Select count(*) as cli_status
From cliente;

-- Exibir o código, nome e preço de todos os itens do cardápio
Select car_codigo, car_nome, car_preco
From cardapio;

-- -- Exibir o nome da categoria, código, nome e preço de todos os itens do cardápio
Select categoria.cat_nome, cardapio.car_codigo,cardapio.car_nome, cardapio.car_preco
From categoria, cardapio
Where categoria.cat_codigo = cardapio.cat_codigo


-- Quais formas de pagamento o restaurante utiliza?
Select fpg_nome 
From formapagamento;

-- Exibir a quantidade de clientes do restaurante
Select count(*) cli_nome
From cliente;

-- Quais lanches iniciam com a letra "A"
INSERT INTO CARDAPIO VALUES
(506, 'Almondega com Queijo', 22.00, 1, 300, 101), 
(507, 'Anel de Cebola com Queijo', 18.00, 1, 250, 102), 
(508, 'X-Queijo', 12.00, 1, 200, 101), 
(509, 'Anel de Cebola Tradicional', 14.00, 1, 250, 102),
(502, 'Suco Natural', 8.50, 1, 400, 100),
(503, 'Batata Frita Média', 15.00, 1, 200, 102),
(504, 'Refrigerante Lata', 6.00, 1, 350, 100),
(505, 'Pudim de Leite', 12.00, 1, 150, 103)
(510, 'Brigadeiro Gourmet', 5.00, 1, 40, 103),
(511, 'Fatia de Torta de Limão', 14.50, 1, 120, 103),
(512, 'Brownie com Sorvete', 18.00, 1, 200, 103),
(513, 'Mousse de Maracujá', 10.00, 1, 150, 103),
(514, 'Cookies de Chocolate', 8.00, 1, 80, 103);
SELECT * FROM CARDAPIO;

Select car_nome
From cardapio
WHERE cat_codigo = 101 and car_nome like 'A%';

-- Quais itens do cardápio possuem "queijo" no nome
Select car_codigo, car_nome, car_preco
From CARDAPIO
Where LOWER(car_nome) Like '%queijo%'

-- Quais itens da categoria Doces estão com preço abaixo de 20.00
Select Distinct cardapio.car_codigo, cardapio.car_nome, cardapio.car_preco
From categoria, cardapio
Where categoria.cat_codigo = cardapio.cat_codigo And categoria.cat_nome   = 'Doces' And cardapio.car_preco   < 20.00

-- Exibir a categoria dos itens que nunca foram vendidos.
Create table itempedido (
itm_numero int,
itm_quantidade int,
itm_valorUnitario decimal (6,2),
it_valorTotal Decimal(6,2),
ped_numero int,
gar_cdigo int,
car_codigo INT
)

Create table pedido (
ped_numero int,
ped_data date,
ped_valorTotal decimal (6,2),
ped_numeroPessoas int,
cli_codigo int,
fpg_codigo int
)

INSERT INTO pedido (ped_numero, ped_data, ped_valorTotal, ped_numeroPessoas, cli_codigo, fpg_codigo) VALUES
(1001, TO_DATE('2026-05-28', 'YYYY-MM-DD'), 41.00, 2, 1, 800), 
(1002, TO_DATE('2026-05-28', 'YYYY-MM-DD'), 33.00, 3, 1, 801), 
(1003, TO_DATE('2026-05-28', 'YYYY-MM-DD'), 46.00, 1, 2, 802), 
(1004, TO_DATE('2026-05-27', 'YYYY-MM-DD'), 12.00, 1, 3, 803), 
(1005, TO_DATE('2026-05-27', 'YYYY-MM-DD'), 85.50, 4, 4, 802);
Select*From pedido;

INSERT INTO itempedido (itm_numero, itm_quantidade, itm_valorUnitario, it_valorTotal, ped_numero, gar_cdigo, car_codigo) VALUES
(1, 2, 12.00, 24.00, 1001, 400, 508), 
(2, 2, 8.50, 17.00, 1001, 403, 502),  
(3, 1, 15.00, 15.00, 1002, 402, 503), 
(4, 3, 6.00, 18.00, 1002, 401, 504),  
(5, 1, 22.00, 22.00, 1003, 400, 506), 
(6, 2, 12.00, 24.00, 1003, 403, 505);
Select*From itempedido;


Select Distinct categoria.cat_nome
From categoria, cardapio
Where categoria.cat_codigo = cardapio.cat_codigo And cardapio.car_codigo Not in (Select itempedido.car_codigo From itempedido)

-- Exibir a média mensal de faturamento durante o ano de 2026.
Select AVG(faturamento_mensal) As media_mensal_2026
From (Select EXTRACT(Month from ped_data) As mes, SUM(ped_valorTotal) As faturamento_mensal
    From PEDIDO
    Where EXTRACT(Year from ped_data) = 2026
    Group by EXTRACT(Month from ped_data)
);
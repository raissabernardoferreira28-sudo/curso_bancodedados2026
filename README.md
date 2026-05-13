# curso_bancodedados2026
select cliente.cli_nome, pedido.ped_numero, pedido.ped_data, cardapio.car_nome. itempedido.itm_quantidade
-- from cliente, pedido, itempedido, cardapio
-- where cliente.cli_codig = pedido.cli_codigo and pedido.ped_numero = itempedido.ped_numero and itempedido.car_codigo = cardapio.cxar_codigo and cliente.cli_nome = 'Ana';
-- order by pedido.ped_data, cardapio.car_nome;

-- SELECT cliente.cli_nome AS "Nome", pedido.ped_numero AS "n° Pedido",
-- pedido.ped_data AS "Data", cardapio.car_nome, itempedido.itm_quantidade
-- FROM cliente, pedido, itempedido, cardapio
-- WHERE cliente.cli_codigo = pedido.cli_codigo AND
-- pedido.ped_numero = itempedido.ped_numero AND
-- itempedido.car_codigo = cardapio.car_codigo AND
-- cliente.cli_nome = "Marcelo"
-- ORDER BY pedido.ped_data, cardapio.car_nome;

-- SELECT cliente.cli_nome, garcom.gar_nome
-- FROM cliente, pedido, itempedido, garcom
-- WHERE cliente.cli_codigo = pedido.cli_codigo AND
-- pedido.ped_numero = itempedido.ped_numero AND
-- itempedido.gar_codigo = garcom.gar_codigo

-- SELECT c.cli_nome, g.gar_nome
-- FROM cliente AS c, pedido AS p, itempedido AS i, garcom AS g
-- WHERE c.cli_codigo = p.cli_codigo AND
--  p.ped_numero = i.ped_numero AND
-- i.gar_codigo = g.gar_codigo

-- FROM cliente AS c, pedido AS p, itempedido AS i, garcom AS g
-- WHERE c.cli_codigo = p.cli_codigo AND
-- p.ped_numero = i.ped_numero AND
-- i.gar_codigo = g.gar_codigo
-- SELECT c.cli_nome, g.gar_nome

Na prática, SGBD executa da seguinte forma:

-- FROM cliente AS c, pedido AS p, itempedido AS i, garcom AS g
-- WHERE c.cli_codigo = p.cli_codigo AND
-- p.ped_numero = i.ped_numero AND
-- i.gar_codigo = g.gar_codigo
-- SELECT c.cli_nome, g.gar_nome
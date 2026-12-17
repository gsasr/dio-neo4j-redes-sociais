// Identificadores estáveis permitem repetir a carga da mesma amostra.
CREATE CONSTRAINT perfil_id IF NOT EXISTS
FOR (p:Perfil) REQUIRE p.id IS UNIQUE;

LOAD CSV WITH HEADERS FROM 'file:///perfis.csv' AS linha
MERGE (p:Perfil {id: linha.id})
SET p.nome = linha.nome;

LOAD CSV WITH HEADERS FROM 'file:///conexoes.csv' AS linha
MATCH (origem:Perfil {id: linha.origem}), (destino:Perfil {id: linha.destino})
MERGE (origem)-[:SEGUE]->(destino);
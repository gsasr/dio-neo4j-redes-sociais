// Q1. Quem tem mais seguidores? Inclui perfis com zero seguidores.
MATCH (p:Perfil)
OPTIONAL MATCH (:Perfil)-[r:SEGUE]->(p)
RETURN p.nome AS perfil, count(r) AS seguidores
ORDER BY seguidores DESC, perfil;

// Q2. Quem Ana pode seguir com base nas conexões de segundo grau?
MATCH (ana:Perfil {id: 'ana'})-[:SEGUE]->(ponte:Perfil)-[:SEGUE]->(sugestao:Perfil)
WHERE sugestao <> ana
  AND NOT EXISTS { MATCH (ana)-[:SEGUE]->(sugestao) }
WITH sugestao, ponte ORDER BY ponte.nome
RETURN sugestao.nome AS perfil, count(DISTINCT ponte) AS conexoes_em_comum,
       collect(DISTINCT ponte.nome) AS evidencias
ORDER BY conexoes_em_comum DESC, perfil;

// Q3. Qual é o menor caminho direcionado de Ana até Eva?
MATCH (ana:Perfil {id: 'ana'}), (eva:Perfil {id: 'eva'})
MATCH caminho = shortestPath((ana)-[:SEGUE*..5]->(eva))
RETURN caminho, length(caminho) AS passos;

// Evidência visual do esquema e conferência da carga.
CALL db.schema.visualization();

MATCH (p:Perfil)
WITH count(p) AS perfis
MATCH ()-[r:SEGUE]->()
RETURN perfis, count(r) AS conexoes;
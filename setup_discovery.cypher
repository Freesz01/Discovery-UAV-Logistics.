// 1. LIMPEZA E SETUP
MATCH (n) DETACH DELETE n;

// 2. PROPRIETÁRIOS E EMPRESAS
CREATE (v:Proprietario {nome: "Victor"}), (c1:Proprietario {nome: "Camile"}), (c2:Proprietario {nome: "Caroline"}),
       (d:Empresa {nome: "Discovery", tecnologia: "Edge AI"}), (m1:Empresa {nome: "Mive"}), (m2:Empresa {nome: "Mike"})
CREATE (v)-[:PROPRIETARIO_DE]->(d), (c1)-[:PROPRIETARIO_DE]->(m1), (c2)-[:PROPRIETARIO_DE]->(m2);

// 3. FROTA (Discovery = Mive + Mike)
CREATE (a1:Aeronave {modelo: "E-VTOL", propulsao: "Elétrica", horas: 2000, empresa: "Discovery"}),
       (a2:Aeronave {modelo: "Híbrido", propulsao: "H2/Elet", horas: 2000, empresa: "Discovery"}),
       (a3:Aeronave {modelo: "Mike-X", empresa: "Mike", horas: 2000}),
       (a4:Aeronave {modelo: "Mive-Y", empresa: "Mive", horas: 2000})
WITH d, m1, m2, a1, a2, a3, a4
CREATE (d)-[:OPERA]->(a1), (d)-[:OPERA]->(a2), (m2)-[:OPERA]->(a3), (m1)-[:OPERA]->(a4);

// 4. NODOS DAS CAPITAIS EUROPEIAS (UE-27)
UNWIND ["Lisboa", "Madrid", "Paris", "Berlim", "Roma", "Bruxelas", "Amesterdão", "Viena", "Dublin", "Copenhaga", "Estocolmo", "Varsóvia", "Praga", "Budapeste", "Atenas", "Helsínquia", "Oslo", "Luxemburgo", "Tallinn", "Riga", "Vilnius", "Bratislava", "Liubliana", "Zagreb", "Sofia", "Bucareste", "Valletta", "Nicósia"] AS nome
MERGE (:Cidade {nome: nome, tipo: "Capital"});

// 5. CONEXÕES DE SERVIÇO E LOGS
MATCH (d:Empresa {nome: "Discovery"}), (c:Cidade) 
WHERE c.nome IN ["Lisboa", "Madrid", "Paris", "Dublin", "Viena"]
MERGE (d)-[:SERVE {log_seguranca: "Edge AI Active"}]->(c);

MATCH (m:Empresa {nome: "Mike"}), (c:Cidade) 
WHERE c.nome IN ["Roma", "Atenas", "Valletta", "Paris"]
MERGE (m)-[:SERVE {log_seguranca: "Standard Cloud"}]->(c);

MATCH (mi:Empresa {nome: "Mive"}), (c:Cidade) 
WHERE c.nome IN ["Berlim", "Praga", "Varsóvia"]
MERGE (mi)-[:SERVE {log_seguranca: "Standard Cloud"}]->(c);

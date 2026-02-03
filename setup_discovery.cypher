// 1. LIMPEZA DE AMBIENTE
MATCH (n) DETACH DELETE n;

// 2. OPERADORES E EMPRESAS (Nomenclatura Institucional)
CREATE (d:Empresa {nome: "Discovery Victor", tecnologia: "Edge AI", status: "Operador Principal"}),
       (a:Empresa {nome: "Alpha Logistics", tecnologia: "Cloud Standard", status: "Competitor"}),
       (b:Empresa {nome: "Bravo Systems", tecnologia: "Cloud Standard", status: "Competitor"});

// 3. FROTA DE AERONAVES (Padrão Engenharia)
CREATE (u1:Aeronave {prefixo: "DV-01-EL", modelo: "eVTOL", propulsao: "Elétrica", empresa: "Discovery Victor"}),
       (u2:Aeronave {prefixo: "DV-02-H2", modelo: "Cargo-UAV", propulsao: "Hidrogênio", empresa: "Discovery Victor"}),
       (u3:Aeronave {prefixo: "AL-01-ST", modelo: "UAV-Standard", propulsao: "Híbrida", empresa: "Alpha Logistics"}),
       (u4:Aeronave {prefixo: "BS-01-ST", modelo: "UAV-Standard", propulsao: "Elétrica", empresa: "Bravo Systems"})
WITH d, a, b, u1, u2, u3, u4
CREATE (d)-[:OPERA]->(u1), (d)-[:OPERA]->(u2), 
       (a)-[:OPERA]->(u3), (b)-[:OPERA]->(u4);

// 4. NODOS DAS CAPITAIS EUROPEIAS (UE-27)
UNWIND ["Lisboa", "Madrid", "Paris", "Berlim", "Roma", "Bruxelas", "Amesterdão", "Viena", "Dublin", "Copenhaga", "Estocolmo", "Varsóvia", "Praga", "Budapeste", "Atenas", "Helsínquia", "Oslo", "Luxemburgo", "Tallinn", "Riga", "Vilnius", "Bratislava", "Liubliana", "Zagreb", "Sofia", "Bucareste", "Valletta", "Nicósia"] AS nome
MERGE (:Cidade {nome: nome, tipo: "Capital"});

// 5. CONEXÕES DE SERVIÇO E LOGS DE SEGURANÇA
MATCH (d:Empresa {nome: "Discovery Victor"}), (c:Cidade) 
WHERE c.nome IN ["Lisboa", "Madrid", "Paris", "Dublin", "Viena", "Copenhaga"]
MERGE (d)-[:SERVE {protocolo: "Edge-AI-Secure"}]->(c);

MATCH (e1:Empresa {nome: "Alpha Logistics"}), (c:Cidade) 
WHERE c.nome IN ["Berlim", "Praga", "Varsóvia", "Paris"]
MERGE (e1)-[:SERVE {protocolo: "Standard-Cloud"}]->(c);

MATCH (e2:Empresa {nome: "Bravo Systems"}), (c:Cidade) 
WHERE c.nome IN ["Roma", "Atenas", "Valletta", "Madrid"]
MERGE (e2)-[:SERVE {protocolo: "Standard-Cloud"}]->(c);

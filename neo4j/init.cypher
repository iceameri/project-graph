// Country & Region
CREATE (kr:Country {code: "KR", name: "Korea"});
CREATE (jp:Country {code: "JP", name: "Japan"});

CREATE (sel:Region {code: "SEL", name: "Seoul"});
CREATE (tok:Region {code: "TYO", name: "Tokyo"});

CREATE (kr)-[:HAS_REGION]->(sel);
CREATE (jp)-[:HAS_REGION]->(tok);

// Airports
CREATE (icn:Airport {code: "ICN"});
CREATE (gmp:Airport {code: "GMP"});
CREATE (nrt:Airport {code: "NRT"});
CREATE (hnd:Airport {code: "HND"});

CREATE (sel)-[:HAS_AIRPORT]->(icn);
CREATE (sel)-[:HAS_AIRPORT]->(gmp);
CREATE (tok)-[:HAS_AIRPORT]->(nrt);
CREATE (tok)-[:HAS_AIRPORT]->(hnd);

// Flights
CREATE (icn)-[:FLIGHT {duration: 130, flight_no: "KE001"}]->(nrt);
CREATE (gmp)-[:FLIGHT {duration: 140, flight_no: "JL002"}]->(hnd);
CREATE (icn)-[:FLIGHT {duration: 60, flight_no: "IC003"}]->(gmp);
CREATE (gmp)-[:FLIGHT {duration: 120, flight_no: "GM004"}]->(nrt);

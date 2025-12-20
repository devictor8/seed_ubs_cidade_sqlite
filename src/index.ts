import { readCSV } from "./utils.js";
import { criarCidades } from "./cidades.js";
import {
  criarUnidadesDeSaude,
  juntarUnidadeDeSaudeComCidade,
} from "./unidadesDeSaude.js";

await criarCidades();

const records = await readCSV(
  "./src/assets/CNES _ EXTRATO DAS INSTALAÇÕES FÍSICAS 2.csv"
);

const uniqueRecords = records.reduce((acc, current) => {
  const exists = acc.find((item: any) => item.cnes === current.cnes);
  if (!exists) {
    acc.push(current);
  }
  return acc;
}, [] as any[]);

console.log(
  `Total de registros: ${records.length}, Únicos por CNES: ${uniqueRecords.length}`
);

const unidadesDeSaude = await juntarUnidadeDeSaudeComCidade(uniqueRecords);

await criarUnidadesDeSaude(unidadesDeSaude);

console.log("Foi tudo");

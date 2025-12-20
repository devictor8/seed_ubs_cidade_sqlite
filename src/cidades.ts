import { prisma } from "../prisma/prisma.js";
import dataCidade from "./assets/estados-cidades.json" with {type: "json"};

export async function criarCidades() {
  await dataCidade.estados.map(async (e) => {
    await prisma.estado.create({
      data: {
        nome: e.nome,
        UF: e.sigla,
        cidades: {
          create: e.cidades.map((c) => ({ nome: c })),
        },
      },
    });
  });

  console.log("Cidades e Estado Criados com sucesso.");
}

import { prisma } from "../prisma/prisma.js";

interface UnidadeDeSaude {
  nome: string;
  cnes: string;
  municipio: string;
  uf: string;
  idTipoMantenedora: number;
}

async function obterOuCriarTipoMantenedora(tipo: string): Promise<number> {
  let tipoMantenedora = await prisma.tipoMantenedora.findUnique({
    where: { tipo },
  });

  if (!tipoMantenedora) {
    tipoMantenedora = await prisma.tipoMantenedora.create({
      data: { tipo },
    });
  }

  return tipoMantenedora.id;
}

export async function juntarUnidadeDeSaudeComCidade(uniqueRecords: any) {
  const unidadesDeSaude: UnidadeDeSaude[] = [];

  for (const us of uniqueRecords) {
    const idTipoMantenedora = await obterOuCriarTipoMantenedora(
      us.natureza_juridica
    );

    unidadesDeSaude.push({
      nome: us.nome_fantasia,
      cnes: us.cnes,
      municipio: us.municipio_nome,
      uf: us.uf_sigla,
      idTipoMantenedora,
    });
  }

  return unidadesDeSaude;
}

export async function criarUnidadesDeSaude(unidadesDeSaude: UnidadeDeSaude[]) {
  await prisma.unidadeDeSaude.createMany({
    data: unidadesDeSaude,
  });

  console.log("Todas as unidades foram criadas");
}

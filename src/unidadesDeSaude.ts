import { prisma } from "../prisma/prisma.js";
import { normalizeText } from "./utils.js";

interface UnidadeDeSaude {
  nome: string;
  cnes: string;
  tipoMantenedora: string;
  cidadeId: number;
}

export async function juntarUnidadeDeSaudeComCidade(uniqueRecords: any) {
  const cidades = await prisma.cidade.findMany({
    include: {
      estado: true,
    },
  });

  const unidadesDeSaude: UnidadeDeSaude[] = [];

  uniqueRecords.map((us) => {
    const idCidade = cidades.find((cidade) => {
      if (
        us.municipio_nome === normalizeText(cidade.nome) &&
        us.uf_sigla === cidade.estado?.UF
      ) {
        return cidade;
      }
    });

    if (!idCidade) {
      console.log(
        `Cidade não encontrada para a unidade: ${us.nome_fantasia} (CNES: ${us.cnes}) - Município: ${us.municipio_nome}/${us.uf_sigla}`
      );
    } else {
      unidadesDeSaude.push({
        nome: us.nome_fantasia,
        cnes: us.cnes,
        tipoMantenedora: us.natureza_juridica,
        cidadeId: idCidade.id,
      });
    }
  });

  return unidadesDeSaude;
}

export async function criarUnidadesDeSaude(unidadesDeSaude: UnidadeDeSaude[]) {
  await prisma.unidadeDeSaude.createMany({
    data: unidadesDeSaude,
  });

  console.log("Todas as unidades foram criadas");
}

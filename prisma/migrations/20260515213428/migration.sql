/*
  Warnings:

  - You are about to drop the `cidade` table. If the table is not empty, all the data it contains will be lost.
  - You are about to drop the `estado` table. If the table is not empty, all the data it contains will be lost.

*/
-- DropIndex
DROP INDEX "estado_UF_key";

-- DropIndex
DROP INDEX "estado_nome_key";

-- DropTable
PRAGMA foreign_keys=off;
DROP TABLE "cidade";
PRAGMA foreign_keys=on;

-- DropTable
PRAGMA foreign_keys=off;
DROP TABLE "estado";
PRAGMA foreign_keys=on;

-- RedefineTables
PRAGMA defer_foreign_keys=ON;
PRAGMA foreign_keys=OFF;
CREATE TABLE "new_unidade_de_saude" (
    "id" INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
    "nome" TEXT NOT NULL,
    "cnes" TEXT NOT NULL,
    "municipio" TEXT,
    "uf" TEXT,
    "id_tipo_mantenedora" INTEGER NOT NULL,
    CONSTRAINT "unidade_de_saude_id_tipo_mantenedora_fkey" FOREIGN KEY ("id_tipo_mantenedora") REFERENCES "tipo_mantenedora" ("id") ON DELETE RESTRICT ON UPDATE CASCADE
);
INSERT INTO "new_unidade_de_saude" ("cnes", "id", "id_tipo_mantenedora", "municipio", "nome", "uf") SELECT "cnes", "id", "id_tipo_mantenedora", "municipio", "nome", "uf" FROM "unidade_de_saude";
DROP TABLE "unidade_de_saude";
ALTER TABLE "new_unidade_de_saude" RENAME TO "unidade_de_saude";
CREATE UNIQUE INDEX "unidade_de_saude_cnes_key" ON "unidade_de_saude"("cnes");
PRAGMA foreign_keys=ON;
PRAGMA defer_foreign_keys=OFF;

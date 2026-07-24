/*
  Warnings:

  - You are about to drop the column `id_cidade` on the `unidade_de_saude` table. All the data in the column will be lost.
  - You are about to drop the column `tipoMantenedora` on the `unidade_de_saude` table. All the data in the column will be lost.

*/
-- CreateTable
CREATE TABLE "tipo_mantenedora" (
    "id" INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
    "tipo" TEXT NOT NULL
);

-- RedefineTables
PRAGMA defer_foreign_keys=ON;
PRAGMA foreign_keys=OFF;
CREATE TABLE "new_unidade_de_saude" (
    "id" INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
    "nome" TEXT NOT NULL,
    "cnes" TEXT NOT NULL,
    "municipio" TEXT,
    "uf" TEXT,
    "id_tipo_mantenedora" INTEGER NOT NULL DEFAULT 1,
    CONSTRAINT "unidade_de_saude_id_tipo_mantenedora_fkey" FOREIGN KEY ("id_tipo_mantenedora") REFERENCES "tipo_mantenedora" ("id") ON DELETE RESTRICT ON UPDATE CASCADE
);
INSERT INTO "new_unidade_de_saude" ("cnes", "id", "nome") SELECT "cnes", "id", "nome" FROM "unidade_de_saude";
DROP TABLE "unidade_de_saude";
ALTER TABLE "new_unidade_de_saude" RENAME TO "unidade_de_saude";
CREATE UNIQUE INDEX "unidade_de_saude_cnes_key" ON "unidade_de_saude"("cnes");
PRAGMA foreign_keys=ON;
PRAGMA defer_foreign_keys=OFF;

-- CreateIndex
CREATE UNIQUE INDEX "tipo_mantenedora_tipo_key" ON "tipo_mantenedora"("tipo");

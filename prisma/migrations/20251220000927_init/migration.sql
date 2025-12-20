-- CreateTable
CREATE TABLE "unidade_de_saude" (
    "id" INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
    "nome" TEXT NOT NULL,
    "cnes" TEXT NOT NULL,
    "tipoMantenedora" TEXT NOT NULL,
    "id_cidade" INTEGER,
    CONSTRAINT "unidade_de_saude_id_cidade_fkey" FOREIGN KEY ("id_cidade") REFERENCES "cidade" ("id") ON DELETE SET NULL ON UPDATE CASCADE
);

-- CreateTable
CREATE TABLE "estado" (
    "id" INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
    "nome" TEXT NOT NULL,
    "UF" TEXT NOT NULL
);

-- CreateTable
CREATE TABLE "cidade" (
    "id" INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT,
    "nome" TEXT NOT NULL,
    "id_estado" INTEGER,
    CONSTRAINT "cidade_id_estado_fkey" FOREIGN KEY ("id_estado") REFERENCES "estado" ("id") ON DELETE SET NULL ON UPDATE CASCADE
);

-- CreateIndex
CREATE UNIQUE INDEX "unidade_de_saude_cnes_key" ON "unidade_de_saude"("cnes");

-- CreateIndex
CREATE UNIQUE INDEX "estado_nome_key" ON "estado"("nome");

-- CreateIndex
CREATE UNIQUE INDEX "estado_UF_key" ON "estado"("UF");

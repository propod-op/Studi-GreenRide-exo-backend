-- CreateEnum
CREATE TYPE "statut_trajet" AS ENUM ('OUVERT', 'COMPLET', 'ANNULE', 'TERMINE');

-- CreateEnum
CREATE TYPE "statut_reservation" AS ENUM ('CONFIRMEE', 'ANNULEE', 'EN_ATTENTE');

-- CreateTable
CREATE TABLE "conducteur" (
    "id" SERIAL NOT NULL,
    "nom" VARCHAR(100) NOT NULL,
    "prenom" VARCHAR(100) NOT NULL,
    "email" VARCHAR(100) NOT NULL,
    "telephone" TEXT,
    "date_inscription" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "note_moyenne" INTEGER NOT NULL,

    CONSTRAINT "conducteur_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "vehicule" (
    "id" SERIAL NOT NULL,
    "conducteur_id" INTEGER NOT NULL,
    "marque" VARCHAR(100) NOT NULL,
    "modele" VARCHAR(100) NOT NULL,
    "immatriculation" VARCHAR(7) NOT NULL,
    "nombre_places" INTEGER NOT NULL,
    "critair" INTEGER NOT NULL,

    CONSTRAINT "vehicule_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "Trajet" (
    "id" SERIAL NOT NULL,
    "conducteur_id" INTEGER NOT NULL,
    "vehicule_id" INTEGER NOT NULL,
    "villeDepart" VARCHAR(100) NOT NULL,
    "villeArrivee" VARCHAR(100) NOT NULL,
    "date_trajet" TIMESTAMP(3) NOT NULL,
    "heure_depart" TIMESTAMP(3) NOT NULL,
    "places_disponibles" INTEGER NOT NULL,
    "prix_par_place" DECIMAL(10,2) NOT NULL,
    "note_trajet_conducteur" INTEGER NOT NULL,
    "statut" "statut_trajet" NOT NULL DEFAULT 'OUVERT',

    CONSTRAINT "Trajet_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "reservation" (
    "id" SERIAL NOT NULL,
    "trajet_id" INTEGER NOT NULL,
    "passager_id" INTEGER NOT NULL,
    "dateReservation" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,
    "nombre_places_reservees" INTEGER NOT NULL,
    "statut" "statut_reservation" NOT NULL DEFAULT 'EN_ATTENTE',

    CONSTRAINT "reservation_pkey" PRIMARY KEY ("id")
);

-- CreateTable
CREATE TABLE "passager" (
    "id" SERIAL NOT NULL,
    "nom" VARCHAR(100) NOT NULL,
    "prenom" VARCHAR(100) NOT NULL,
    "email" VARCHAR(100) NOT NULL,
    "telephone" TEXT,
    "date_inscription" TIMESTAMP(3) NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT "passager_pkey" PRIMARY KEY ("id")
);

-- CreateIndex
CREATE UNIQUE INDEX "conducteur_email_key" ON "conducteur"("email");

-- CreateIndex
CREATE UNIQUE INDEX "passager_email_key" ON "passager"("email");

-- AddForeignKey
ALTER TABLE "vehicule" ADD CONSTRAINT "vehicule_conducteur_id_fkey" FOREIGN KEY ("conducteur_id") REFERENCES "conducteur"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Trajet" ADD CONSTRAINT "Trajet_vehicule_id_fkey" FOREIGN KEY ("vehicule_id") REFERENCES "vehicule"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "Trajet" ADD CONSTRAINT "Trajet_conducteur_id_fkey" FOREIGN KEY ("conducteur_id") REFERENCES "conducteur"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "reservation" ADD CONSTRAINT "reservation_trajet_id_fkey" FOREIGN KEY ("trajet_id") REFERENCES "Trajet"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "reservation" ADD CONSTRAINT "reservation_passager_id_fkey" FOREIGN KEY ("passager_id") REFERENCES "passager"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

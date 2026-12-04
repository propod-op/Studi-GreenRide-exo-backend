/*
  Warnings:

  - You are about to drop the `Trajet` table. If the table is not empty, all the data it contains will be lost.

*/
-- DropForeignKey
ALTER TABLE "Trajet" DROP CONSTRAINT "Trajet_conducteur_id_fkey";

-- DropForeignKey
ALTER TABLE "Trajet" DROP CONSTRAINT "Trajet_vehicule_id_fkey";

-- DropForeignKey
ALTER TABLE "reservation" DROP CONSTRAINT "reservation_trajet_id_fkey";

-- DropTable
DROP TABLE "Trajet";

-- CreateTable
CREATE TABLE "trajet" (
    "id" SERIAL NOT NULL,
    "conducteur_id" INTEGER NOT NULL,
    "vehicule_id" INTEGER NOT NULL,
    "villeDepart" VARCHAR(100) NOT NULL,
    "villeArrivee" VARCHAR(100) NOT NULL,
    "date_trajet" TIMESTAMP(3) NOT NULL,
    "heure_depart" TIMESTAMP(3) NOT NULL,
    "places_disponibles" INTEGER NOT NULL,
    "prix_par_place" DECIMAL(10,2) NOT NULL,
    "statut" "statut_trajet" NOT NULL DEFAULT 'OUVERT',

    CONSTRAINT "trajet_pkey" PRIMARY KEY ("id")
);

-- AddForeignKey
ALTER TABLE "trajet" ADD CONSTRAINT "trajet_vehicule_id_fkey" FOREIGN KEY ("vehicule_id") REFERENCES "vehicule"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "trajet" ADD CONSTRAINT "trajet_conducteur_id_fkey" FOREIGN KEY ("conducteur_id") REFERENCES "conducteur"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

-- AddForeignKey
ALTER TABLE "reservation" ADD CONSTRAINT "reservation_trajet_id_fkey" FOREIGN KEY ("trajet_id") REFERENCES "trajet"("id") ON DELETE RESTRICT ON UPDATE CASCADE;

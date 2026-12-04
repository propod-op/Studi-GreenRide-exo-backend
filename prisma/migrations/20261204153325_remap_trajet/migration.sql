/*
  Warnings:

  - You are about to drop the column `villeArrivee` on the `trajet` table. All the data in the column will be lost.
  - You are about to drop the column `villeDepart` on the `trajet` table. All the data in the column will be lost.
  - Added the required column `ville_arrivee` to the `trajet` table without a default value. This is not possible if the table is not empty.
  - Added the required column `ville_depart` to the `trajet` table without a default value. This is not possible if the table is not empty.

*/
-- AlterTable
ALTER TABLE "trajet" DROP COLUMN "villeArrivee",
DROP COLUMN "villeDepart",
ADD COLUMN     "ville_arrivee" VARCHAR(100) NOT NULL,
ADD COLUMN     "ville_depart" VARCHAR(100) NOT NULL;

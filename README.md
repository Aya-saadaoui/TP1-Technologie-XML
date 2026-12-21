# TP1 - Technologie XML

Travail réalisé avec Oxygen XML Editor : DTD, schémas XSD, feuilles de style XSLT et SVG.

## Partie 1 : Biblio
Structure : biblio → étudiant+ → livre+

Résultat de la transformation XSLT (liste des emprunts) :

![Résultat Biblio](captures/biblio-result.png)

## Partie 2 : Opérateur Télécom
Structure : operateur → client+ → abonnement+ → facture+

Résultat de la transformation XSLT (clients, abonnements et totaux) :

![Résultat Opérateur](captures/operateur-result.png)

## Partie 3 : Relevé de comptes
Structure : releve → dateReleve, solde, operations → operation*

Schéma XML :

![Schéma XSD Relevé](captures/releve-schema.png)

Toutes les opérations avec les totaux de débit et de crédit :

![Toutes les opérations](captures/releve-result.png)

Opérations de type CREDIT uniquement :

![Opérations de crédit](captures/credit-result.png)

## Partie 4 : Météo
Structure : meteo → mesure+ → ville+

Schéma XML :

![Schéma XSD Météo](captures/meteo-schema.png)

Résultat HTML (températures, moyenne, maximum, minimum et nombre de villes) :

![Tableau Météo](captures/meteo-table.png)

Histogramme SVG animé :

![Histogramme SVG animé](captures/meteo-graph.png)

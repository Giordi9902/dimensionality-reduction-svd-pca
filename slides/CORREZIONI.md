# Correzioni alle slide

Le slide sono quelle presentate all'esame il 15 maggio 2025. Gli script della repo sono stati corretti in seguito: qui sono elencati i punti in cui il PDF è impreciso, con la versione giusta.

| Slide | Nel PDF | Correzione |
|---|---|---|
| 7 | La SVD è «una decomposizione matriciale unica» | Sono unici i valori singolari. I vettori singolari associati a valori distinti e non nulli sono determinati a meno del segno (di un fattore di modulo 1 nel caso complesso) |
| 12, 14 | Nella SVD i campioni sono le colonne di X, nella PCA sono le righe | Con i campioni per riga le componenti principali sono le colonne di V. Con i campioni per colonna, come in `pca_random.m`, sono le colonne di U |
| 13 | La diagonalizzazione crea problemi con matrici vicine alla singolarità o rettangolari | La matrice di covarianza è simmetrica e semidefinita positiva, quindi si diagonalizza sempre. Conviene la SVD di B perché calcolare B\*B fa perdere precisione sui valori singolari piccoli e, con molte variabili, produce una matrice molto grande |
| 15 | Con 1/n si ottiene una stima imparziale della covarianza | La stima non distorta divide per n − 1 |
| 16 | La matrice V di `pca` è equivalente a quella di `svd` | Vale se a `svd` si passano i dati centrati, e a meno del segno delle colonne |
| 18 | I valori singolari sono simili alla varianza della nuvola | 2 e 0,5 sono le deviazioni standard. Le varianze sono 4 e 0,25 |
| 19 | U = [0,4998 −0,8662; −0,8662 0,4998] | C'è un errore di segno: le due colonne non sono ortogonali. Lo script stampa la matrice corretta, uguale a R a meno del segno delle colonne |
| 21 | La prima componente si disegna con `S(2,1)` | `S(2,1)` vale zero: serve `S(1,1)` |
| 21 | Le ellissi rosse sono intervalli di confidenza | Sono le ellissi a 1, 2 e 3 deviazioni standard. In due dimensioni contengono circa il 39%, l'86% e il 99% dei punti |
| 23, 25 | Le variabili sono geni e i dati descrivono l'espressione genica | Sono intensità di uno spettro di massa misurate su campioni di siero |
| 24, 25, 26 | La SVD si applica direttamente a `obs` | Per la PCA i dati vanno prima centrati. Senza centratura il primo vettore singolare coincide quasi con la media dei campioni |
| 25, 26 | La varianza cumulativa è `cumsum(diag(S))/sum(diag(S))` | La varianza è proporzionale ai quadrati: `cumsum(diag(S).^2)/sum(diag(S).^2)` |

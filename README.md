# Singular Value Decomposition e Principal Component Analysis

## Una breve rassegna sulle tecniche di riduzione dimensionale

### 📖 Descrizione

Questo progetto è una rassegna teorico-pratica su Singular Value Decomposition (SVD) e Principal Component Analysis (PCA), due delle tecniche più utilizzate per la riduzione della dimensionalità nei dataset ad alta dimensione.

Il lavoro è stato presentato come progetto d'esame durante il corso di Analisi Numerica presso l'Università degli Studi di Napoli Federico II ed è corredato da esempi implementativi in Matlab.

### 📂 Contenuti principali

🔹 Riduzione della dimensionalità e la "maledizione della dimensionalità"

🔹 Singular Value Decomposition (SVD): definizione, proprietà e interpretazione geometrica

🔹 Principal Component Analysis (PCA): matrice di covarianza, diagonalizzazione e connessione con la SVD

🔹 Due esempi applicativi: una nuvola di dati gaussiani e il dataset Ovarian Cancer (spettrometria di massa)

### 🧑‍💻 Requisiti

Matlab, oppure Octave 7 o successivo per i file `.m`. I live script (`.mlx`) si aprono solo con Matlab.

Gli script si eseguono dalla cartella `scripts`, dove si trova anche il dataset.

### 📜 Esempi inclusi

* `pca_random.m` applica la PCA a una nuvola di dati gaussiani e confronta il risultato con i parametri usati per generarla.
* `OvarianCancer.m` esegue la PCA del dataset `ovariancancer` tramite SVD.
* `random_points_pca.mlx` e `ovarian_cancer_live_script.mlx` sono le versioni commentate, in forma di live script.

## 📐 Dalla SVD alla PCA

Con un campione per riga, si sottrae a ogni colonna di X la sua media e si ottiene la matrice centrata B. Dalla sua decomposizione B = UΣVᵀ si ricavano:

* le componenti principali, cioè le colonne di V;
* la varianza lungo la componente i, uguale a σᵢ²/(n − 1);
* le coordinate dei campioni rispetto alle componenti, cioè BV.

La quota di varianza spiegata si calcola quindi con i quadrati dei valori singolari.

## 📈 Risultati

### Dati gaussiani

La nuvola contiene 10000 punti, ha centro (2, 1) ed è ruotata di π/3. La PCA ritrova le deviazioni standard e la rotazione usate per generarla:

| | σ₁ | σ₂ |
|---|---|---|
| Valori usati | 2 | 0,5 |
| Stima con la SVD | 2,026 | 0,501 |

Le stime sono state ottenute con Octave: in Matlab il generatore casuale è diverso e cambiano i decimali. Le colonne di U coincidono quasi con quelle della matrice di rotazione, a meno del segno.

![Nuvola di punti con le componenti principali](figures/pca_random.png)

Le ellissi rosse sono a 1, 2 e 3 deviazioni standard dal centro.

### Ovarian Cancer

Il dataset contiene 216 campioni (121 Cancer, 95 Normal), ognuno descritto da 4000 intensità dello spettro di massa.

| Varianza spiegata | Componenti necessarie |
|---|---|
| 90% | 4 |
| 95% | 7 |
| 99% | 27 |

![Valori singolari e varianza spiegata](figures/ovarian_varianza.png)

Le prime tre componenti spiegano l'89,4% della varianza. Nella rappresentazione 3D i due gruppi si separano solo in parte: la PCA non usa le etichette e cerca la varianza massima, che può non coincidere con la direzione che distingue i gruppi.

![Campioni nelle prime tre componenti principali](figures/ovarian_3d.png)

## 📌 Struttura della repo

```
├── README.md
├── figures/                          figure prodotte dagli script
├── scripts/
│   ├── OvarianCancer.m
│   ├── ovarian_cancer_live_script.mlx
│   ├── ovariancancer.mat
│   ├── pca_random.m
│   └── random_points_pca.mlx
└── slides/
    ├── CORREZIONI.md                 correzioni alle slide
    └── Presentazione_Di_Fusco_Giorgio.pdf
```

## 📚 Dataset

`ovariancancer.mat` è uno dei [dataset di esempio di MathWorks](https://www.mathworks.com/help/stats/sample-data-sets.html), che rimanda a due studi:

* T. P. Conrads et al., *High-Resolution Serum Proteomic Features for Ovarian Cancer Detection*, Endocrine-Related Cancer 11, 2004, pp. 163–178.
* E. F. Petricoin et al., *Use of Proteomic Patterns in Serum to Identify Ovarian Cancer*, The Lancet 359, 2002, pp. 572–577.

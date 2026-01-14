# CodeBook — Getting and Cleaning Data Course Project (UCI HAR)

## Data source
Human Activity Recognition Using Smartphones (UCI HAR Dataset)  
Source: http://archive.ics.uci.edu/ml/datasets/Human+Activity+Recognition+Using+Smartphones  
Download used in this project: https://d396qusza40orc.cloudfront.net/getdata%2Fprojectfiles%2FUCI%20HAR%20Dataset.zip

## Raw files used
- `features.txt` : liste des variables (561 features)
- `activity_labels.txt` : correspondance entre ID activité (1–6) et nom activité
- `train/X_train.txt` : mesures (train)
- `train/y_train.txt` : activités (train)
- `train/subject_train.txt` : sujets (train)
- `test/X_test.txt` : mesures (test)
- `test/y_test.txt` : activités (test)
- `test/subject_test.txt` : sujets (test)

## Variables in the tidy datasets
### Identifiers
- `subject` : identifiant du participant (entier de 1 à 30)
- `activity` : activité réalisée (valeurs possibles)  
  - WALKING  
  - WALKING_UPSTAIRS  
  - WALKING_DOWNSTAIRS  
  - SITTING  
  - STANDING  
  - LAYING  

### Measurements
Les autres colonnes sont des mesures numériques issues des capteurs (accéléromètre/gyroscope),
et correspondent uniquement aux variables contenant **mean()** ou **std()** dans `features.txt`.

## Data cleaning and transformations performed (run_analysis.R)
1. Téléchargement et décompression du dataset si nécessaire.
2. Lecture des fichiers train et test, puis attribution des noms de variables à partir de `features.txt`.
3. Fusion des ensembles train et test (concaténation des lignes).
4. Extraction des colonnes correspondant uniquement à `mean()` et `std()` (exclusion de `meanFreq()`).
5. Ajout de noms d’activités descriptifs en utilisant `activity_labels.txt`.
6. Nettoyage des noms de variables pour les rendre plus descriptifs :
   - suppression des parenthèses `()`
   - remplacement de `-` par `_`
   - `t` -> `Time_` et `f` -> `Freq_`
   - `Acc` -> `Accelerometer`, `Gyro` -> `Gyroscope`, `Mag` -> `Magnitude`
   - correction de `BodyBody` -> `Body`
7. Création d’un deuxième dataset indépendant (`tidy_data_avg.txt`) contenant la **moyenne** de chaque variable
   pour chaque combinaison `subject` × `activity`.

## Output files
- `tidy_data.txt` : dataset tidy contenant `subject`, `activity`, et les mesures mean/std
- `tidy_data_avg.txt` : dataset tidy résumé contenant la moyenne de chaque variable par `subject` et `activity`

## Units
Les mesures proviennent de signaux de capteurs smartphone et sont des variables dérivées/normalisées
telles que fournies dans le dataset original (voir la documentation UCI HAR pour les détails).
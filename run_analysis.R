library(data.table)

# 1) Download + unzip si besoin
url <- "https://d396qusza40orc.cloudfront.net/getdata%2Fprojectfiles%2FUCI%20HAR%20Dataset.zip"
zipfile <- "UCI_HAR_Dataset.zip"
folder <- "UCI HAR Dataset"

if (!dir.exists(folder)) {
  if (!file.exists(zipfile)) download.file(url, zipfile, mode = "wb")
  unzip(zipfile)
}

p <- function(...) file.path(folder, ...)

# 2) Lire features + activity labels
features <- fread(p("features.txt"), header = FALSE)
activity_labels <- fread(p("activity_labels.txt"), header = FALSE)
setnames(features, c("id","feature"))
setnames(activity_labels, c("activity_id","activity"))

# 3) Lire train
X_train <- fread(p("train","X_train.txt"))
y_train <- fread(p("train","y_train.txt"))
sub_train <- fread(p("train","subject_train.txt"))

# 4) Lire test
X_test <- fread(p("test","X_test.txt"))
y_test <- fread(p("test","y_test.txt"))
sub_test <- fread(p("test","subject_test.txt"))

# 5) Noms des colonnes
setnames(X_train, features$feature)
setnames(X_test,  features$feature)
setnames(y_train, "activity_id")
setnames(y_test,  "activity_id")
setnames(sub_train, "subject")
setnames(sub_test,  "subject")

# 6) Fusion train + test
train <- cbind(sub_train, y_train, X_train)
test  <- cbind(sub_test,  y_test,  X_test)
all_data <- rbind(train, test)

# 7) Extraire mean() et std() seulement (pas meanFreq)
vars <- grep("mean\\(\\)|std\\(\\)", names(all_data), value = TRUE)
keep <- c("subject","activity_id", vars)
tidy1 <- all_data[, ..keep]

# 8) Remplacer activité par label descriptif
tidy1 <- merge(tidy1, activity_labels, by="activity_id", all.x=TRUE)
setcolorder(tidy1, c("subject","activity", vars))
tidy1[, activity_id := NULL]

# 9) Nettoyer les noms de variables
clean <- names(tidy1)
clean <- gsub("\\(\\)", "", clean)
clean <- gsub("-", "_", clean)
clean <- gsub("^t", "Time_", clean)
clean <- gsub("^f", "Freq_", clean)
clean <- gsub("Acc", "Accelerometer", clean)
clean <- gsub("Gyro", "Gyroscope", clean)
clean <- gsub("Mag", "Magnitude", clean)
clean <- gsub("BodyBody", "Body", clean)
names(tidy1) <- clean

# 10) Dataset 2 : moyenne par subject + activity
tidy2 <- tidy1[, lapply(.SD, mean), by=.(subject, activity)]

# 11) Export
fwrite(tidy1, "tidy_data.txt", sep="\t")
fwrite(tidy2, "tidy_data_avg.txt", sep="\t")
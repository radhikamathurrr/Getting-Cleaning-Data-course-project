## bank of important tables read through this code
xtrain <- read.table("./UCI HAR Dataset/train/X_train.txt")
xtest <- read.table("./UCI HAR Dataset/test/X_test.txt")
ytrain <- read.table("./UCI HAR Dataset/train/y_train.txt")
ytest <- read.table("./UCI HAR Dataset/test/y_test.txt")
subjecttrain <- read.table("./UCI HAR Dataset/train/subject_train.txt" )
subjecttest <- read.table("./UCI HAR Dataset/test/subject_test.txt" )
activitylabels <- read.table("./UCI HAR Dataset/activity_labels.txt" )
features <- read.table("./UCI HAR Dataset/features.txt")

## merge training & test sets 
X <- rbind(xtrain, xtest)

## extract only the measurements on the mean and standard deviation for each measurement
colnames(X) <- c(as.character(features[,2]))
 Mean<-grep("mean()",colnames(X))
SD<-grep("std()",colnames(X))
MeanSD<- X[,c(Mean,SD)]
MeanSD

## use descriptive activity names to name the activities in the data set

Y <- rbind(ytrain, ytest)
active <- cbind(Y, MeanSD)
colnames(active)[1] <- "Activity"

## appropriately label the data set with descriptive variable names
activitylabels[,2] <- as.character(activitylabels[,2])
for(i in 1:length(active[,1])){
  active[i,1]<- activitylabels[active[i,1],2]
}

## create a second, independent tidy data set with the average of each variable
## for each activity and each subject

subject <- rbind(subjecttrain, subjecttest)
all <- cbind(subject, active)
final_data <- aggregate( x = all[, -(1:2)], by = list(subject = all[[1]], activity = all[[2]]),
              FUN = mean)

print(final_data)

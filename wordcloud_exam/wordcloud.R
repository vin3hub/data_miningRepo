library(tm)
library(SnowballC)
library(wordcloud)
library(RColorBrewer)

setwd("C:/dataminingRepository/wordcloud_exam")

feedback <- readLines("feedback.txt.txt", warn = FALSE)

feedback <- feedback[nchar(feedback) > 0]

feedback <- iconv(feedback, from = "latin1", to = "UTF-8")

corpus <- Corpus(VectorSource(feedback))

corpus <- tm_map(corpus, content_transformer(tolower))
corpus <- tm_map(corpus, removeNumbers)
corpus <- tm_map(corpus, removePunctuation)
corpus <- tm_map(corpus, removeWords, stopwords("english"))
corpus <- tm_map(corpus, stripWhitespace)
corpus <- tm_map(corpus, stemDocument)

corpus <- corpus[sapply(corpus, function(x) nchar(as.character(x)) > 0)]

tdm <- TermDocumentMatrix(corpus)
m <- as.matrix(tdm)

freq <- sort(rowSums(m), decreasing = TRUE)
freq_df <- data.frame(word = names(freq), freq = freq)

## Top 10 words
print(head(freq_df, 10))

png("wordcloud_exam.png", width = 800, height = 600)
wordcloud(
  words = freq_df$word,
  freq = freq_df$freq,
  min.freq = 2,
  max.words = 1000,
  random.order = FALSE,
  colors = brewer.pal(8, "Dark2")
)
dev.off()

clean_unicode <- function(x) {
  x <- gsub("[\uFFFD\u00A0\u0080-\u00BF]", " ", x)
  x <- gsub("[^[:alnum:] ]", " ", x)              
  x <- gsub("\\s+", " ", x)
  trimws(x)
}

corpus <- tm_map(corpus, content_transformer(clean_unicode))

tdm <- TermDocumentMatrix(corpus)
m   <- as.matrix(tdm)
freq <- sort(rowSums(m), decreasing = TRUE)
freq_df <- data.frame(word = names(freq), freq = freq)


rare_df <- subset(freq_df, freq == 1)
rare_df <- tail(rare_df, 5)
png("wordcloud_rare.png", width = 800, height = 600)
wordcloud(
  words = rare_df$word,
  freq = rare_df$freq,
  min.freq = 1,
  max.words = 5,
  random.order = FALSE,
  colors = brewer.pal(8, "Dark2")
)
dev.off()

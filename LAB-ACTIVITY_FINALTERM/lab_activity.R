library(arules)
library(arulesViz)

#1.load (built-in Groceries dataset)
data("Groceries")

cat("Number of transactions:", length(Groceries), "\n")
cat("Number of unique items:", length(itemLabels(Groceries)), "\n")
# Inspect the first 5 transactions
inspect(head(Groceries, 5))

#Preprocess the data and convert it into transactions format.
#2.Apply the Apriori algorithm to find frequent itemsets and association rules

rules <- apriori(Groceries, parameter = list(supp = 0.001, conf = 0.8, maxlen = 10))

summary(rules)

#3.Analyze and interpret the rules
rules_sorted <- sort(rules, by = "lift", decreasing = TRUE)

cat("\n--- Top 10 Rules by Lift ---\n")
inspect(head(rules_sorted, n = 10))

milk_rules <- subset(rules_sorted, subset = rhs %in% "whole milk")

cat("\n--- Rules Predicting 'whole milk' ---\n")
inspect(head(milk_rules, n = 5))


#4.Visualize the results using different methods .
#Scatterplot
plot(rules, method = "scatterplot", measure = c("support", "confidence"), shading = "lift", jitter = 0)

#Network Graph
top20_rules <- head(rules_sorted, n = 20)
plot(top20_rules, method = "graph")

grade = readline(prompt = "Enter Grade: ")
finalGrade = switch (toupper(grade) ,
                 "A" = "Exellent",
                 "B" = "Good",
                 "C" = "Fair",
                 "D" = "Poor",
                 "F" = "Failed",
                 "Invalid Grade")

print(finalGrade)
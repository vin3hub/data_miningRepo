grade = readline(prompt = " Enter Score: ")
grade = as.integer(grade)

if (grade >= 90 & grade <= 100){
  print("Grade A")
} else if (grade >= 80 & grade < 90){
    print("Grade B")
} else if (grade >= 70 & grade < 80){
    print("Grade C")
} else if (grade >= 60 & grade < 70){
    print("Grade D")
} else if (grade < 60){
    print("Grade F")
} else {
  print ("Invalid")
}


Ope = readline(prompt = "Enter Operation: ")
num1= 10
num2= 5
result = switch (Ope ,
                     "1" = num1+num2,
                     "2" = num1-num2,
                     "3" = num1*num2,
                     "4" = num1/num2,
                     
                     "Invalid Operation")

print(result)
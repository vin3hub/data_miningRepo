temp = readline(prompt = " Enter Temperature: ")
temp = as.integer(temp)

if (temp >= 30 ){
  print("Hot")
} else if (temp >= 20 & temp <= 29){
  print("Warm")
} else if (temp < 20){
  print("Cold")
} else {
  print ("Invalid")
}


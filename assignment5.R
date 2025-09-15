v = scan ("Enter Number", what = numeric(), nmax = 3 )

if(all(v>50)){
  print("All numbers are above 50")
} else if (any(v>50)) {
  print("Some numbers are above 50")
} else {
  print("None are above 50")
}


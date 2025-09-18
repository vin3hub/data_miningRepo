signal = readline(prompt = "Color of the traffic light: ")
result = switch (signal,
  "red" = "Stop",
  "yellow" = "Ready",
  "green" = "Go",
  "Invalid Signal")

print(result)
local https = require("ssl.https")
text = https.request("https://adventofcode.com/2026/day/1/input")
print(text)


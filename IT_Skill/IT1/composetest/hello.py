from flask import Flask
from markupsafe import escape
import getWeather

app = Flask(__name__)

@app.route("/")
def hello_world():
    return "<p>hello world of flask!</p>"

@app.route("/apple")
def apple():
    return "<p>I have an apple.</p>"

@app.route("/<name>")
def hello(name):
    out = f"""<html><head><link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Mochiy+Pop+One&display=swap" rel="stylesheet">
<link rel="stylesheet" type="text/css" href="style.css" />
  </head><body><h1 class=example5>{getWeather.getWeather(name)}</h1></body>"""
    return out

@app.route("/style.css")
def style():
    style = """body { font-family: "Mochiy Pop One", sans-serif;
  font-weight: 400;
  font-style: normal; 
}
.example5{
    animation: 5s example5 linear infinite;
    font-size: 300%
}
@keyframes example5{
    0%{color: #e60000}
    14%{color: #f39800}
    28%{color: #fff100}
    42%{color: #009944}
    56%{color: #0068b7}
    70%{color: #1d2088}
    85%{color: #920783}
    100%{color: #e60000}
}"""
    return style
from flask import Flask

app = Flask(__name__)

@app.route("/")
def hello_world():
    return "<p>hello world of flask!</p>"

@app.route("/apple")
def apple():
    return "<p>I have an apple.</p>"

from flask import Flask

app = Flask(__name__)

@app.route('/')
def hola():
    return 'Hola soy una app con Flask'

if __name__ == '__main__':
    app.run(debug= True)

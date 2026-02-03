from flask import Flask

# On crée l'application Flask
app = Flask(__name__)

# On initialise un compteur de visites
visit_count = 0

# On définit la route principale de l'application
@app.route('/')
def hello():
    global visit_count
    visit_count += 1
    return f"<h1>Bonjour !</h1><p>Cette page a été vue {visit_count} fois.</p>"

if __name__ == "__main__":
    app.run(host='0.0.0.0')
from flask import Flask, render_template, request, redirect, url_for, session, jsonify
from flask_mysqldb import MySQL
import bcrypt
import os

app = Flask(__name__)
app.secret_key = os.environ.get('SECRET_KEY', 'shopvault-secret-2024')

# MySQL Configuration
app.config['MYSQL_HOST'] = os.environ.get('MYSQL_HOST', 'db')
app.config['MYSQL_USER'] = os.environ.get('MYSQL_USER', 'shopvault_user')
app.config['MYSQL_PASSWORD'] = os.environ.get('MYSQL_PASSWORD', 'shopvault_pass')
app.config['MYSQL_DB'] = os.environ.get('MYSQL_DB', 'shopvault')
app.config['MYSQL_CURSORCLASS'] = 'DictCursor'

mysql = MySQL(app)


def login_required(f):
    from functools import wraps
    @wraps(f)
    def decorated(*args, **kwargs):
        if 'user_id' not in session:
            return redirect(url_for('login'))
        return f(*args, **kwargs)
    return decorated


@app.route('/')
def index():
    if 'user_id' in session:
        return redirect(url_for('search'))
    return redirect(url_for('login'))


@app.route('/signup', methods=['GET', 'POST'])
def signup():
    error = None
    if request.method == 'POST':
        username = request.form.get('username', '').strip()
        email    = request.form.get('email', '').strip()
        password = request.form.get('password', '')

        if not username or not email or not password:
            error = 'All fields are required.'
        elif len(password) < 6:
            error = 'Password must be at least 6 characters.'
        else:
            cur = mysql.connection.cursor()
            cur.execute('SELECT id FROM users WHERE email = %s OR username = %s', (email, username))
            existing = cur.fetchone()
            if existing:
                error = 'An account with that email or username already exists.'
            else:
                hashed = bcrypt.hashpw(password.encode('utf-8'), bcrypt.gensalt())
                cur.execute(
                    'INSERT INTO users (username, email, password_hash) VALUES (%s, %s, %s)',
                    (username, email, hashed.decode('utf-8'))
                )
                mysql.connection.commit()
                cur.close()
                return redirect(url_for('login', registered='1'))
            cur.close()

    return render_template('signup.html', error=error)


@app.route('/login', methods=['GET', 'POST'])
def login():
    error = None
    registered = request.args.get('registered')
    if request.method == 'POST':
        email    = request.form.get('email', '').strip()
        password = request.form.get('password', '')

        if not email or not password:
            error = 'Email and password are required.'
        else:
            cur = mysql.connection.cursor()
            cur.execute('SELECT * FROM users WHERE email = %s', (email,))
            user = cur.fetchone()
            cur.close()

            if user and bcrypt.checkpw(password.encode('utf-8'), user['password_hash'].encode('utf-8')):
                session['user_id']  = user['id']
                session['username'] = user['username']
                return redirect(url_for('search'))
            else:
                error = 'Invalid email or password.'

    return render_template('login.html', error=error, registered=registered)


@app.route('/logout')
def logout():
    session.clear()
    return redirect(url_for('login'))


@app.route('/search')
@login_required
def search():
    return render_template('search.html', username=session.get('username'))


@app.route('/api/products')
@login_required
def api_products():
    query = request.args.get('q', '').strip()
    cur = mysql.connection.cursor()
    if query:
        like = f'%{query}%'
        cur.execute(
            'SELECT id, name, description FROM products '
            'WHERE name LIKE %s OR description LIKE %s '
            'ORDER BY name LIMIT 50',
            (like, like)
        )
    else:
        cur.execute('SELECT id, name, description FROM products ORDER BY name LIMIT 50')
    products = cur.fetchall()
    cur.close()
    return jsonify(products)


if __name__ == '__main__':
    app.run(host='0.0.0.0', port=5000, debug=False)
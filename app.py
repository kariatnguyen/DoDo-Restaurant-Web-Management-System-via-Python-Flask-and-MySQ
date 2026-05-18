from flask import Flask, render_template
import os

app = Flask(__name__)

# =========================================================
# AUTH
# =========================================================
@app.route('/')
@app.route('/login')
def login():
    return render_template('login.html')


# =========================================================
# ADMIN ROUTES
# =========================================================
@app.route('/admin')
@app.route('/admin/dashboard')
def admin_dashboard():
    return render_template('admin/index.html')


@app.route('/admin/menu')
def admin_menu():
    return render_template('admin/menu.html')


@app.route('/admin/staff')
def admin_staff():
    return render_template('admin/staff.html')


@app.route('/admin/table-management')
def admin_table_management():
    return render_template('admin/table_management.html')


@app.route('/admin/warehouse')
def admin_warehouse():
    return render_template('admin/warehouse.html')


# =========================================================
# KITCHEN ROUTES
# =========================================================
@app.route('/kitchen')
@app.route('/kitchen/dashboard')
def kitchen_dashboard():
    return render_template('kitchen/index.html')


# =========================================================
# STAFF ROUTES
# =========================================================
@app.route('/staff')
@app.route('/staff/dashboard')
def staff_dashboard():
    return render_template('staff/index.html')


# =========================================================
# USER ROUTES
# =========================================================
@app.route('/user')
@app.route('/user/dashboard')
def user_dashboard():
    return render_template('user/index.html')


# =========================================================
# ERROR HANDLER
# =========================================================
@app.errorhandler(404)
def not_found(error):
    return "<h1>404 - Page Not Found</h1>", 404


# =========================================================
# RUN APP
# =========================================================
if __name__ == '__main__':
    app.run(
        host='0.0.0.0',
        port = int(os.environ.get("PORT", 5000)),
        debug=True
    )

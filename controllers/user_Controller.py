from flask import render_template, request, redirect, url_for, session, jsonify, flash
from functools import wraps
from . import user_bp
from models.connectMySql import MySQLConnection # Import lớp MySQLConnection để kết nối cơ sở dữ liệu database mẫu ở file db_restaurantManagementSoftware.sql
import datetime
import base64
import smtplib
from email.mime.text import MIMEText
import datetime

#kiển tra xem khách đã nhập mã bàn chưa
#codeTable_user định nghĩa mã bàn của khách hàng, nếu chưa có thì sẽ yêu cầu khách hàng nhập mã bàn trước khi tiếp tục
#trong trường hợp khách hàng muốn đổi bàn thì sẽ được cấp codeTable_user mới và được chỉ định đến bàn mới
def codeTable_required(f):
    @wraps(f)
    def decorated_function(*args, **kwargs):
        if 'codeTable_user' not in session:
            flash('Vui lòng nhập mã bàn trước khi tiếp tục.', 'warning')
            return redirect(url_for('user_bp.enter_code_table'))
        return f(*args, **kwargs)
    return decorated_function

#Giao diện nhập mã bàn cho khách hàng (mặc định)
#nếu khách hàng đã nhập mã bàn rồi thì sẽ được chuyển đến trang menu
@user_bp.route('/enter_code_table', methods=['GET', 'POST'])
def enter_code_table():
    if request.method == 'POST':
        code_table = request.form.get('code_table')
        if code_table:
            session['codeTable_user'] = code_table
            
            flash('Mã bàn đã được lưu. Bạn có thể tiếp tục đặt món.', 'success')
            return redirect(url_for('user_bp.menu'))
        else:
            flash('Vui lòng nhập mã bàn.', 'danger')
    return render_template('user/enter_code_table.html')



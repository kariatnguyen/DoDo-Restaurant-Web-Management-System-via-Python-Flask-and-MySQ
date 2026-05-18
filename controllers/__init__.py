from flask import Blueprint

# Khai báo các Blueprint
user_bp = Blueprint('user', __name__, url_prefix='/')
staff_bp = Blueprint('staff', __name__, url_prefix='/staff')
kitchen_bp = Blueprint('kitchen', __name__, url_prefix='/kitchen')
admin_bp = Blueprint('admin', __name__, url_prefix='/admin')

# Import các route từ các controller
from . import admin_Controller
from . import user_Controller
from . import kitchen_Controller
from . import staff_Controller



from . import db
from datetime import datetime

class Borrow(db.Model):
    __tablename__ = 'borrow'
    borrow_id = db.Column(db.Integer, primary_key=True)
    user_id = db.Column(db.Integer, nullable=False)
    book_id = db.Column(db.Integer, nullable=False)
    borrow_date = db.Column(db.Date, nullable=False, default=datetime.now())
    due_date = db.Column(db.Date, nullable=False, default=datetime.now())
    
    
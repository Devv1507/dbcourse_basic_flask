from . import db
from datetime import datetime

class Book(db.Model):
    __tablename__ = 'book'
    book_id = db.Column(db.Integer, primary_key=True)
    book_name = db.Column(db.String(100), nullable=False)
    book_publish_year = db.Column(db.Integer, nullable=False)
    updated_at = db.Column(db.Date, nullable=False, default=datetime.now())
    book_avalaible = db.Column(db.Boolean, nullable=False, default=True)
    
    def get_abook(self):
        return {
            "name": self.book_name,
            "publish_year": self.book_publish_year,
            "availability": self.book_avalaible
        }
    
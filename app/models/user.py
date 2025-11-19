from . import db
from datetime import datetime

class User(db.Model):
    __tablename__ = 'tuser'
    user_id = db.Column(db.Integer, primary_key=True)
    user_first_name = db.Column(db.String(50), nullable=False)
    user_last_name = db.Column(db.String(50), nullable=False)
    user_email = db.Column(db.String(100), nullable=False)
    user_address = db.Column(db.String(50), nullable=False)
    user_active = db.Column(db.Boolean, nullable=False, default=True)
    updated_at = db.Column(db.Date, nullable=False, default=datetime.now())
    
    def get_auser(self):
        return {
            "name": self.user_first_name + " " + self.user_last_name,
            "email": self.user_email,
            "status": self.user_active
        }

from models.user import db, User

# Create
def create_auser(first_name, last_name, email, address):
    a_student = User(
        user_first_name = first_name,
        user_last_name = last_name,
        user_email = email,
        user_address = address
    )
    db.session.add(a_student)
    db.session.commit()
    return a_student

# Read all user
def get_all_users():
    return User.query.all()

# Read a user by id
def get_user_by_id(user_id):
    return User.query.get(user_id)

# Update
def update_user(user_id, first_name, last_name, email, address):
    a_student = User.query.get(user_id)
    if a_student:
        a_student.user_first_name = first_name,
        a_student.user_last_name = last_name,
        a_student.user_email = email,
        a_student.user_address = address
    return a_student

# Delete
def delete_user(user_id):
    a_student = User.query.get(user_id)
    if a_student:
        a_student.user_active = False
    return a_student

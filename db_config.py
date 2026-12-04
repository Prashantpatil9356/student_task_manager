import mysql.connector

def get_database_connection():
    connection = mysql.connector.connect(
        host="localhost",
        user="root",
        password="root",
        database="student_task_manager",
        port=3307
    )

    return connection

import mysql.connector

def get_database_connection():
    connection = mysql.connector.connect(
        host="gateway01.ap-southeast-1.prod.aws.tidbcloud.com",
        user="2FZN15n1K3A1sMR.root",
        password="xbZ4sQa5WyyeZjNP",
        database="student_task_manager",
        port=4000
    )

    return connection

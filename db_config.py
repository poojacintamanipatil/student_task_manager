
import mysql.connector

def get_database_connection():
    return mysql.connector.connect(
        host="gateway01.ap-southeast-1.prod.aws.tidbcloud.com",
        user="2ojzbba8Z1bPyDk.root",
        password="8MvGBzRCFRXp6c2E",
        database="student_task_manager",
        port=4000
    )
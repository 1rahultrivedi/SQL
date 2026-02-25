import pymysql

def get_connection():
    conn = pymysql.connect(
        host="localhost",
        user="root",
        password="r9510001788@R",
        database="worldcup"
    )
    return conn
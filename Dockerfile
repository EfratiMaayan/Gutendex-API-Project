# משתמשים ב-Python שמתאים ל-Django 1.11
FROM python:3.7-slim

# לא לכתוב קבצי pyc ולראות לוגים אונליין
ENV PYTHONDONTWRITEBYTECODE=1
ENV PYTHONUNBUFFERED=1

# תיקיית העבודה בתוך הקונטיינר
WORKDIR /app

# מתקינים netcat בשביל ה-wait-for-db
RUN apt-get update && \
    apt-get install -y netcat && \
    rm -rf /var/lib/apt/lists/*

# מתקינים תלויות
COPY requirements.txt .
RUN pip install --no-cache-dir -r requirements.txt

# מעתיקים את שאר הפרויקט (books, gutendex, static, catalog_files וכו')
COPY . .

# מעתיקים את ה-entrypoint ומוודאים שהוא רץ
COPY entrypoint.sh /entrypoint.sh
RUN chmod +x /entrypoint.sh

# הפורט שבו Django ירוץ
EXPOSE 8000

# מריצים את ה-entrypoint
ENTRYPOINT ["/entrypoint.sh"]


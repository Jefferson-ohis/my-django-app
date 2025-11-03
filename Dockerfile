#base image
FROM python:3.12.4-alpine

ENV PYTHONUNBUFFERED=1
ENV PYTHONDONTWRITEBYTECODE=1

# working directory
WORKDIR /app

#copy dependencies
COPY requirements.txt /app

#install dependencies
RUN pip install -r requirements.txt

#copy files
COPY . .

#expose port
EXPOSE 8000

# start the application
CMD ["python", "manage.py", "runserver", "0.0.0.0:8000"]

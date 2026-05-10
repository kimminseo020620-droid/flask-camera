FROM python:3.10

WORKDIR /app

COPY . .

RUN apt-get update && apt-get install -y libgl1 libglib2.0-0

RUN pip install flask opencv-python

CMD ["python", "app.py"]
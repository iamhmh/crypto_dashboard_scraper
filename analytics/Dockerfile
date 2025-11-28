FROM bitnami/spark:3.5
USER root

# Install pandas, pyarrow, and psycopg2 for the system Python that Spark uses
RUN pip install --no-cache-dir pandas==2.2.0 pyarrow==15.0.0 psycopg2-binary==2.9.9

# Ensure python is in PATH
ENV PATH="/opt/bitnami/python/bin:${PATH}" \
    PYSPARK_PYTHON=/opt/bitnami/python/bin/python \
    PYSPARK_DRIVER_PYTHON=/opt/bitnami/python/bin/python

WORKDIR /opt/app
COPY job.py /opt/app/job.py

CMD [ "bash","-lc", "/opt/bitnami/spark/bin/spark-submit \
 --master spark://spark-master:7077 \
 --deploy-mode client \
 --packages org.apache.spark:spark-sql-kafka-0-10_2.12:3.5.0,org.postgresql:postgresql:42.7.3 \
 /opt/app/job.py" ]

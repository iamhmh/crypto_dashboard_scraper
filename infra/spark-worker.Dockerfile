FROM bitnami/spark:3.5
USER root

# Install pandas and pyarrow for PySpark UDFs
RUN pip install --no-cache-dir pandas==2.2.0 pyarrow==15.0.0

USER 1001

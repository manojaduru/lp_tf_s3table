resource "aws_s3tables_table_bucket" "s3_table_bucket" {
  name = "s3tables-test-659622327947"

}

resource "aws_s3tables_namespace" "s3_table_ns" {
  namespace        = "test_db"
  table_bucket_arn = aws_s3tables_table_bucket.s3_table_bucket.arn
}


resource "aws_s3tables_table" "cust_table" {
  name             = "customer"
  namespace        = aws_s3tables_namespace.s3_table_ns.namespace
  table_bucket_arn = aws_s3tables_namespace.s3_table_ns.table_bucket_arn
  format           = "ICEBERG"

  metadata {
    iceberg {
      schema {
        field {
          name     = "id"
          type     = "long"
          required = true
        }
        field {
          name     = "name"
          type     = "string"
          required = true
        }
      }
    }
  }
}

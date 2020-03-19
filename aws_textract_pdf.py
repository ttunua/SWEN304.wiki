import boto3
import time

# example taken from
# using (https://aws.amazon.com/blogs/machine-learning/automatically-extract-text-and-structured-data-from-documents-with-amazon-textract/)
# run this script with:
#   - the appropriate AWS credentials
#   - AWS cli
#   - Name of S3 bucket and files stored in it
# returns:
#   - the text parsed from the pdf file


def startJob(s3BucketName, objectName):
    response = None
    client = boto3.client('textract')
    response = client.start_document_text_detection(
        DocumentLocation={
            'S3Object': {
                'Bucket': s3BucketName,
                'Name': objectName
            }
        })

    return response["JobId"]


def isJobComplete(jobId):
    # For production use cases, use SNS based notification
    # Details at: https://docs.aws.amazon.com/textract/latest/dg/api-async.html
    time.sleep(5)
    client = boto3.client('textract')
    response = client.get_document_text_detection(JobId=jobId)
    status = response["JobStatus"]
    print("Job status: {}".format(status))

    while (status == "IN_PROGRESS"):
        time.sleep(5)
        response = client.get_document_text_detection(JobId=jobId)
        status = response["JobStatus"]
        print("Job status: {}".format(status))

    return status


def getJobResults(jobId):
    pages = []

    client = boto3.client('textract')
    response = client.get_document_text_detection(JobId=jobId)

    pages.append(response)
    print("Resultset page recieved: {}".format(len(pages)))
    nextToken = None
    if ('NextToken' in response):
        nextToken = response['NextToken']

    while (nextToken):

        response = client.get_document_text_detection(JobId=jobId, NextToken=nextToken)

        pages.append(response)
        print("Resultset page recieved: {}".format(len(pages)))
        nextToken = None
        if ('NextToken' in response):
            nextToken = response['NextToken']

    return pages



# Document
s3BucketName = "90kelburnparade"
doc2018 = "2018_1_SWEN304.pdf"
doc2019 = "2019_2_SWEN304.pdf"
doc2017 = "2017_2_SWEN304.pdf"
doc2016 = "2016_2_SWEN304.pdf"

jobId = startJob(s3BucketName, doc2018)
print("Started job with id: {}".format(jobId))
if isJobComplete(jobId):
    response = getJobResults(jobId)

# print(response)
# aws s3 sync "{YOUR-LOCAL-PATH}" s3://{YOUR-BUCKET-NAME}

# Print detected text
for resultPage in response:
    for item in resultPage["Blocks"]:
        if item["BlockType"] == "LINE":
            print('\033[94m' + item["Text"] + '\033[0m')
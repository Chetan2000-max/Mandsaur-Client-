import requests
import time


def uploadTransaction_POS():
    data = {
        "TransactionNumber":"1234567890345611211",   
        "SequenceNumber": 1,                            
        "AllowedPaymentMode": "1",                              
        "MerchantStorePosCode": "1221258320",
        "Amount": "1000",                                     
        "UserID": "",                 
        "MerchantID":29610 ,                                
        "SecurityToken": "a4c9741b-2889-47b8-be2f-ba42081a246e",
        "IMEI": "XYUG1000320",
        "AutoCancelDurationInMinutes" :5
    }
    response = requests.post("https://www.plutuscloudserviceuat.in:8201/API/CloudBasedIntegration/V1/UploadBilledTransaction", json=data)
    print(response.json())
    return response

def VerifyTransaction_POS(refid):
    data = {
        "MerchantID":29610,
        "SecurityToken":"a4c9741b-2889-47b8-be2f-ba42081a246e",
        "IMEI":"XYUG1000320",
        "MerchantStorePosCode":"1221258320",
        "PlutusTransactionReferenceID":refid                                                    
    }
    response = requests.post("https://www.plutuscloudserviceuat.in:8201/API/CloudBasedIntegration/V1/GetCloudBasedTxnStatus", json=data)
    print(response.json())
    return response


def CancelTransaction_POS(refid):
    data = {
        "MerchantID":29610,
        "SecurityToken":"a4c9741b-2889-47b8-be2f-ba42081a246e",
        "IMEI":"XYUG1000320",
        "MerchantStorePosCode":"1221258320",
        "PlutusTransactionReferenceID":refid,
        "Amount":1000
    }
    response = requests.post("https://www.plutuscloudserviceuat.in:8201/API/CloudBasedIntegration/V1/CancelTransaction", json=data)
    print(response.json())
    return response


if __name__=='__main__':

    uploadedData = uploadTransaction_POS()
    time.sleep(2)

    jsonData1 = uploadedData.json()
    refid = jsonData1['PlutusTransactionReferenceID']
    verifyData = VerifyTransaction_POS(refid)

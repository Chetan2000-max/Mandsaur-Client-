import sys
import os
import threading
from PyQt6.QtGui import *
from PyQt6.QtQml import QQmlApplicationEngine
from PyQt6.QtQuick import QQuickWindow
from PyQt6.QtCore import QObject, pyqtSignal, pyqtSlot
import socket

import requests
import shutil
import PIL.Image
import json

from time import gmtime, sleep, strftime, localtime
import calendar
import datetime

from subprocess import Popen
from multiprocessing import Process
import threading
import sys

from audio import *
from audiobg import *
from captureimage import *
from pyUIdispenserA import *

from goldpage import pageshow, pageclose 

import win32api
import win32print
import random
import math

from print import printme_program


QQuickWindow.setSceneGraphBackend('software')
app = QGuiApplication(sys.argv)
engine = QQmlApplicationEngine()
app.setWindowIcon(QIcon('goldbar.png'))
app.setApplicationDisplayName('GOLD ATM')
# app.setApplicationName('Goldsikka GOLD ATM')
app.setApplicationVersion('1.0')
engine.quit.connect(app.quit)
# oldprice = 0
unitcolor = 'gold'

response = {}
def callapi():
    response = requests.get("https://staging-api.dev.goldsikka.in/api/goldatm/testprices")
    # response = requests.get("https://api.goldsikka.com/api/goldhub/goldprices")
    print(response.json())
    return response

# def sockettest():
engine.load('C://Users/Administrator/Desktop/ATM Python/ATM Python/UI/main.qml')
# engine.load('C://Users/start/OneDrive/Desktop/ATM Python/ATM Python/UI/main.qml')

class Backend(QObject):
    oldprice = 0
    scanprice = 0
    stop_threads = False
    verify_status = False
    counter_status = True
    qr_id = "test"
    billno = "billtest"
    billtype = "Gold"
    ratepergram = 96.00
    billcarat = "24"
    billpurity = "999"
    billtaxamount = 3.84
    taxamount = 0
    totalamount = 1500.00
    lockedprice = 10
    uniq = "GLATM01-"
    billgrams = "0"
    tempamount = "0"
    paytax = '0'
    tstatus = "jg"
    
    
    st1_image = "demo"
    st2_image = "demo"
    st3_image = "demo"
    st4_image = "demo"
    st5_image = "demo"
    st6_image = "demo"

    tid = "51651"
    tmode = "hbdsfh"
    tdetail = "sdfhhbsd"
    
    def __init__(self):
        QObject.__init__(self)
    updated = pyqtSignal(str, str, str, arguments=['updater', 'updater', 'updater'])


    @pyqtSlot(str)
    def check_internet():
        try:
            # connect to the host -- tells us if the host is actually
            # reachable
            socket.create_connection(("1.1.1.1", 53))
            print("Connected")
            r_internet = engine.rootObjects()[0].findChild(QObject, "internet_text")
            r_internet.setProperty('text', "<h3>Internet :  Connected </h3>")
            return True
        except OSError:
            print("Not Conencted")
            r_internet = engine.rootObjects()[0].findChild(QObject, "internet_text")
            r_internet.setProperty('text', "<h3>Internet :  Not Connected </h3>")
        return False


    def updater(self, curr_time):
        response1 = callapi()
        myprice = response1.json()
        print(myprice)
        newprice = myprice["liveprice"]
        if(float(self.oldprice)<float(newprice)):
            print(myprice["liveprice"])
            unitcolor = '#E10600'
            self.oldprice = "newprice"
            self.updated.emit(str(myprice["liveprice"]+10), unitcolor, str(myprice["silver_price"]))
            # self.updated.emit(str(self.lockedprice), unitcolor, str(round(myprice["silver_price"], 2)))
        elif(float(self.oldprice)==float(newprice)):
            print(myprice["liveprice"])
            unitcolor = 'gold'
            self.oldprice = newprice
            self.updated.emit(str(myprice["liveprice"]+10), unitcolor, str(myprice["silver_price"]) )
            # self.updated.emit(str(self.lockedprice), unitcolor, str(round(myprice["silver_price"], 2)))
        else:
            print(myprice["liveprice"])
            unitcolor = '#39FF14'
            self.oldprice = newprice
            self.updated.emit(str(myprice["liveprice"]+10), unitcolor, str(myprice["silver_price"]))
            # self.updated.emit(str(self.lockedprice), unitcolor, str(round(myprice["silver_price"], 2)))
        
        # myprice1 = json.loads(myprice)

    @pyqtSlot(str)
    def testfun(self, strrrr):
        sleep(5)
        print("strrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrrr")
        
    @pyqtSlot(str, str)   
    def countdowntrig(self, m, s):
        sleep(2)
        self.counter_status = True
        total_seconds = m * 60 + s
        while total_seconds > 0:
            if(self.counter_status):
                timer = datetime.timedelta(seconds = total_seconds)
                print(timer, end="\r")
                sleep(1)     
                total_seconds -= 1
            else:
                return
        print("Bzzzt! The countdown is at zero seconds!")
        rcount = engine.rootObjects()[0].findChild(QObject, "counttimer")
        # tempstr = self.scanprice[6:-5]
        rcount.setProperty('text', "ghchcgcghc")
    

    @pyqtSlot(str, str)
    def simplify(self, str, str1):
        print("zsdfxcghjkljhgfdxzfcgvbhjnnghfdghjnjhgfdx")

    @pyqtSlot(str)
    def update_amount_in_scan(self):
        print("I am in update scan")
        # print("update scan", self.scanprice)
        r1 = engine.rootObjects()[0].findChild(QObject, "amountprice_obj")
        # tempstr = self.scanprice[6:-5]
        r1.setProperty('text', "<h5>₹ "+str(self.totalamount)[6:]+"</h5>")
    
    
    @pyqtSlot(str, str,)
    def update_amount_in_buyinfo(self, str1, str2, paytype, ):
        print("I am in update buyinfo")
        # print("update scan", self.scanprice)
        r1 = engine.rootObjects()[0].findChild(QObject, "paytaxtxt_object")
        # tempstr = self.scanprice[6:-5]
        vall = math.floor((float(str1)+float(str2)) * 10 ** 2) / 10 ** 2
        

        if(paytype=="credit"):
            vall2 = math.floor(((vall*3.245)/100) * 10 ** 2) / 10 ** 2
            r1.setProperty('text',"<h2>Card Charges : Rs. "+str(vall2)+"</h2>")
            r2 = engine.rootObjects()[0].findChild(QObject, "amountprice_obj_buyinfo")
            # tempstr = self.scanprice[6:-5]
            vall3 = math.floor((float(vall)+float(vall2)) * 10 ** 2) / 10 ** 2
            r2.setProperty('text', "<h5>₹ "+str(vall3)+"</h5>")
            r3 = engine.rootObjects()[0].findChild(QObject, "paytaxtxt11_object")
            r3.setProperty('text',"( 2.75% + 18% GST )")
            

        elif(paytype=="debit"):
            vall2 = math.floor(((vall*1.062)/100) * 10 ** 2) / 10 ** 2
            r1.setProperty('text',"<h2>Card Charges : Rs. "+str(vall2)+"</h2>")
            r2 = engine.rootObjects()[0].findChild(QObject, "amountprice_obj_buyinfo")
            # tempstr = self.scanprice[6:-5]
            vall3 = math.floor((float(vall)+float(vall2)) * 10 ** 2) / 10 ** 2
            r2.setProperty('text', "<h5>₹ "+str(vall3)+"</h5>")
            r3 = engine.rootObjects()[0].findChild(QObject, "paytaxtxt11_object")
            r3.setProperty('text',"( 0.9% + 18% GST )")
            

        elif(paytype=="qr"):
            # vall2 = math.floor(((vall*1.062)/100) * 10 ** 2) / 10 ** 2
            r1.setProperty('text',"")
            r2 = engine.rootObjects()[0].findChild(QObject, "amountprice_obj_buyinfo")
            r2.setProperty('text', "<h5>₹ "+str(vall)+"</h5>")

    @pyqtSlot(str)
    def updatestockapi(self, grams, count):
        sleep(1)
        print("grams in update stock ----", grams)
        print("count in update stock ----", count)
        updata = {
            "atmid": 1,
            "type": "Gold",
            "grams": grams,
            "count": count                                                    
        }        
        
        updatestock_res = requests.post("http://65.1.28.7:3000/api/updatestock", json=updata)
        update_res = updatestock_res.json()
        print(update_res)
        
    @pyqtSlot(str)
    def updatestock_trig(self, strrr):
        uptrig = threading.Thread(target=self.updatestockapi, args=(self.billgrams, -1))
        uptrig.start() # Will run "foo"
        uptrig.is_alive()
   
    

    @pyqtSlot(str)
    def play_audio(self, str, lang):
        print(str)
        print(lang)
        sleep(0.2)
        if(str=="selectgrams"):
            print("selected lang ", lang)
            selectgrams_sound(lang)
        elif(str=="selectpayment"):
            print("selected lang ", lang)
            selectpaymentmode_sound(lang)
        elif(str=="scanqr"):
            print("selected lang ", lang)
            scanqrcode_sound(lang)
        elif(str=="wait"):
            print("selected lang ", lang)
            pleasewait_sound(lang)
        elif(str=="success"):
            print("selected lang ", lang)
            success_sound(lang)
        elif(str=="canceled"):
            print("selected lang ", lang)
            failed_sound(lang)
        elif(str=="dispense"):
            print("selected lang ", lang)
            dispense_sound(lang)
        elif(str=="print"):
            print("selected lang ", lang)
            print_sound(lang)
        elif(str=="thankyou"):
            print("selected lang ", lang)
            thankyou_sound(lang)
        elif(str=="selectanypendant"):
            print("selected lang", lang)
            selectanypendant_sound(lang)
        elif(str=="welcome"):
            print("selected lang", lang)
            welcome_sound()
        elif(str=="option"):
            print("selected lang", lang)
            selectoption_sound(lang)
        elif(str=="stop"):
            print("selected lang", lang)
            stop_sound()
        elif(str=="buygold"):
            print("selected lang", lang)
            buygold_sound(lang) 
        elif(str=="buysilver"):
            print("selected lang", lang) 
            buysilver_sound(lang)
        elif(str=="insert"): 
            print("selected lang", lang)
            insertcard_sound(lang)
    

    @pyqtSlot(str)
    def pricespage(self, str):
        print("printing pageshow")
        if(str=="show"):
            resumebg()
            self.st1_image = 'demo'
            self.st2_image = 'demo'
            self.st3_image = 'demo'
            self.st4_image = 'demo'
            self.st5_image = 'demo'
            self.st6_image = 'demo'
            pageshow()
            
        elif(str=="hide"):
            pausebg()
            pageclose()
            self.lockprice_trigger("hsdb")
            
            
    @pyqtSlot(str)
    def stopcounter(self, str):
        self.counter_status = False
        
    @pyqtSlot(str)
    def checkstock(self, type):
        sleep(1)
        stockdata = requests.get("http://65.1.28.7:3000/api/singleatmstocks/1")
        stockjson = stockdata.json()
        print("Stock data", stockjson)
        
        for stockitem in stockjson:
            if(stockitem['grams'] == 0.5 and stockitem['count'] > 0 ):
                self.st1_image = '../assets/gold/gold1.png'
            elif(stockitem['grams'] == 1 and stockitem['count'] > 0 ):
                self.st2_image = '../assets/gold/gold2.png'
            elif(stockitem['grams'] == 2 and stockitem['count'] > 0 ):
                self.st3_image = '../assets/gold/gold3.png'
            elif(stockitem['grams'] == 5 and stockitem['count'] > 0 ):
                self.st4_image = '../assets/gold/gold4.png'        
            elif(stockitem['grams'] == 10 and stockitem['count'] > 0 ):
                self.st5_image = '../assets/gold/gold5.png'        
            elif(stockitem['grams'] == 20 and stockitem['count'] > 0 ):
                self.st6_image = '../assets/gold/gold6.png'
        
    @pyqtSlot(str)
    def setviews_forstock(self, strr):
        print("i am in setviews forstock")
        print(self.st2_image)
        if(self.st1_image!='demo'):
            r1 = engine.rootObjects()[0].findChild(QObject, "gimg1")
            r1.setProperty('source', str(self.st1_image))
        
        if(self.st2_image!='demo'):
            r2 = engine.rootObjects()[0].findChild(QObject, "gimg2")
            r2.setProperty('source', str(self.st2_image))
            
        if(self.st3_image!='demo'):
            r3 = engine.rootObjects()[0].findChild(QObject, "gimg3")
            r3.setProperty('source', str(self.st3_image))
            
        if(self.st4_image!='demo'):
            r4 = engine.rootObjects()[0].findChild(QObject, "gimg4")
            r4.setProperty('source', str(self.st4_image))
            
        if(self.st5_image!='demo'):
            r5 = engine.rootObjects()[0].findChild(QObject, "gimg5")
            r5.setProperty('source', str(self.st5_image))
            
        if(self.st6_image!='demo'):
            r6 = engine.rootObjects()[0].findChild(QObject, "gimg6")
            r6.setProperty('source', str(self.st6_image))
        
    @pyqtSlot(str)
    def checkstock_trigger(self, str):
        stock_trigger = threading.Thread(target=self.checkstock, args=(str,))
        stock_trigger.start() # Will run "foo"
        stock_trigger.is_alive()
   
        

        
    @pyqtSlot(str)
    def check_transaction_status(self, strrrr):
        self.tstatus = requests.get("http://65.1.28.7:3000/api/atmdevice/1")
        print("transaction status", self.tstatus.json())
        rtrans = engine.rootObjects()[0].findChild(QObject, "transtrig")
        rtrans.setProperty('text', str(self.tstatus.json()))        
        return self.tstatus.json()

        
            

    @pyqtSlot(str, str)
    def play_trigger(self, str, lang):
        # print(str)
        # defaultPrinter = win32print.GetDefaultPrinter()
        # print(defaultPrinter)
        # os.startfile('./testpdf.pdf', 'print')
        # win32api.ShellExecute(0, 'open', 'C://Users/start/Downloads/GSPRINT', '-ghostscript "'+'C://Users/start/Downloads/GHOSTSCRIPT/bin'+'" -printer "'+defaultPrinter+'" "testpdf.pdf"', '.', 0)
        thr9 = threading.Thread(target=self.play_audio, args=(str, lang))
        thr9.start() # Will run "foo"
        thr9.is_alive()
   
   
    @pyqtSlot(str, str, str, str, str)
    def confirmprints(self, ratepergram, amount, taxamount, totalamount, paytax):
        print("Rate per gram ----------"+str(ratepergram));
        print("Amount ----------"+str(amount));
        print("Tax Amount ----------"+str(taxamount));

        self.billtaxamount = str(taxamount)
        self.tempamount = str(amount)
        self.totalamount = str(totalamount)
        self.ratepergram = str(ratepergram)
        self.paytax = str(paytax)
        # print(str)
        # defaultPrinter = win32print.GetDefaultPrinter()
        # print(defaultPrinter)
        # os.startfile('./testpdf.pdf', 'print')
        # win32api.ShellExecute(0, 'open', 'C://Users/start/Downloads/GSPRINT', '-ghostscript "'+'C://Users/start/Downloads/GHOSTSCRIPT/bin'+'" -printer "'+defaultPrinter+'" "testpdf.pdf"', '.', 0)
        # thr9 = threading.Thread(target=self.play_audio, args=(str, lang))
        # thr9.start() # Will run "foo"
        # thr9.is_alive()

    @pyqtSlot(str)
    def canceltransaction(self, str):
        self.stop_threads = True
        thr191 = threading.Thread(target=self.close_QRCode, args=(str, ), kwargs={})
        thr191.start() # Will run "foo"
        thr191.is_alive() 

    @pyqtSlot(str)
    def capture(self, str):
        sleep(1)
        captureimage_fun(str)
        
    def dispensefun(self, strrr):
        print("MY DENOM ---------------------- "+str(self.billgrams))
        if(self.billgrams=="0.5"):
            fraction1_005()
        elif(self.billgrams=="1"):
            fraction2_01()
        elif(self.billgrams=="2"):
            fraction3_02()
        elif(self.billgrams=="5"):
            fraction4_05()
        elif(self.billgrams=="10"):
            fraction5_10()
        
        
    @pyqtSlot(str)
    def dispense_trigger(self, str):
        sleep(1)
        thr_dis = threading.Thread(target=self.dispensefun, args=(str,), kwargs={})
        thr_dis.start() # Will run "foo"
        thr_dis.is_alive()
        

    @pyqtSlot(str)
    def capture_trigger(self, str):
        thr91 = threading.Thread(target=self.capture, args=(str,), kwargs={})
        thr91.start() # Will run "foo"
        thr91.is_alive()

    @pyqtSlot(str)
    def save_amount_in_scan(self, str, update_amount_in_scan = update_amount_in_scan):
        print("I am in save scan")
        print(str)
        self.scanprice = str
        print("save scan", self.scanprice)
        thr1 = threading.Thread(target=update_amount_in_scan, args=(self,), kwargs={})
        thr1.start() # Will run "foo"
        thr1.is_alive()
    
    
    @pyqtSlot(str, str, str,)
    def save_amount_in_buyinfo(self, str, str1, paytype, update_amount_in_buyinfo = update_amount_in_buyinfo):
        print("I am in save buyinfo")
        print(str)
        thr1 = threading.Thread(target=update_amount_in_buyinfo, args=(self, str, str1, paytype, ), kwargs={})
        thr1.start() # Will run "foo"
        thr1.is_alive()


    @pyqtSlot(str)
    def loading_fun(self, str):
        sleep(2)
        r51 = engine.rootObjects()[0].findChild(QObject, "trydummy")
        r51.setProperty('text', "true")


    @pyqtSlot(str)
    def loading_trigger(self, str):
        thr191 = threading.Thread(target=self.loading_fun, args=(self,), kwargs={})
        thr191.start() # Will run "foo"
        thr191.is_alive()   

    @pyqtSlot(str)
    def printop(self, str11):
        sleep(1)
        print("I am in printtop")

        print("SELF TEMP GRAMS  "+ str(self.billgrams) )
        
        # print("locked price After Transaction --------  "+str(self.lockedprice))
        # print("Tax price After Transaction --------  "+str(self.taxamount))
        
        
        if(self.tmode=="UPI"):
            finalstr = self.tdetail
            maskstr = 'xxxxxxxx'
            atrate = finalstr.find('@')
            tempstr2 = finalstr[atrate:]
            tempstr1 = finalstr[:atrate]
            finalstr = tempstr1[:-8]+maskstr+tempstr2
            self.tdetail = finalstr
            printme_program(self.billno, self.billtype, self.ratepergram, self.billcarat, self.billpurity, self.billtaxamount, self.totalamount[6:-5], self.billgrams, self.tempamount, self.tid, self.tmode, self.tdetail, "live")
        else:
            self.paytax = self.paytax[22:-5]
            printme_program(self.billno, self.billtype, self.ratepergram, self.billcarat, self.billpurity, self.billtaxamount, self.totalamount[6:-5], self.billgrams, self.tempamount, self.tid, self.tmode, self.tdetail, self.paytax)


    @pyqtSlot(str)
    def print_trigger(self, str):
        print("I am in print trigger")
        print191 = threading.Thread(target=self.printop, args=(self,), kwargs={})
        print191.start()
        print191.is_alive()
        
    @pyqtSlot(str)
    def verifyfun(self, str):
        sleep(5)
        print("testingggggggggggg rare")
        # r5 = engine.rootObjects()[0].findChild(QObject, "dummytext")
        # r5.setProperty('text', "true")
        createqr_url1 = "https://api.razorpay.com/v1/payments/qr_codes/"+str+"/payments"
        createqr_headers1 = {"Content-Type": "application/json; charset=utf-8"}
        username1 = "rzp_live_uvxtS5LwJPMIOP"
        password1 = "lYGpqHKvY327CDEvnQLP7mCp"

        while True:
            if self.stop_threads:
                break
            else:
                createqr_response1 = requests.get(createqr_url1, auth=(username1, password1))
                createdQRCodeResponse1 = createqr_response1.json()
                print(createdQRCodeResponse1)
                if(createdQRCodeResponse1['count'] != 0):
                    print(createdQRCodeResponse1['items'][0]['status'])
                    print(createdQRCodeResponse1['items'][0]['captured'])

                    self.tid = createdQRCodeResponse1['items'][0]['acquirer_data']['rrn']
                    self.tmode = "UPI"
                    self.tdetail = createdQRCodeResponse1['items'][0]['vpa']

                    os.remove('./myqrcode.jpeg')
                    os.remove('./myqrcodefinal.jpeg')
                    # if(createdQRCodeResponse1['items'][0]['status'] == "captured" and createdQRCodeResponse1['items'][0]['captured'] == True):
                    r5 = engine.rootObjects()[0].findChild(QObject, "dummytext")
                    r5.setProperty('text', "true")
                    break
                sleep(3)

    @pyqtSlot(str)
    def VerifyTransaction_POS(self,refid):
        sleep(1)
        data = {
            "MerchantID":612792,
            "SecurityToken":"c18d4cec-e453-4b03-8704-0db3d98f3656",
            "IMEI":"Goldsikka1",
            "MerchantStorePosCode":"1091294973",
            "PlutusTransactionReferenceID":refid                                                    
        }
        while True:
            if(self.verify_status):
                break
            else:
                print("try")
                response1 = requests.post("https://www.plutuscloudservice.in:8201/API/CloudBasedIntegration/V1/GetCloudBasedTxnStatus", json=data)
                myjson1 = response1.json()
                if(myjson1['ResponseCode']==0 and myjson1['ResponseMessage']=="TXN APPROVED" and myjson1['PlutusTransactionReferenceID']==refid):
                    print("Verified Successfully")

                    self.tid = myjson1['TransactionData'][5]['Value']
                    self.tmode = "CARD"
                    self.tdetail = myjson1['TransactionData'][8]['Value']

                    self.verify_status = True
                    temp1 = engine.rootObjects()[0].findChild(QObject, "carddummy1")
                    temp1.setProperty('text', refid)
                    print(response1.json())
                    return response1
                elif(myjson1['ResponseCode']==1 and myjson1['ResponseMessage']=="INVALID TRANSACTION NUMBER" and myjson1['PlutusTransactionReferenceID']==refid):
                    self.verify_status = True
                    temp2 = engine.rootObjects()[0].findChild(QObject, "mycancelcall")
                    temp2.setProperty('text', 'changed to cancel')
                    print(response1.json())
                    return response1
                else:
                    sleep(3) 
       


    @pyqtSlot(str, str, str)
    def uploadTransaction_POS(self, amount, temptype, tempgrams):
        print("amount initiated    ", amount)
        print("amount initiated    ", str(self.totalamount))
        self.verify_status = False
        sleep(1)
        gmt = gmtime()
        timestamp = calendar.timegm(gmt)
        transactionnumber = str(timestamp)
        # self.taxamount = float(self.taxamount)*float(tempgrams)
        # self.totalamount = int(amount[:-2])+int(self.taxamount)
        data = {
            "TransactionNumber":transactionnumber,   
            "SequenceNumber": 1,                            
            "AllowedPaymentMode": "1",                              
            "MerchantStorePosCode": "1091294973",
            "Amount": str(self.totalamount[6:-5].replace('.', '')),                                     
            # "Amount": str("100"),                                     
            "UserID": "",                 
            "MerchantID":612792 ,                                
            "SecurityToken": "c18d4cec-e453-4b03-8704-0db3d98f3656",
            "IMEI": "Goldsikka1",
            "AutoCancelDurationInMinutes" :1  #auto cancel in 2 minutes
        }
        response = requests.post("https://www.plutuscloudservice.in:8201/API/CloudBasedIntegration/V1/UploadBilledTransaction", json=data)
        print(response.json())
        myjson = response.json()

        try:
            if(myjson['Message'] == 'An error has occurred.'):
                sleep(1)
                self.uploadTransaction_POS(amount) #repeat
        except:
            print("Transaction Uploaded")

            self.billno = 'GLATM01-'+str(self.createbillno("hello"))
            self.billtype = temptype
            # self.ratepergram = "Rs. "+str(self.lockedprice)
            if(temptype=="Gold"):
                self.billcarat = "24"
                self.billpurity = "999"
            elif(temptype=="Silver"):  
                self.billcarat = "24"
                self.billpurity = "999"
            elif(temptype == "Pendant"):
                self.billcarat = "22"
                self.billpurity = "916"
            # self.billtaxamount = "Rs. "+str(self.taxamount)
            # self.totalamount = str(int(amount[:-2])+int(self.taxamount))
            self.billgrams = tempgrams
            # self.tempamount = amount[:-2]

        payme11 = threading.Thread(target=self.VerifyTransaction_POS, args=(myjson['PlutusTransactionReferenceID'], ), kwargs={})
        payme11.start() # Will run "foo"
        payme11.is_alive()
        return response
    
    @pyqtSlot(str)
    def CancelTransaction_POS(self, refid, amount):
        sleep(1)
        data = {
            "MerchantID":612792,
            "SecurityToken":"c18d4cec-e453-4b03-8704-0db3d98f3656",
            "IMEI":"Goldsikka1",
            "MerchantStorePosCode":"1091294973",
            "PlutusTransactionReferenceID":refid,
            "Amount":amount
        }
        response = requests.post("https://www.plutuscloudservice.in:8201/API/CloudBasedIntegration/V1/CancelTransaction", json=data)
        print(response.json())
        temp2 = engine.rootObjects()[0].findChild(QObject, "mycancelcall")
        temp2.setProperty('text', 'changed to cancel')
        return response

    @pyqtSlot(str, str, str, str)
    def payment_trigger(self, type, amount, temptype, grams):
        
        print("locked price before Transaction --------  "+str(self.lockedprice))
        print("Tax price before Transaction --------  "+str(self.taxamount))
        
        myamount = amount
        if(type=="upload"):
            print("i am in upload transaction")
            payme = threading.Thread(target=self.uploadTransaction_POS, args=(amount, temptype, grams,), kwargs={})
            payme.start() # Will run "foo"
            payme.is_alive()
            return
        elif(type=="cancel"):
            self.verify_status = True
            refid = amount
            payme2 = threading.Thread(target=self.CancelTransaction_POS, args=(refid, myamount), kwargs={})
            payme2.start() # Will run "foo"
            payme2.is_alive()
            return


    def createbillno(self, strrr):
        id = random.randint(10001, 99999)
        return id
    

    @pyqtSlot(str, str, str)
    def createQRCode(self, amount, tempbilltype, tempgrams, verifyfun=verifyfun):
        print("TEMP GRAMS  "+ str(tempgrams) )
        print("SELF TEMP GRAMS  "+ str(self.billgrams) )
        time_stamp = calendar.timegm(gmtime())
        print(time_stamp)
        print(amount)
        amount = amount[:-5]+"00"+amount[-5:]
        print(amount)
        print(amount[6: -5])
        
        # self.taxamount = float(self.taxamount)*float(tempgrams)
        # self.totalamount = float(amount[6:-7])+self.taxamount
        # tempp = self.totalamount*100
        
        # creating QR Code
        createqr_url = "https://api.razorpay.com/v1/payments/qr_codes"
        createqr_headers = {"Content-Type": "application/json; charset=utf-8"}
        username = "rzp_live_uvxtS5LwJPMIOP"
        password = "lYGpqHKvY327CDEvnQLP7mCp"
        
        createqr_data = {
            "type": "upi_qr",
            "name": "Store_1",
            "usage": "single_use",
            "fixed_amount": True,
            "payment_amount": 100,
            # "payment_amount": str(self.totalamount[6:-5].replace('.', '')),
            "description": "For Store 1",
            # "customer_id": "cust_Ku6Ym4cbLkiTB5", # Sai Reddy
            "customer_id": "cust_LNOEli9QM8vwlc", #Goldsikka
            "close_by": time_stamp+120, #current_time + 1 hour, will expire
            "notes": {
                "purpose": "Testing QR will expire in 1 hour"
            }
        }

        createqr_response = requests.post(createqr_url, auth=(username, password), json=createqr_data)
        createdQRCodeResponse = createqr_response.json()
        print(createdQRCodeResponse)
        if(createqr_response.status_code == 200):
            #saving image
            file_name = "myqrcode.jpeg"
            self.qr_id = createdQRCodeResponse['id']
            print(self.qr_id)
            save_image = requests.get(createdQRCodeResponse['image_url'], stream=True)
            if save_image.status_code == 200:
                with open(file_name,'wb') as f:
                    shutil.copyfileobj(save_image.raw, f)
                print('Image sucessfully Downloaded: ',file_name)
                sleep(5)
                #croping image
                im = PIL.Image.open("./myqrcode.jpeg")
                imwidth, imheight = im.size
                cropped = im.crop((110,imheight/2-190,550,imheight/2+250))
                rgb_im = cropped.convert('RGB')
                rgb_im.save('myqrcodefinal.jpeg')

                # #initiate verifying process
                # p = Process(target=self.verifyfun, args=("arg_one",))
                # # you have to set daemon true to not have to wait for the process to join
                # p.daemon = True
                # p.start()

                #save for print
                        
                self.billno = 'GLATM01-'+str(self.createbillno("hello"))
                self.billtype = tempbilltype
                # self.ratepergram = "Rs. "+str(self.lockedprice)
                if(tempbilltype=="Gold"):
                    self.billcarat = "24"
                    self.billpurity = "999"
                elif(tempbilltype=="Silver"):  
                    self.billcarat = "24"
                    self.billpurity = "999"
                elif(tempbilltype == "Pendant"):
                    self.billcarat = "22"
                    self.billpurity = "916"
                # self.billtaxamount = "Rs. "+str(self.taxamount)
                self.billgrams = tempgrams

                print("TEMP GRAMS  "+ str(tempgrams) )
                print("SELF TEMP GRAMS  "+ str(self.billgrams) )
                # self.tempamount = amount[6:-7]
        
                # thr = threading.Thread(target=verifyfun, args=(self, createdQRCodeResponse['id']), kwargs={})
                self.stop_threads = False
                thr = threading.Thread(target=verifyfun, args=(self, createdQRCodeResponse['id']), kwargs={})
                thr.start() # Will run "foo"
                thr.is_alive()
            
        # else:
        #     print('Image Couldn\'t be retrieved')
        
        
    @pyqtSlot(str)
    def close_QRCode(self, str, ):
        #creating QR Code
        sleep(1)
        createqr_url12 = "https://api.razorpay.com/v1/payments/qr_codes/"+self.qr_id+"/close"
        createqr_headers12 = {"Content-Type": "application/json; charset=utf-8"}
        username12 = "rzp_live_uvxtS5LwJPMIOP"
        password12 = "lYGpqHKvY327CDEvnQLP7mCp"

        createqr_response12 = requests.post(createqr_url12, auth=(username12, password12))
        createdQRCodeResponse12 = createqr_response12.json()
        print(createdQRCodeResponse12)
        os.remove('./myqrcode.jpeg')
        os.remove('./myqrcodefinal.jpeg')

    @pyqtSlot(str)
    def lockprice(self, strrr):
        print("I am in lockprice")
        response112 = callapi()
        myprice = response112.json()
        self.lockedprice = round(myprice["liveprice"], 2)+10
        self.taxamount = round((self.lockedprice*4)/100)
        print("lock price locked -----"+str(self.lockedprice))
        print(self.taxamount)
        self.updater("curr_time")
        # r59811 = engine.rootObjects()[0].findChild(QObject, "lockprice_text")
        # r59811.setProperty('text', str(self.lockedprice))

    @pyqtSlot(str)
    def lockprice_trigger(self, str):
        print("I am in lockprice trigger")
        thr643 = threading.Thread(target=self.lockprice, args=(self,), kwargs={})
        thr643.start() # Will run "foo"
        thr643.is_alive()
        return
    
    @pyqtSlot(str)
    def count_trigger(self, str):
        print("I am in count trigger")
        self.counter_status = False
        thrcountdown = threading.Thread(target=self.countdowntrig, args=(0, 30))
        thrcountdown.start() # Will run "foo"
        thrcountdown.is_alive()
        
    
            
        
    def post_transaction(self, str):

        data = {
            "transactionid":'29610',
            "amount":"a4c9741b-2889-47b8-be2f-ba42081a246e",
            "mode":"XYUG1000320",
            "atmid":"1221258320",
            "message":"refid"                                                  
        }

        postres = requests.post('http://stg-atmapi.goldsikka.com/transaction', json=data)
        jsonres = postres.json()
        print(jsonres)
        if(postres.status_code == 200):
            print(json)

    #####################################################################################################################################
    ##STARTUP CHECKS##

    def bootUp(self):
        t_thread = threading.Thread(target=self._bootUp)
        t_thread.daemon = True
        t_thread.start()
    
    def _bootUp(self):
        # while True:
            curr_time = strftime("%H:%M:%S", gmtime())    
            print(curr_time)
            self.updater(curr_time)
            # curr_time = response.json()
            # sleep(3)

back_end = Backend()
engine.rootObjects()[0].setProperty('backend', back_end)
back_end.bootUp()




sys.exit(app.exec())
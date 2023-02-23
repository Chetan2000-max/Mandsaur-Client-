
from reportlab.pdfgen import canvas
import os
from reportlab.lib.units import mm, inch
import subprocess
import time
from datetime import datetime

def printme_program(billno, type, ratepergram, carat, purity, taxamount, totalamount, grams , amount, tid, tmode, tdetail, tpaytax):
    # datetime
    now = datetime.now()

    s1 = now.strftime("%d-%m-%Y, %H:%M:%S")
    # mm/dd/YY H:M:S format
    print("s1:", s1)

    pagesize = 78*mm, 225*mm
    c = canvas.Canvas("printme.pdf", pagesize=pagesize)

    # 1
    c.drawImage(image='./gsprint.png', width=120, height=100, x=15*mm, y=190*mm)
    c.setFont('Helvetica', 10)
    c.drawString(15, 180*mm, "BILL NO :  "+billno)
    c.drawString(15, 175*mm, "DATE : "+s1)

    c.line(70*mm, 170*mm, 15, 170*mm)

    c.setFont('Helvetica', 15)
    c.drawString(15, 163*mm, "TAX INVOICE")

    c.line(70*mm, 157*mm, 15, 157*mm)

    c.setFont('Helvetica', 15)
    c.drawString(15, 150*mm, "GOLDSIKKA LIMITED")
    c.setFont('Helvetica', 10)
    c.drawString(15, 145*mm, "BEGUMPET")
    c.setFont('Helvetica', 10)
    c.drawString(15, 140*mm, "HYDERABAD, TS-500016")
    c.setFont('Helvetica', 10)
    c.drawString(15, 135*mm, "STATE : 36")
    c.setFont('Helvetica', 10)
    c.drawString(15, 130*mm, "CIN NO : U51909TG2019PLC130903")
    c.setFont('Helvetica', 10)
    c.drawString(15, 125*mm, "GSTIN NO : 36AAHCG7082N1ZZ")

    c.line(70*mm, 120*mm, 15, 120*mm)

    c.setFont('Helvetica', 9)
    c.drawString(15, 115*mm, "PAYMENT MODE : " + tmode)
    c.drawString(15, 110*mm, "TRANSACTION ID : "+ tid)
    if(tmode=="UPI"):
        c.drawString(15, 105*mm, "UPI ID : "+tdetail)
    else:
        c.drawString(15, 105*mm, "Card No : "+tdetail)

    # c.line(70*mm, 100*mm, 15, 100*mm)

    # c.setFont('Helvetica', 9)
    # c.drawString(15, 110*mm, "SR NO  : 1")
    # c.drawString(15, 110*mm, "DESCRIPTION : 1 GM purity 999")
    # c.drawString(15, 105*mm, "TOTAL WEIGHT : 1 gm "+ type)
    # c.drawString(15, 100*mm, "RATE PER GRAM : "+ratepergram)
    # c.drawString(15, 95*mm, "TAX : 4.00 % (3{%} GST + 1{%} Other Levies)")
    # c.drawString(15, 90*mm, "TAX AMOUNT : 3.84")
    # c.drawString(15, 85*mm, "CARAT : 24")
    # c.drawString(15, 80*mm, "PURITY : 999")

    c.line(70*mm, 100*mm, 15, 100*mm)


    c.drawString(15, 95*mm, "CARAT : "+carat)
    c.drawString(125, 95*mm, "PURITY : "+purity)
    # c.drawString(15, 110*mm, "DESCRIPTION : "+grams+" GM purity "+purity)
    c.drawString(15, 90*mm, "TOTAL WEIGHT : "+grams+" gm "+ type)
    c.drawString(15, 85*mm, "RATE PER GRAM : Rs."+ratepergram)
    c.drawString(15, 80*mm, "AMOUNT : Rs."+amount)
    c.drawString(15, 75*mm, "TAX (%): 3% GST + 1% Other Levies")
    # c.setFont('Helvetica', 7)
    # c.drawString(15, 72*mm, "(3\%\ GST + 1{%} Other Levies)")
    c.setFont('Helvetica', 9)
    c.drawString(15, 70*mm, "TAX AMOUNT : Rs."+taxamount)

    if(tmode=="CARD"):
        c.drawString(15, 65*mm, "Card Charges : Rs."+str(tpaytax))
    

        c.line(70*mm, 60*mm, 15, 60*mm)

        c.setFont('Helvetica', 15)
        c.drawString(15, 50*mm, "TOTAL : "+str(totalamount))

        c.line(70*mm, 42*mm, 15, 42*mm)

        c.setFont('Helvetica-Bold', 8)
        c.drawString(15, 37*mm, "Thank you for availing our GOLD ATM Services")
        c.drawString(15, 32*mm, "--------------------  Please Visit Again  --------------------")
        c.setFont('Helvetica', 8)
        c.drawString(15, 27*mm, "Help Line Number : 1800 8906 122 ")
        c.drawString(15, 22*mm, "040-2322 2175 / 040-40137575 ")
        c.drawString(15, 17*mm, "Email Id : info@goldsikka.com")
        c.drawString(15, 12*mm, "Visit Online : www.goldsikka.com")
        c.setFont('Helvetica-Bold', 8)
        c.drawString(15, 7*mm, "Powered By :")
        c.setFont('Helvetica', 8)
        c.drawString(70, 7*mm, "X-YUG Technologies Pvt Ltd")

        c.line(70*mm, 2*mm, 15, 2*mm)

    elif(tmode=="UPI"):

        c.line(70*mm, 65*mm, 15, 65*mm)

        c.setFont('Helvetica', 15)
        c.drawString(15, 55*mm, "TOTAL : "+str(totalamount))

        c.line(70*mm, 47*mm, 15, 47*mm)

        c.setFont('Helvetica-Bold', 8)
        c.drawString(15, 42*mm, "Thank you for availing our GOLD ATM Services")
        # c.drawImage(image='./handsprint.png', width=10, height=10, x=50, y=36*mm)
        c.drawString(15, 37*mm, "--------------------  Please Visit Again  --------------------")
        # c.drawImage(image='./handsprint.png', width=10, height=10, x=150, y=36*mm)
        c.setFont('Helvetica', 8)
        c.drawString(15, 32*mm, "Help Line Number : 1800 8906 122 ")
        c.drawString(15, 27*mm, "040-2322 2175 / 040-40137575 ")
        c.drawString(15, 22*mm, "Email Id : info@goldsikka.com")
        c.drawString(15, 17*mm, "Visit Online : www.goldsikka.com")
        c.setFont('Helvetica-Bold', 8)
        c.drawString(15, 12*mm, "Powered By :")
        c.setFont('Helvetica', 8)
        c.drawString(70, 12*mm, "X-YUG Technologies Pvt Ltd")

        c.line(70*mm, 7*mm, 15, 7*mm)

    c.save()

    # os.startfile('printme.pdf')


    def command_print(event = None):
        command = "{} {}".format('PDFtoPrinter.exe','printme.pdf')
        subprocess.call(command,shell=True)

    command_print()





# printme_program("GLATM01-10001", "Gold", "RS. 96.00", "24", "999", "Rs. 3.84", "53151", "0.5", "1254", "68541325612", "UPI", "888888888888", "65456")
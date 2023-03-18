import serial.tools.list_ports


ports = serial.tools.list_ports.comports()
serialInst = serial.Serial()


portList = []
for port in ports:
    portList.append(str(port))
    print(str(port))

for i in range(len(portList)):
    n = portList[i].find('Arduino Mega 2560')
    if(n!=(-1)):
        ardiunoPort = portList[i][:n-3]
        print(ardiunoPort, ' -> selected')

serialInst.baudrate = 9600
serialInst.port = ardiunoPort
serialInst.open()


'''-------------------'''



from tkinter import *
from time import time
from math import floor

# import messagebox from tkinter module
import tkinter.messagebox

# create a tkinter root window
# root = tkinter.Tk()

# # root window title and dimension
# root.title("When you press a any button the message will pop up")
# root.geometry('500x300')

# # Create a messagebox showinfo



# print("ATM is ready...")

def fraction1_005():
    print('dispensing 0.5g')
    dispenseSuccess = False

    #command = '1'
    command = 'R1A'
    serialInst.write(command.encode('utf-8'))
    #serialInst.close()

    packetWait = True
    start_time = time()
    while(packetWait):
        if serialInst.in_waiting:
            packet = serialInst.readline()
            print("Packet: ",packet.decode("utf").rstrip('\n'))
            packetWait = False
            dispenseSuccess = True

        end_time = time()
        time_taken = floor((end_time - start_time)*1000)
        #print('diff: ' ,time_taken)
        if(time_taken>2999):
            packetWait = False
            if serialInst.in_waiting:
                packet = serialInst.readline()
                print("Packet: ",packet.decode("utf").rstrip('\n'))
            print('Error in dispensing: too much time taken coil:',command,' ',time_taken,'ms')

    if(dispenseSuccess==True):
        print('dispense was success! ',command,' ',time_taken,'ms')




def fraction2_01():
    print('dispensing 1g')
    dispenseSuccess = False

    #command = '1'
    command = 'R1B'
    serialInst.write(command.encode('utf-8'))
    #serialInst.close()

    packetWait = True
    start_time = time()
    while(packetWait):
        if serialInst.in_waiting:
            packet = serialInst.readline()
            print("Packet: ",packet.decode("utf").rstrip('\n'))
            packetWait = False
            dispenseSuccess = True

        end_time = time()
        time_taken = floor((end_time - start_time)*1000)
        #print('diff: ' ,time_taken)
        if(time_taken>2999):
            packetWait = False
            if serialInst.in_waiting:
                packet = serialInst.readline()
                print("Packet: ",packet.decode("utf").rstrip('\n'))
            print('Error in dispensing: too much time taken coil:',command,' ',time_taken,'ms')

    if(dispenseSuccess==True):
        print('dispense was success! ',command,' ',time_taken,'ms')

    

def fraction3_02():
    print('dispensing 2g')
    dispenseSuccess = False

    #command = '1'
    command = 'R2A'
    serialInst.write(command.encode('utf-8'))
    #serialInst.close()

    packetWait = True
    start_time = time()
    while(packetWait):
        if serialInst.in_waiting:
            packet = serialInst.readline()
            print("Packet: ",packet.decode("utf").rstrip('\n'))
            packetWait = False
            dispenseSuccess = True

        end_time = time()
        time_taken = floor((end_time - start_time)*1000)
        #print('diff: ' ,time_taken)
        if(time_taken>2999):
            packetWait = False
            if serialInst.in_waiting:
                packet = serialInst.readline()
                print("Packet: ",packet.decode("utf").rstrip('\n'))
            print('Error in dispensing: too much time taken coil:',command,' ',time_taken,'ms')

    if(dispenseSuccess==True):
        print('dispense was success! ',command,' ',time_taken,'ms')

    

def fraction4_05():
    print('dispensing 5g')
    dispenseSuccess = False

    #command = '1'
    command = 'R1D'
    serialInst.write(command.encode('utf-8'))
    #serialInst.close()

    packetWait = True
    start_time = time()
    while(packetWait):
        if serialInst.in_waiting:
            packet = serialInst.readline()
            print("Packet: ",packet.decode("utf").rstrip('\n'))
            packetWait = False
            dispenseSuccess = True

        end_time = time()
        time_taken = floor((end_time - start_time)*1000)
        #print('diff: ' ,time_taken)
        if(time_taken>2999):
            packetWait = False
            if serialInst.in_waiting:
                packet = serialInst.readline()
                print("Packet: ",packet.decode("utf").rstrip('\n'))
            print('Error in dispensing: too much time taken coil:',command,' ',time_taken,'ms')

    if(dispenseSuccess==True):
        print('dispense was success! ',command,' ',time_taken,'ms')



def fraction5_10():
    print('dispensing 10g')
    dispenseSuccess = False

    #command = '1'
    command = 'R1E'
    serialInst.write(command.encode('utf-8'))
    #serialInst.close()

    packetWait = True
    start_time = time()
    while(packetWait):
        if serialInst.in_waiting:
            packet = serialInst.readline()
            print("Packet: ",packet.decode("utf").rstrip('\n'))
            packetWait = False
            dispenseSuccess = True

        end_time = time()
        time_taken = floor((end_time - start_time)*1000)
        #print('diff: ' ,time_taken)
        if(time_taken>2999):
            packetWait = False
            if serialInst.in_waiting:
                packet = serialInst.readline()
                print("Packet: ",packet.decode("utf").rstrip('\n'))
            print('Error in dispensing: too much time taken coil:',command,' ',time_taken,'ms')

    if(dispenseSuccess==True):
        print('dispense was success! ',command,' ',time_taken,'ms')

    

# # Create a Buttons


# Button1 = Button(root, text="0.5g", command=fraction1_005, pady=50,padx=50)
# Button2 = Button(root, text="1g", command=fraction2_01, pady=50,padx=50)
# Button3 = Button(root, text="2g", command=fraction3_02, pady=50,padx=50)
# Button4 = Button(root, text="3g", command=fraction4_05, pady=50,padx=50)
# Button5 = Button(root, text="5g", command=fraction5_10, pady=50,padx=50)

# # # Set the position of buttons
# Button1.pack(side=LEFT)
# Button2.pack(side=RIGHT)
# Button3.pack(side=TOP)
# Button4.pack(side=BOTTOM)
# Button5.place(x=75, y=75)

# root.mainloop()

# program to capture single image from webcam in python

# importing OpenCV library
import cv2 as cv
from cv2 import *

import calendar
import time

import shutil
import os

# initialize the camera
# If you have multiple camera connected with
# current device, assign a value in cam_port
# variable according to that

def captureimage_fun(str):
    cam_port = 0
    cam = cv.VideoCapture(cam_port)

    # reading the input using the camera
    result, image = cam.read()

    # If image will detected without any error,
    # show result
    if result:

        gmt = time.gmtime()
        ts = calendar.timegm(gmt)
        # showing result, it take frame name and image
        # output
        # cv.imshow("Testing", image)


        # saving image in local storage
        cv.imwrite('./captures/'+str+'-'+ts.__str__()+'.png', image)

        #upload image to server using api
        

        # # captures
        # dirpath = "./captures"
        # shutil.rmtree(dirpath)
        # os.mkdir(dirpath)


        # If keyboard interrupt occurs, destroy image
        # window
        # cv.waitKey(0)
        # cv.destroyWindow("Testing")

    # If captured image is corrupted, moving to else part
    else:
        print("No image detected. Please! try again")

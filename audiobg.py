import gtts
from playsound import playsound
import os
from time import sleep
from pygame import mixer as mixer11


def playbg():
    # while True:
        # mixer.music.stop()
        mixer11.init()
        # mixer11.music.load("./mp3/bgmusic.mp3")
        mixer11.Channel(2).play(mixer11.Sound("./mp3/bgmusic.mp3"), -1)
        # mixer11.Channel(2).get_busy()
        # mixer11.music.play(-1)
        mixer11.Channel(2).set_volume(0.3)
    
def pausebg():
    mixer11.Channel(2).set_volume(0.3)

    print("I am pause")
    mixer11.Channel(2).pause()
    
def resumebg():
    sleep(1)
    mixer11.Channel(2).set_volume(0.3)

    print("I am unpause")
    mixer11.Channel(2).unpause()
    
playbg()

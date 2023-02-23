import gtts
from playsound import playsound
import os
from time import sleep
from pygame import mixer


def selectgrams_sound(lang):
    mixer.Channel(1).set_volume(0.7)
    
    if(lang=="hindi"):
        playsound('./mp3/hindi/Hindi (please select grams)1.mp3')
    elif(lang=="telugu"):
        playsound('./mp3/telugu/Telugu Select grams (1).mp3')
    elif(lang=="english"):
        tts = gtts.gTTS(text="Please Select Grams" , lang="en")
        tts.save("selectgrams.mp3")
        playsound("selectgrams.mp3", True)
        os.remove("selectgrams.mp3")

def selectpaymentmode_sound(lang):
    mixer.Channel(1).set_volume(0.7)
    
    if(lang=="hindi"):
        mixer.music.stop()
        mixer.init()
        mixer.Channel(1).play(mixer.Sound("./mp3/hindi/Hindi (payment mode) 2.mp3"))
    elif(lang=="telugu"):
        mixer.music.stop()
        mixer.init()
        mixer.Channel(1).play(mixer.Sound("./mp3/telugu/Telugu Select payment method(2).mp3"))
    elif(lang=="english"):
        mixer.music.stop()
        mixer.init()
        mixer.Channel(1).play(mixer.Sound("./mp3/english/select payment mode.mp3"))

def scanqrcode_sound(lang):
    mixer.Channel(1).set_volume(0.7)
    
    if(lang=="hindi"):
            playsound('./mp3/hindi/Hindi (Qr code)3.mp3')
    elif(lang=="telugu"):
        playsound('./mp3/telugu/Telugu Scan QR Code(3).mp3')
    elif(lang=="english"):
        tts = gtts.gTTS(text="Please Scan QR Code in any U P I App" , lang="en")
        tts.save("scanqr.mp3")
        playsound("scanqr.mp3", True)
        os.remove("scanqr.mp3")

def pleasewait_sound(lang):
    mixer.Channel(1).set_volume(0.7)
    
    if(lang=="hindi"):
            playsound('./mp3/hindi/Hindi (Please wait)4.mp3')
    elif(lang=="telugu"):
        playsound('./mp3/telugu/Telugu please wait(4).mp3')
    elif(lang=="english"):
        tts = gtts.gTTS(text="Please Wait" , lang="en")
        tts.save("wait.mp3")
        playsound("wait.mp3", True)
        os.remove("wait.mp3")

def success_sound(lang):
    mixer.Channel(1).set_volume(0.7)
    
    if(lang=="hindi"):
            playsound('./mp3/hindi/HIndi (payment successful)5.mp3')
    elif(lang=="telugu"):
        playsound('./mp3/telugu/Telugu payment successful(5).mp3')
    elif(lang=="english"):
        tts = gtts.gTTS(text="Payment Successfull" , lang="en")
        tts.save("success.mp3")
        playsound("success.mp3", True)
        os.remove("success.mp3")

def failed_sound(lang):
    mixer.Channel(1).set_volume(0.7)
    
    if(lang=="hindi"):
            playsound('./mp3/hindi/Hindi (transaction cancled)7.mp3')
    elif(lang=="telugu"):
        playsound('./mp3/telugu/Telugu transaction canceled(7).mp3')
    elif(lang=="english"):
        tts = gtts.gTTS(text="Transaction Canceled" , lang="en")
        tts.save("canceled.mp3")
        playsound("canceled.mp3", True)
        os.remove("canceled.mp3")

def dispense_sound(lang):
    mixer.Channel(1).set_volume(0.7)
    
    if(lang=="hindi"):
            playsound('./mp3/hindi/Hindi (dispencing coin)8.mp3')
    elif(lang=="telugu"):
        playsound('./mp3/telugu/Telugu please wait while dispensing coin(8).mp3')
    elif(lang=="english"):
        tts = gtts.gTTS(text="Please Wait While Dispensing Coin" , lang="en")
        tts.save("dispense.mp3")
        playsound("dispense.mp3", True)
        os.remove("dispense.mp3")

def print_sound(lang):
    mixer.Channel(1).set_volume(0.7)
    
    if(lang=="hindi"):
        playsound('./mp3/telugu/collect receipt.mp3')
    elif(lang=="telugu"):
        playsound('./mp3/telugu/collect receipt.mp3')
    elif(lang=="english"):
        tts = gtts.gTTS(text="Please Collect Your Receipt" , lang="en")
        tts.save("print.mp3")
        playsound("print.mp3", True)
        os.remove("print.mp3")

def thankyou_sound(lang):
    mixer.Channel(1).set_volume(0.7)
    
    if(lang=="hindi"):
            playsound('./mp3/hindi/Hindi (thankyou)9.mp3')
    elif(lang=="telugu"):
        playsound('./mp3/telugu/Telugu thank you(9).mp3')
    elif(lang=="english"):
        tts = gtts.gTTS(text="Thank you  Please Visit Again" , lang="en")
        tts.save("thankyou.mp3")
        playsound("thankyou.mp3", True)
        os.remove("thankyou.mp3")

def stop_sound():
    mixer.Channel(1).set_volume(0.7)
    
    try:
        # mixer.music.stop()
        mixer.Channel(1).stop()
        
    except:
        print("music stopped already")



def selectanypendant_sound(lang):
    mixer.Channel(1).set_volume(0.7)
    
    if(lang=="hindi"):
        tts = gtts.gTTS(text="Hindi Voice Over Required" , lang="en")
        tts.save("pendant.mp3")
        playsound("pendant.mp3", True)
        os.remove("pendant.mp3")
    elif(lang=="telugu"):
        tts = gtts.gTTS(text="Telugu Voice Over Required" , lang="en")
        tts.save("pendant.mp3")
        playsound("pendant.mp3", True)
        os.remove("pendant.mp3")
    elif(lang=="english"):
        tts = gtts.gTTS(text="Please Select any Pendant" , lang="en")
        tts.save("pendant.mp3")
        playsound("pendant.mp3", True)
        os.remove("pendant.mp3")

def selectoption_sound(lang):
    mixer.Channel(1).set_volume(0.7)
    
    if(lang=="hindi"):
        mixer.music.stop()
        mixer.init()
        mixer.Channel(1).play(mixer.Sound("./mp3/hindi/option hindi.mp3"))
    elif(lang=="telugu"):
        mixer.music.stop()
        mixer.init()
        mixer.Channel(1).play(mixer.Sound("./mp3/telugu/option telugu.mp3"))
    elif(lang=="english"):
        mixer.music.stop()
        mixer.init()
        mixer.Channel(1).play(mixer.Sound("./mp3/english/optionenglish.mp3"))

def buygold_sound(lang):
    mixer.Channel(1).set_volume(0.7)
    
    if(lang=="hindi"):
        mixer.music.stop()
        mixer.init()
        mixer.Channel(1).play(mixer.Sound("./mp3/hindi/Selected gold hindi.mp3"))
    elif(lang=="telugu"):
        mixer.music.stop()
        mixer.init()
        mixer.Channel(1).play(mixer.Sound("./mp3/telugu/Selected gold telugu.mp3"))
    elif(lang=="english"):
        mixer.music.stop()
        mixer.init()
        mixer.Channel(1).play(mixer.Sound("./mp3/english/Selected gold.mp3"))

def buysilver_sound(lang):
    mixer.Channel(1).set_volume(0.7)
    
    if(lang=="hindi"):
        mixer.music.stop()
        mixer.init()
        mixer.Channel(1).play(mixer.Sound("./mp3/hindi/Selected silver hindi.mp3"))
    elif(lang=="telugu"):
        mixer.music.stop()
        mixer.init()
        mixer.Channel(1).play(mixer.Sound("./mp3/telugu/Selected silver telugu.mp3"))
    elif(lang=="english"):
        mixer.music.stop()
        mixer.init()
        mixer.Channel(1).play(mixer.Sound("./mp3/english/Selected silver.mp3"))


def insertcard_sound(lang):
    mixer.Channel(1).set_volume(0.7)
    
    if(lang=="hindi"):
        mixer.music.stop()
        mixer.init()
        mixer.Channel(1).play(mixer.Sound("./mp3/hindi/insert card.mp3"))
    elif(lang=="telugu"):
        mixer.music.stop()
        mixer.init()
        mixer.Channel(1).play(mixer.Sound("./mp3/telugu/insercard.mp3"))
    elif(lang=="english"):
        mixer.music.stop()
        mixer.init()
        mixer.Channel(1).play(mixer.Sound("./mp3/english/insertcard.mp3"))

def test():
    mixer.Channel(1).set_volume(0.7)
    
    tts = gtts.gTTS(text="Insert your card" , lang="en")
    tts.save("langugae.mp3")
    playsound("langugae.mp3", True)
    # os.remove("langugae.mp3")

# test()


def welcome_sound():
    mixer.Channel(1).set_volume(0.7)
    
    
    mixer.init()
    # mixer.Channel(1).play(mixer.Sound("./mp3/intro.mp3")
    mixer.Channel(1).play(mixer.Sound("./mp3/intro.mp3"))
    







    


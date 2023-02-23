import sys
import os
import threading
from PyQt6.QtGui import QGuiApplication
from PyQt6.QtQml import QQmlApplicationEngine
from PyQt6.QtQuick import QQuickWindow

from PyQt6.QtQuick import QQuickWindow
from PyQt6.QtCore import QObject, pyqtSignal

import requests
import json

from time import gmtime, sleep, strftime, localtime



QQuickWindow.setSceneGraphBackend('software')
app = QGuiApplication(sys.argv)
engine = QQmlApplicationEngine()
engine.quit.connect(app.quit)

response = {}
def callapi():
    response = requests.get("https://api.goldsikka.com/api/goldatm/prices")
    print(response.json())
    return response


engine.load('./UI/test3.qml')




class Backend(QObject):

    def __init__(self):
        QObject.__init__(self)
    updated = pyqtSignal(str, arguments=['updater'])
    def updater(self, curr_time):
        response1 = callapi()
        myprice = response1.json()
        # myprice1 = json.loads(myprice)
        print(myprice["totalprice"])
        self.updated.emit(str(myprice["totalprice"]))
    def bootUp(self):
        t_thread = threading.Thread(target=self._bootUp)
        t_thread.daemon = True
        t_thread.start()
    def _bootUp(self):
        # while True:
            curr_time = strftime("%H:%M:%S", gmtime())
            # curr_time = response.json()
            print(curr_time)
            self.updater(curr_time)
            # sleep(3)

back_end = Backend()
engine.rootObjects()[0].setProperty('backend', back_end)
back_end.bootUp()




sys.exit(app.exec())
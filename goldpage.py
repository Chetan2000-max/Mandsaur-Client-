import sys
from PyQt5 import QtCore
from PyQt5.QtCore import *
from PyQt5.QtGui import *
from PyQt5.QtWidgets import QApplication, QWidget, QLayout, QBoxLayout, QVBoxLayout
from PyQt5.QtWebEngineWidgets import QWebEngineView

app = QApplication(sys.argv)
app.setStyleSheet("background-color: #1A2e22;")
mywidget = QWidget()
mywidget.setAutoFillBackground(False)
vbox = QVBoxLayout()
# vbox.setStyleSheet("background-color: #1A2e22;")
vbox.setContentsMargins(0,0,0,0)

view = QWebEngineView()
view.setStyleSheet("background-color: #1A2e22;")
view.setAutoFillBackground(False)
view.setStyleSheet("background-color: black")
view.load(QUrl('http://goldbharat.com/atmrates'))
view.width = 10
view.height = 10
view.setFixedWidth(1035)
view.setFixedHeight(625)
# view.setZoomFactor()
view.setWindowFlags(QtCore.Qt.WindowStaysOnTopHint)
# view.setWindowFlag(QtCore.Qt.AlignmentFlag(left))
view.setWindowFlag(QtCore.Qt.WindowType.FramelessWindowHint)

# topleftttt = app.desktop().availableGeometry().topLeft()

# qtRectangle = app.desktop().frameGeometry()
# centerPoint = app.desktop().availableGeometry().topLeft()
# qtRectangle.moveTopLeft(centerPoint)
windowww = app.desktop().availableGeometry()
app.desktop().move(windowww.top(), windowww.left())

vbox.addWidget(view)
# mywidget.setFixedHeight(100)
# mywidget.setFixedWidth(100)
mywidget.setLayout(vbox)
mywidget.setWindowFlags(QtCore.Qt.WindowStaysOnTopHint)
mywidget.setWindowFlag(QtCore.Qt.WindowType.FramelessWindowHint)
mywidget.setStyleSheet("background-color: #1A2e22;")
mywidget.move(-50,125)




def pageshow():
    # view.show()
    mywidget.show()

def pageclose():
    mywidget.close()
    # mywidget.show()


# from pyquery import PyQuery as pq
# d = pq(filename = 'index.html')
# print(d.text())
# print(d.attr("id",'gold_usd_ask'))
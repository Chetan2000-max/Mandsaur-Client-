import QtQuick
import QtQuick.Controls.Basic 

ApplicationWindow {
    id: root
    visible: true
    width: parent.width
    height: parent.height
    color: '#000000'
    visibility: Qt.WindowFullScreen
    // visibility: Window.FullScreen
    title: "Gold ATM"
    flags: Qt.FramelessWindowHint | Qt.Window
    property string currTime
    property QtObject backend 
    property QtObject setupfile

    StackView {
        id: stack
        initialItem: mycomp1
        anchors.fill: parent
    }
    Component{
        id: mycomp1
        //progress: real
        //status: enumeration
        //url: url
        //onCompleted: { }
        //onDestruction: { }
        Rectangle {
        id: rec1
        width: parent.width
        height: 150
        anchors.bottomMargin: 30
        anchors.topMargin: 30
        anchors.leftMargin: 100
        anchors.rightMargin: 100
        
        Image{
            id: image1
            width: 200
            height: 100
            anchors.verticalCenter: parent.verticalCenter
            anchors.leftMargin: 100
            source: '../dgbg.png'
            anchors.left: parent.left
        }
        
        Image{
            id: image2
            width: 200
            height: 100
            source: '../mkbg.png'
            anchors.rightMargin: 100
            anchors.verticalCenter: parent.verticalCenter
            anchors.right: parent.right

        }
        Button {
                text: "Push"
                onClicked: stack.push(mycomp2)
            }
        // Image {
        //     sourceSize.width: parent.width
        //     sourceSize.height: parent.height
        //     source: "../bg.jpg"
        //     fillMode: Image.PreserveAspectCrop
        // }
    }
    }
    
Component{
    id: mycomp2
 Rectangle {
        id: rec2
        anchors.fill: parent
        color: '#1A2e22'
        anchors.topMargin: 150
        Text {
            id: headingText
            text: '<h1>WELCOME TO GOLDSIKKA ATM</h1>'
            font.bold : bool
            font.pixelSize : 25
            color: '#fff'
            // anchors.top: button.bottom
            font.family: Constants.font.family
            anchors.horizontalCenter: parent.horizontalCenter
        }
    
        Image{
            anchors.top: headingText.bottom
            id: image3
            width: 330
            height: 150
            anchors.centerIn: rec2
            anchors.horizontalCenter: parent.horizontalCenter
            source: '../goldsikka.png'
        }
        Image{
            anchors.top: image3.bottom
            id: image4
            width: 300
            height: 150
            anchors.horizontalCenter: parent.horizontalCenter
            source: '../goldicon.png'
        }

        Button {
            id: clickhere
            width: 500
            height: 70
            text: '<font color="#000000"> Click here to Buy Gold >> </font>'
            highlighted: true
            flat: false
            palette.buttonText: "black"
            font.weight: Font.Bold
            // icon.source: "../icon.png"
            font.pointSize: 20
            icon.height: 14
            icon.width: 14
            checkable: true
            anchors.bottom: parent.bottom
            anchors.right: parent.right
            anchors.bottomMargin: 100
            anchors.rightMargin: -50
            background: Rectangle {
                color: "gold"
                border.width: 1
                border.color: "blue"
                radius: 10
            }

            Connections {
                
                onClicked: {
                        var component = Qt.createComponent("secondscreen.qml")
                        win = component.createObject(root)
                        win.show()
                        // setupfile.openfun()
                        
                    }
            }
        

        }

       


    }
}
   
    
    Rectangle {
        id: rec3
        anchors.verticalCenter: parent.verticalCenter
        color: '#1A2e22'
        anchors.topMargin: 150
         Text {
            id: priceHead
            text: '<h5>Live Price / Gram</h1>'
            font.bold : bool
            font.pixelSize : 25
            color: '#fff'
            // anchors.top: button.bottom
            font.family: Constants.font.family
            leftPadding: 100
        }
        AnimatedImage { 
            id: animation
            width: 50
            height: 50
            anchors.bottomMargin: 50
            source: "../pricedot.gif" 
            anchors.left: priceHead.right
            }

        Text {
            id: price
            text: "₹ "+currTime
            font.bold : bool
            font.pixelSize : 25
            color: 'gold'
            anchors.top: priceHead.bottom
            font.family: Constants.font.family
            leftPadding: 100
        }
    }

     Connections {
        target: backend
        function onUpdated(msg) {
            currTime = msg;
        }
    }
}

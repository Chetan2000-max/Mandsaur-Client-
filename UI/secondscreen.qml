// import QtQuick
// import QtQuick.Controls.Basic 

import QtQuick 2.11
import QtQuick.Controls 2.4
import QtQuick.Layouts 1.3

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
        // Image {
        //     sourceSize.width: parent.width
        //     sourceSize.height: parent.height
        //     source: "../bg.jpg"
        //     fillMode: Image.PreserveAspectCrop
        // }
    }

// apibanking@icicibank.com


    Rectangle {
        id: rec2
        anchors.fill: parent
        color: '#1A2e22'
        anchors.topMargin: 150

        Text {
                id: selecthead
                anchors.top: cardimage1.bottom
                text: '<h3>SELECT GRAMS AND PRESS CONTINUE</h3>'
                font.bold : bool
                anchors.topMargin: 10
                anchors.leftMargin: 10
                leftPadding: 30
                bottomPadding: 30
                font.pixelSize : 25
                color: '#fff'
                // anchors.top: button.bottom
                font.family: Constants.font.family
            
                
            }
        GridLayout {
            anchors.top: selecthead.bottom
            id : grid
            anchors.fill: parent
            rows    : 10
            columns : 10  
            anchors.leftMargin: 30
            anchors.topMargin: 70     
            property double colMulti : grid.width / grid.columns
            property double rowMulti : grid.height / grid.rows
            function prefWidth(item){
                return colMulti * item.Layout.columnSpan
            }
            function prefHeight(item){
                return rowMulti * item.Layout.rowSpan
            }

            Rectangle {
                id: leftrec
                color: '#1A2e22'
                width: rec2.width/10*7
                Layout.rowSpan   : 10
                Layout.columnSpan: 8
                Layout.preferredWidth  : grid.prefWidth(this)
                Layout.preferredHeight : grid.prefHeight(this)
                
                GridLayout {
                    id : grid2
                    anchors.fill: leftrec.width
                    width: leftrec.width
                    rows    : 5
                    columns : 12
                    property double colMulti1 : grid.width / grid.columns
                    property double rowMulti1 : grid.height / grid.rows
                    function prefWidth1(item){
                        return colMulti1 * item.Layout.columnSpan
                    }
                    function prefHeight1(item){
                        return rowMulti1 * item.Layout.rowSpan
                    }
                    Rectangle{
                        id: cardrec1
                        Layout.rowSpan   : 5
                        width: grid2.width/4
                        Layout.preferredWidth  : grid2.prefWidth1(this)
                        Layout.preferredHeight : grid2.prefHeight1(this)
                        color: '#1A2e22'
                        Image{
                            id: cardimage1
                            width: 125
                            height: 225
                            source: '../goldbar.png'
                            anchors.horizontalCenter: parent.horizontalCenter
                        }
                        Text {
                            id: price1
                            anchors.top: cardimage1.bottom
                            text: '<h5>2850</h5>'
                            font.bold : bool
                            anchors.topMargin: 10
                            font.pixelSize : 25
                            color: '#fff'
                            // anchors.top: button.bottom
                            font.family: Constants.font.family
                            anchors.horizontalCenter: parent.horizontalCenter
                        }
                    }
                    Rectangle{
                        id: cardrec2
                        Layout.rowSpan   : 5
                        width: grid2.width/4
                        Layout.preferredWidth  : grid2.prefWidth1(this)
                        Layout.preferredHeight : grid2.prefHeight1(this)
                        color: '#1A2e22'
                        Image{
                            id: cardimage2
                            width: 125
                            height: 225
                            source: '../goldbar.png'
                            anchors.horizontalCenter: parent.horizontalCenter
                        }
                        Text {
                            id: price2
                            anchors.top: cardimage2.bottom
                            text: '<h5>2850</h5>'
                            font.bold : bool
                            anchors.topMargin: 10
                            font.pixelSize : 25
                            color: '#fff'
                            // anchors.top: button.bottom
                            font.family: Constants.font.family
                            anchors.horizontalCenter: parent.horizontalCenter
                        }
                    }
                    Rectangle{
                        id: cardrec3
                        Layout.rowSpan   : 5
                        width: grid2.width/4
                        Layout.preferredWidth  : grid2.prefWidth1(this)
                        Layout.preferredHeight : grid2.prefHeight1(this)
                        color: '#1A2e22'
                        Image{
                            id: cardimage3
                            width: 125
                            height: 225
                            source: '../goldbar.png'
                            anchors.horizontalCenter: parent.horizontalCenter
                        }
                        Text {
                            id: price3
                            anchors.top: cardimage3.bottom
                            text: '<h5>2850</h5>'
                            font.bold : bool
                            anchors.topMargin: 10
                            font.pixelSize : 25
                            anchors.horizontalCenter: parent.horizontalCenter
                            color: '#fff'
                            // anchors.top: button.bottom
                            font.family: Constants.font.family
                        }
                    }
                    Rectangle{
                        id: cardrec4
                        Layout.rowSpan   : 5
                        width: grid2.width/4
                        Layout.preferredWidth  : grid2.prefWidth1(this)
                        Layout.preferredHeight : grid2.prefHeight1(this)
                        color: '#1A2e22'
                        Image{
                            id: cardimage4
                            width: 125
                            anchors.horizontalCenter: parent.horizontalCenter
                            height: 225
                            source: '../goldbar.png'
                        }
                        Text {
                            id: price4
                            anchors.top: cardimage4.bottom
                            text: '<h5>2850</h5>'
                            font.bold : bool
                            anchors.topMargin: 10
                            anchors.horizontalCenter: parent.horizontalCenter
                            font.pixelSize : 25
                            color: '#fff'
                            // anchors.top: button.bottom
                            font.family: Constants.font.family
                        }
                    }                      
                }
                GridLayout {
                    id : grid3
                    anchors.fill: leftrec.width
                    width: leftrec.width
                    rows    : 5
                    columns : 12
                    anchors.topMargin: 20
                    anchors.top: grid2.bottom
                    property double colMulti1 : grid.width / grid.columns
                    property double rowMulti1 : grid.height / grid.rows
                    function prefWidth1(item){
                        return colMulti1 * item.Layout.columnSpan
                    }
                    function prefHeight1(item){
                        return rowMulti1 * item.Layout.rowSpan
                    }
                    Rectangle{
                        id: cardrec5
                        Layout.rowSpan   : 5
                        width: grid2.width/4
                        Layout.preferredWidth  : grid2.prefWidth1(this)
                        Layout.preferredHeight : grid2.prefHeight1(this)
                        color: '#1A2e22'
                        Image{
                            id: cardimage5
                            width: 125
                            height: 225
                            source: '../goldbar.png'
                            anchors.horizontalCenter: parent.horizontalCenter
                        }
                        Text {
                            id: price5
                            anchors.top: cardimage5.bottom
                            text: '<h5>2850</h5>'
                            font.bold : bool
                            anchors.topMargin: 10
                            font.pixelSize : 25
                            color: '#fff'
                            // anchors.top: button.bottom
                            font.family: Constants.font.family
                            anchors.horizontalCenter: parent.horizontalCenter
                        }
                    }
                    Rectangle{
                        id: cardrec6
                        Layout.rowSpan   : 5
                        width: grid2.width/4
                        Layout.preferredWidth  : grid2.prefWidth1(this)
                        Layout.preferredHeight : grid2.prefHeight1(this)
                        color: '#1A2e22'
                        Image{
                            id: cardimage6
                            width: 125
                            height: 225
                            source: '../goldbar.png'
                            anchors.horizontalCenter: parent.horizontalCenter
                        }
                        Text {
                            id: price6
                            anchors.top: cardimage6.bottom
                            text: '<h5>2850</h5>'
                            font.bold : bool
                            anchors.topMargin: 10
                            font.pixelSize : 25
                            color: '#fff'
                            // anchors.top: button.bottom
                            font.family: Constants.font.family
                            anchors.horizontalCenter: parent.horizontalCenter
                        }
                    }
                    Rectangle{
                        id: cardrec7
                        Layout.rowSpan   : 5
                        width: grid2.width/4
                        Layout.preferredWidth  : grid2.prefWidth1(this)
                        Layout.preferredHeight : grid2.prefHeight1(this)
                        color: '#1A2e22'
                        Image{
                            id: cardimage7
                            width: 125
                            height: 225
                            source: '../goldbar.png'
                            anchors.horizontalCenter: parent.horizontalCenter
                        }
                        Text {
                            id: price7
                            anchors.top: cardimage7.bottom
                            text: '<h5>2850</h5>'
                            font.bold : bool
                            anchors.topMargin: 10
                            font.pixelSize : 25
                            anchors.horizontalCenter: parent.horizontalCenter
                            color: '#fff'
                            // anchors.top: button.bottom
                            font.family: Constants.font.family
                        }
                    }
                    Rectangle{
                        id: cardrec8
                        Layout.rowSpan   : 5
                        width: grid2.width/4
                        Layout.preferredWidth  : grid2.prefWidth1(this)
                        Layout.preferredHeight : grid2.prefHeight1(this)
                        color: '#1A2e22'
                        Image{
                            id: cardimage8
                            width: 125
                            anchors.horizontalCenter: parent.horizontalCenter
                            height: 225
                            source: '../goldbar.png'
                        }
                        Text {
                            id: price8
                            anchors.top: cardimage8.bottom
                            text: '<h5>2850</h5>'
                            font.bold : bool
                            anchors.topMargin: 10
                            anchors.horizontalCenter: parent.horizontalCenter
                            font.pixelSize : 25
                            color: '#fff'
                            // anchors.top: button.bottom
                            font.family: Constants.font.family
                        }
                    }                      
                }
            }

            Rectangle {
                id: rightrec
                width: parent.width/10*3
                anchors.left : leftrec.right
                Layout.rowSpan   : 10
                Layout.columnSpan: 2
                color: '#1A2e22'
                Layout.preferredWidth  : grid.prefWidth(this)
                Layout.preferredHeight : grid.prefHeight(this)
                GridLayout {
                    id : grid4
                    anchors.fill: parent
                    rows    : 10
                    columns : 10      
                    property double colMulti : grid.width / grid.columns
                    property double rowMulti : grid.height / grid.rows
                    function prefWidth(item){
                        return colMulti * item.Layout.columnSpan
                    }
                    function prefHeight(item){
                        return rowMulti * item.Layout.rowSpan
                    }
                    Rectangle {
                        color: '#1A2e22'
                        id: right1
                        Layout.rowSpan   : 5
                        Layout.columnSpan: 10
                        Layout.preferredWidth  : grid4.prefWidth(this)
                        Layout.preferredHeight : grid4.prefHeight(this)
                        Button {
                            id: clickhere1
                            anchors.verticalCenter: parent.verticalCenter                            
                            text: '<font color="#000000"> Continue >> </font>'
                            highlighted: true
                            flat: false
                            padding: 25
                            width: parent.width/10*2
                            palette.buttonText: "black"
                            font.weight: Font.Bold
                            // icon.source: "../icon.png"
                            font.pointSize: 20
                            icon.height: 14
                            icon.width: 14
                            checkable: true
                            background: Rectangle {
                                color: "gold"
                                border.width: 1
                                border.color: "blue"
                                radius: 10
                            }
                        }
                    }
                    Rectangle {
                        id: right2
                        color: '#1A2e22'
                        Layout.rowSpan   : 5
                        Layout.columnSpan: 10
                        Layout.preferredWidth  : grid4.prefWidth(this)
                        Layout.preferredHeight : grid4.prefHeight(this)
                        Button {
                            id: clickhere2
                            anchors.verticalCenter: parent.verticalCenter                            
                            text: '<font color="#000000"> Back </font>'
                            highlighted: true
                            flat: false
                            padding: 25
                            width: parent.width/10*2
                            palette.buttonText: "black"
                            font.weight: Font.Bold
                            // icon.source: "../icon.png"
                            font.pointSize: 20
                            icon.height: 14
                            icon.width: 14
                            checkable: true
                            background: Rectangle {
                                color: "gold"
                                border.width: 1
                                border.color: "blue"
                                radius: 10
                            }

                            Connections {
                                onClicked: {
                                        var component = Qt.createComponent("main.qml")
                                        win = component.createObject(root)
                                        win.show()
                                    }
                            }
                        }
                    }
                }
            }
        }
    }

  
   
    
}





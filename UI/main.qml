import QtQuick
import QtQuick.Controls 
import QtQuick.Layouts 1.3


ApplicationWindow {
    id: root
    visible: true
    width: parent.width
    height: parent.height
    color: '#1A2e22'
    // visibility: Qt.WindowFullScreen
    visibility: Window.FullScreen
    title: "GOLDSIKKA"
    flags: Qt.FramelessWindowHint | Qt.Window
    property string currTime
    property string silverprice
    property string check_internet_status
    property string unitcolor
    property QtObject backend
    property string lockprice
    property string selectedprice : "reddy"
    property string selected_taxamount : "reddy"
    property bool lockstatus: false
    property string language : "english"

    StackView {
        id: stack
        initialItem: firstscreen
        // initialItem: languagescreen
        anchors.fill: parent
    }  



    Component {
        id: firstscreen

        Item {
            width: parent.width
            height: parent.height

            Grid{
                id: grid0
                anchors.fill: parent
                rows : 10
                columns: 12
                width: parent.width
                height: parent.height
                property double colMulti : grid0.width / grid0.columns
                property double rowMulti : grid0.height / grid0.rows
                function prefWidth(item){
                    return colMulti * item.Layout.columnSpan
                }
                function prefHeight(item){
                    return rowMulti * item.Layout.rowSpan
                }

                Rectangle{
                    id: toprec
                    Layout.rowSpan   : 2
                    Layout.columnSpan: 2
                    width: parent.width
                    height: 100
                    Layout.preferredWidth  : grid0.prefWidth(this)
                    Layout.preferredHeight : grid0.prefHeight(this)
                    color: '#1A2e22'
                    Text {
                            id: headingText
                            text: '<h1>WELCOME TO GOLD ATM</h1>'
                            font.bold : bool
                            font.pixelSize : 25
                            color: '#FFD700'
                            font.family: Constants.font.family
                            anchors.centerIn: toprec
                            topPadding: 50
                             
                        }

                        Image{
                            id: nobadicon
                            width: 80
                            height: 80
                            anchors.left: toprec.left
                            anchors.topMargin: 10
                            anchors.leftMargin: 30
                            source: '../assets/nobadgold.png' 
                        }

                        Text {
                            id: headingTex1t
                            text: 'A Goldsikka Initiative'
                            font.bold : bool
                            font.pixelSize : 10
                            color: '#FFD700'
                            font.family: Constants.font.family
                            anchors.top: nobadicon.bottom
                            topPadding: 5
                            leftPadding: 30
                             
                        }

                   Image{
                            id: gslogo1
                            width: 155
                            height: 80
                            anchors.right: toprec.right
                            anchors.rightMargin: 30
                            anchors.topMargin: 10
                            source: '../assets/gslogobottom.png' 
                        }

                }

                GridLayout {
                    anchors.top: toprec.bottom
                    id : grid
                    anchors.fill: parent
                    rows    : 10
                    columnSpacing: 0
                    columns : 16
                    width: parent.width
                    Layout.rowSpan   : 8
                    Layout.columnSpan: 2
                    Layout.preferredWidth  : grid0.prefWidth(this)
                    Layout.preferredHeight : grid0.prefHeight(this)
                    anchors.topMargin: 150     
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
                        Layout.rowSpan   : 10
                        Layout.columnSpan: 13
                        Layout.preferredWidth  : grid.prefWidth(this)
                        Layout.preferredHeight : grid.prefHeight(this)

                        Rectangle {
                            id: pricerechome
                            visible: false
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
                                topPadding: -8
                            }
                            AnimatedImage { 
                                id: animation
                                width: 30
                                height: 30
                                source: "../live-price.gif" 
                                anchors.left: priceHead.right 
                                anchors.leftMargin: 10
                            }

                            Text {
                                id: price
                                text: "₹"+currTime
                                font.bold : bool
                                font.pixelSize : 25
                                color: unitcolor
                                anchors.top: priceHead.bottom
                                font.family: Constants.font.family
                                leftPadding: 100
                            }

                            Timer{
                                id: timer
                                interval: 500
                                running: true
                                repeat: true
                                onTriggered: price.opacity = price.opacity === 0 ? 1 : 0
                            }
                        }
                        
                    }
                                

                    Rectangle {
                        id: rightrec
                        color: '#1A2e22'
                        Layout.rowSpan   : 10
                        Layout.columnSpan: 3
                        Layout.preferredWidth  : grid.prefWidth(this)
                        Layout.preferredHeight : grid.prefHeight(this)

                        Image{
                            width: 10
                            height: 100
                            source: '../assets/goldbg.jpg'
                        }

                        GridLayout {
                            id : grid11
                            anchors.fill: rightrec
                            rows    : 12
                            columns : 10
                            width: rightrec.width 
                            height: rightrec.height  
                            property double colMulti : grid11.width / grid11.columns
                            property double rowMulti : grid11.height / grid11.rows
                            function prefWidth(item){
                                return colMulti * item.Layout.columnSpan
                            }
                            function prefHeight(item){
                                return rowMulti * item.Layout.rowSpan
                            }

                            // Rectangle {
                            //     id: right0rec
                            //     color: '#1A2e22'
                            //     Layout.rowSpan   : 3
                            //     Layout.columnSpan: 10
                            //     Layout.preferredWidth  : grid11.prefWidth(this)
                            //     Layout.preferredHeight : grid11.prefHeight(this)

                            // }

                            

                            Rectangle {
                                id: right2rec
                                color: '#1A2e22'
                                Layout.rowSpan   : 8
                                Layout.columnSpan: 10
                                Layout.preferredWidth  : grid11.prefWidth(this)
                                Layout.preferredHeight : grid11.prefHeight(this)

                                Image{
                                    width: 5
                                    height: right2rec.height+30
                                    source: '../assets/goldbg.jpg'
                                    anchors.left: right2rec.left
                                    anchors.leftMargin: -50
                                }

                                Image{
                                    id: image4
                                    anchors.topMargin: 50
                                    anchors.centerIn: parent
                                    width: 200
                                    height: 200
                                    source: '../goldicon.png'
                                }   
                            }

                            Rectangle {
                                id: right3rec
                                color: '#1A2e22'
                                Layout.rowSpan   : 4
                                Layout.columnSpan: 10
                                Layout.preferredWidth  : grid11.prefWidth(this)-60
                                Layout.preferredHeight : grid11.prefHeight(this)

                                Image{
                                    width: 5
                                    height: right3rec.height
                                    source: '../assets/goldbg.jpg'
                                    anchors.left: right3rec.left
                                    anchors.leftMargin: -50
                                }

                                     Text {
                            id: lockprice_text
                            objectName: "lockprice_text"
                            visible: false
                            text: ''
                            onTextChanged: {
                                lockprice = lockprice_text.text
                                // currTime = lockprice_text
                                console.log(currTime, " now")
                                console.log("shdbhjdsv sdhababsdhfbhasudf ashdcbbasdbcbasdcchcvsdcubsdcuabvsduc")
                            }
                        }
                        
                        TextField {
                            id: counttimer
                            objectName: "counttimer"
                            visible: false
                            text: 'hgchj'
                            onTextChanged: {
                                stack.clear()
                                stack.push(firstscreen, StackView.Immediate)
                                lockstatus = false
                                backend.pricespage("show")
                            }
                        }
                       
                                Button {
                                    id: clickhere
                                    anchors.topMargin: 30
                                    width: 300
                                    height: 70
                                    text: '<font color="#000000"> Click here to Continue </font>'
                                    highlighted: true
                                    flat: false
                                    palette.buttonText: "black"
                                    font.weight: Font.Bold
                                    // icon.source: "../icon.png"
                                    font.pointSize: 15
                                    icon.height: 14
                                    icon.width: 14
                                    checkable: true
                                    anchors.right: parent.right
                                    anchors.rightMargin: -80
                                    background: Rectangle {
                                        color: "gold"
                                        border.width: 1
                                        border.color: "blue"
                                        radius: 10
                                    }

                                    Connections {
                                        onClicked: {
                                            if(true){
                                                var transstatus = backend.check_transaction_status("jfhgv")
                                                console.log(transstatus)
                                            }
                                            // backend.pricespage("hide")
                                            // backend.play_trigger("welcome", "cbghb")
                                            // backend.count_trigger("cgc")
                                            // // backend.lockprice_trigger(currTime)
                                            // lockprice = currTime
                                            // stack.push(languagescreen, StackView.Immediate)
                                            // console.log(currTime, silverprice)
                                        }
                                    }
                                }  

                                TextField{
                        id: transtrig
                        objectName: "transtrig"
                        text: 'hgfxdghj'
                        visible: false
                        onTextChanged: {
                            console.log("qml trans status ",transtrig.text)
                            if(transtrig.text == "True" || transtrig.text == "true"){
                                backend.pricespage("hide")
                                backend.play_trigger("welcome", "cbghb")
                                backend.count_trigger("cgc")
                                // backend.lockprice_trigger(currTime)
                                lockprice = currTime
                                stack.push(languagescreen, StackView.Immediate)
                                console.log(currTime, silverprice)
                                backend.checkstock_trigger("gold")
                            }
                           else{
                             console.log("qml trans status ",transtrig.text)
                           }
                        }
                    }


                                GridLayout {
                                    id : grid122                                    
                                    rows    : 12
                                    columns : 10
                                    width: right3rec.width
                                    height: 80
                                    anchors.bottom: right3rec.bottom 
                                    anchors.bottomMargin: 30
                                    property double colMulti : grid122.width / grid122.columns
                                    property double rowMulti : grid122.height / grid122.rows
                                    function prefWidth(item){
                                        return colMulti * item.Layout.columnSpan
                                    }
                                    function prefHeight(item){
                                        return rowMulti * item.Layout.rowSpan
                                    }

                                    Rectangle{
                                        id: right3recbottom1
                                        Layout.rowSpan   : 12
                                        Layout.columnSpan: 5
                                        color: '#1A2e22'
                                        Layout.preferredWidth  : grid122.prefWidth(this)
                                        Layout.preferredHeight : grid122.prefHeight(this)

                                        Image{                                 
                                            width: 100
                                            height: 70
                                            source: '../dgbg.png'
                                            anchors.centerIn: right3recbottom1
                                            
                                        }
                                    }
                                     

                                Image{
                                    Layout.rowSpan   : 12
                                        Layout.columnSpan: 5
                                        Layout.preferredWidth  : grid122.prefWidth(this)+30
                                        Layout.preferredHeight : grid122.prefHeight(this)

                                    width: 100
                                    height: 70
                                    source: '../mkbg.png'
                                    anchors.right: right3rec.right
                                    anchors.leftMargin: 0
                                    anchors.bottom: right3rec.bottom
                                }  
                        }               
                            }
                        }

                       

                        Connections {
                            target: backend
                            function onUpdated(msg, msg1, msg2) {
                                currTime = msg;
                                unitcolor = msg1;
                                silverprice = msg2;
                                language = ""
                                backend.pricespage("show")
                                if(!lockstatus){
                                    // lockprice = currTime
                                    selectedprice = '0'
                                    selected_taxamount = '0'
                                    lockstatus = true
                                    language = "hindi"
                                }
                            }
                        }
                    }         }

                }
            }

        }
    
    

                                                                                                                                    

    Component {

        id: languagescreen

        Item {
            id: languageitem
            width: parent.width
            height: parent.height

            Rectangle {
                id: rec1
                width: parent.width
                height: 80
                color: '#1A2e22'
                anchors.bottomMargin: 30
                anchors.topMargin: 30
                anchors.leftMargin: 100 
                anchors.rightMargin: 100

                
                
                Image{
                    id: image2
                    width: 155
                    height: 60
                    source: '../assets/gslogo.png'
                    anchors.rightMargin: 100
                    anchors.verticalCenter: parent.verticalCenter
                    anchors.right: parent.right
                }

                Image{
                    width: parent.width
                    height: 5
                    anchors.topMargin: 20
                    anchors.top: image2.bottom
                    source: '../assets/goldline.png'
                    fillMode: Image.PreserveAspectCrop
                    clip: true
                }

                // Text {
                //             id: headlocktxt
                //             text: '<h2>Lock Price : Rs.'+lockprice+'</h2>'
                //             font.bold : bool
                //             font.pixelSize : 25
                //             color: '#fff'
                //             leftPadding: 50
                //             topPadding: 50
                //             // anchors.top: button.bottom
                //             font.family: Constants.font.family
                            
                //             anchors.verticalCenter: parent.verticalCenter
                            
                           
                //         }
                // Image {
                //     sourceSize.width: parent.width
                //     sourceSize.height: parent.height
                //     source: "../bg.jpg"
                //     fillMode: Image.PreserveAspectCrop
                // }
            }

            GridLayout {
                    anchors.top: rec1.bottom
                    id : grid
                    anchors.fill: parent
                    rows    : 10
                    columnSpacing: 0
                    columns : 12
                    width: parent.width
                    anchors.topMargin: 150     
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
                        Layout.rowSpan   : 10
                        Layout.columnSpan: 4
                        Layout.preferredWidth  : grid.prefWidth(this)
                        Layout.preferredHeight : grid.prefHeight(this)

                        Button {
                                id: backbtn
                                height: 70
                                anchors.bottomMargin: 30
                                anchors.bottom: parent.bottom                            
                                text: '<font color="#000000"> Back </font>'
                                highlighted: true
                                flat: false
                                padding: 25
                                width: parent.width/3*2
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
                                        stack.pop(StackView.Immediate)
                                        backend.play_trigger("stop", "immediate")
                                        backend.pricespage("show")
                                        backend.stopcounter("gg")

                                    }
                                    // onClicked: {
                                    //         var component = Qt.createComponent("main.qml")
                                    //         win = component.createObject(root)
                                    //         win.show()
                                    //     }
                                }
                            }
                    }

                    Rectangle {
                        id: middlerec
                        color: '#1A2e22'
                        Layout.rowSpan   : 10
                        Layout.columnSpan: 4
                        Layout.preferredWidth  : grid.prefWidth(this)
                        Layout.preferredHeight : grid.prefHeight(this)
                        Text {
                            id: headingText
                            text: '<h2>Select Language</h2>'
                            font.bold : bool
                            font.pixelSize : 25
                            color: '#fff'
                            topPadding: 50
                            // anchors.top: button.bottom
                            font.family: Constants.font.family
                            anchors.horizontalCenter: parent.horizontalCenter
                           
                        }
                    }

                    Rectangle {
                        id: rightrec
                        color: '#1A2e22'
                        Layout.rowSpan   : 10
                        Layout.columnSpan: 4
                        Layout.preferredWidth  : grid.prefWidth(this)
                        Layout.preferredHeight : grid.prefHeight(this)

                        GridLayout {
                            anchors.top: rec1.bottom
                            id : grid11
                            anchors.fill: parent
                            rows    : 12
                            columns : 10
                            width: rightrec.width   
                            property double colMulti : grid11.width / grid11.columns
                            property double rowMulti : grid11.height / grid11.rows
                            function prefWidth(item){
                                return colMulti * item.Layout.columnSpan
                            }
                            function prefHeight(item){
                                return rowMulti * item.Layout.rowSpan
                            }

                            Rectangle {
                                id: right1rec
                                color: '#1A2e22'
                                Layout.rowSpan   : 4
                                Layout.columnSpan: 10
                                Layout.preferredWidth  : grid11.prefWidth(this)
                                Layout.preferredHeight : grid11.prefHeight(this)

                                Button {
                                    id: creditcardbtn
                                    height: 70
                                    anchors.bottomMargin: 30
                                    anchors.rightMargin: -10
                                    anchors.verticalCenter: parent.verticalCenter  
                                    anchors.right: parent.right                         
                                    text: '<font color="#000000"> English </font>'
                                    highlighted: true
                                    flat: false
                                    padding: 25
                                    width: parent.width/3*2+10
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
                                            language = "english"
                                            backend.play_trigger("option", language)
                                            // backend.count_trigger("cgc")
                                            stack.push(productsscreen, StackView.Immediate)
                                            backend.count_trigger("cgc")

                                        }
                                        // onClicked: {
                                        //         var component = Qt.createComponent("main.qml")
                                        //         win = component.createObject(root)
                                        //         win.show()
                                        //     }
                                    }
                                }
                            }

                            Rectangle {
                                id: right2rec
                                color: '#1A2e22'
                                Layout.rowSpan   : 4
                                Layout.columnSpan: 10
                                Layout.preferredWidth  : grid11.prefWidth(this)
                                Layout.preferredHeight : grid11.prefHeight(this)

                                Button {
                                    id: debitcardbtn
                                    height: 70
                                    anchors.bottomMargin: 30
                                    anchors.rightMargin: -10
                                    anchors.verticalCenter: parent.verticalCenter  
                                    anchors.right: parent.right                         
                                    text: '<font color="#000000"> Hindi </font>'
                                    highlighted: true
                                    flat: false
                                    padding: 25
                                    width: parent.width/3*2+10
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
                                            language = "hindi"
                                            backend.play_trigger("option", language)
                                            stack.push(productsscreen, StackView.Immediate)
                                            backend.count_trigger("cgc")
                                        }
                                        // onClicked: {
                                        //         var component = Qt.createComponent("main.qml")
                                        //         win = component.createObject(root)
                                        //         win.show()
                                        //     }
                                    }
                                }
                            }
                            Rectangle {
                                id: right3rec
                                color: '#1A2e22'
                                Layout.rowSpan   : 4
                                Layout.columnSpan: 10
                                Layout.preferredWidth  : grid11.prefWidth(this)
                                Layout.preferredHeight : grid11.prefHeight(this)

                                Button {
                                    id: scanqrcodebtn
                                    height: 70
                                    anchors.bottomMargin: 30
                                    anchors.rightMargin: -10
                                    anchors.verticalCenter: parent.verticalCenter  
                                    anchors.right: parent.right                         
                                    text: '<font color="#000000"> Telugu </font>'
                                    highlighted: true
                                    flat: false
                                    padding: 25
                                    width: parent.width/3*2+10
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
                                            language = "telugu"
                                            backend.play_trigger("option", language)
                                            stack.push(productsscreen, StackView.Immediate)
                                            backend.count_trigger("cgc")

                                        }
                                        // onClicked: {
                                        //         var component = Qt.createComponent("main.qml")
                                        //         win = component.createObject(root)
                                        //         win.show()
                                        //     }
                                    }
                                }
                            }
                        }
                    }
            }


        }
    }

    Component {

        id: productsscreen

        Item {
            id: productsitem
            width: parent.width
            height: parent.height

            Component.onCompleted: {
            // backend.play_trigger("selectgrams", language)
            // backend.capture_trigger("Start")

            if(language == "hindi"){
                goldbtn.text = "<font color='#000000'> सोना खरीदें </font>"
                silverbtn.text = "<font color='#000000'> चांदी खरीदें </font>"
                pendantsbtn.text = "<font color='#000000'> पेंडेंट खरीदें </font>"
                backbtn.text = "<font color='#000000'> पीछे </font>"
            }else if(language == "english"){
                goldbtn.text = "<font color='#000000'> Buy Gold  </font>"
                silverbtn.text = "<font color='#000000'> Buy Silver  </font>"
                pendantsbtn.text = "<font color='#000000'> Buy Pendants  </font>"
                backbtn.text = "<font color='#000000'> Back </font>"
                    
            }else if(language == "telugu"){
                goldbtn.text = "<font color='#000000'> బంగారం కొనండి </font>"
                silverbtn.text = "<font color='#000000'> వెండి కొనండి </font>"
                pendantsbtn.text = "<font color='#000000'> లాకెట్టు కొనండి </font>"
                backbtn.text = "<font color='#000000'> వెనుకకు </font>"
                    
            }
            
        }

            Rectangle {
                id: rec1
                width: parent.width
                height: 80
                color: '#1A2e22'
                anchors.bottomMargin: 30
                anchors.topMargin: 30
                anchors.leftMargin: 100 
                anchors.rightMargin: 100
                
                // Image{
                //     id: image1
                //     width: 200
                //     height: 100
                //     anchors.verticalCenter: parent.verticalCenter
                //     anchors.leftMargin: 100
                //     source: '../dgbg.png'
                //     anchors.left: parent.left
                // }
                
                Image{
                    id: image2
                    width: 155
                    height: 60
                    source: '../assets/gslogo.png'
                    anchors.rightMargin: 100
                    anchors.verticalCenter: parent.verticalCenter
                    anchors.right: parent.right
                }

                Image{
                    width: parent.width
                    height: 5
                    anchors.topMargin: 20
                    anchors.top: image2.bottom
                    source: '../assets/goldline.png'
                    fillMode: Image.PreserveAspectCrop
                    clip: true
                }
                // Image {
                //     sourceSize.width: parent.width
                //     sourceSize.height: parent.height
                //     source: "../bg.jpg"
                //     fillMode: Image.PreserveAspectCrop
                // }
            }

            GridLayout {
                    anchors.top: rec1.bottom
                    id : grid
                    anchors.fill: parent
                    rows    : 10
                    columnSpacing: 0
                    columns : 12
                    width: parent.width
                    anchors.topMargin: 150     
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
                        Layout.rowSpan   : 10
                        Layout.columnSpan: 4
                        Layout.preferredWidth  : grid.prefWidth(this)
                        Layout.preferredHeight : grid.prefHeight(this)

                        Button {
                                id: backbtn
                                height: 70
                                anchors.bottomMargin: 30
                                anchors.bottom: parent.bottom                            
                                text: ''
                                highlighted: true
                                flat: false
                                padding: 25
                                width: parent.width/3*2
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
                                    onClicked: 
                                    {
                                        backend.play_trigger("stop", "immediate")
                                        stack.pop(StackView.Immediate)
                                        backend.count_trigger("cgc")
                                    }
                                    // onClicked: {
                                    //         var component = Qt.createComponent("main.qml")
                                    //         win = component.createObject(root)
                                    //         win.show()
                                    //     }
                                }
                            }
                    }

                    Rectangle {
                        id: middlerec
                        color: '#1A2e22'
                        Layout.rowSpan   : 10
                        Layout.columnSpan: 4
                        Layout.preferredWidth  : grid.prefWidth(this)
                        Layout.preferredHeight : grid.prefHeight(this)
                        Text {
                            id: headingText
                            text: '<h2>Select an Option</h2>'
                            font.bold : bool
                            font.pixelSize : 25
                            color: '#fff'
                            topPadding: 50
                            // anchors.top: button.bottom
                            font.family: Constants.font.family
                            anchors.horizontalCenter: parent.horizontalCenter
                           
                        }
                    }

                    Rectangle {
                        id: rightrec
                        color: '#1A2e22'
                        Layout.rowSpan   : 10
                        Layout.columnSpan: 4
                        Layout.preferredWidth  : grid.prefWidth(this)
                        Layout.preferredHeight : grid.prefHeight(this)

                        GridLayout {
                            anchors.top: rec1.bottom
                            id : grid11
                            anchors.fill: parent
                            rows    : 12
                            columns : 10
                            width: rightrec.width   
                            property double colMulti : grid11.width / grid11.columns
                            property double rowMulti : grid11.height / grid11.rows
                            function prefWidth(item){
                                return colMulti * item.Layout.columnSpan
                            }
                            function prefHeight(item){
                                return rowMulti * item.Layout.rowSpan
                            }

                            Rectangle {
                                id: right1rec
                                color: '#1A2e22'
                                Layout.rowSpan   : 4
                                Layout.columnSpan: 10
                                Layout.preferredWidth  : grid11.prefWidth(this)
                                Layout.preferredHeight : grid11.prefHeight(this)

                                Button {
                                    id: goldbtn
                                    height: 70
                                    anchors.bottomMargin: 30
                                    anchors.rightMargin: -10
                                    anchors.verticalCenter: parent.verticalCenter  
                                    anchors.right: parent.right                         
                                    text: ''
                                    highlighted: true
                                    flat: false
                                    padding: 25
                                    width: parent.width/3*2+10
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

                                            backend.play_trigger("buygold", language)
                                            stack.push(secondscreen, StackView.Immediate)
                                            backend.count_trigger("cgc")

                                        }
                                        // onClicked: {
                                        //         var component = Qt.createComponent("main.qml")
                                        //         win = component.createObject(root)
                                        //         win.show()
                                        //     }
                                    }
                                }
                            }

                            Rectangle {
                                id: right2rec
                                color: '#1A2e22'
                                Layout.rowSpan   : 4
                                Layout.columnSpan: 10
                                Layout.preferredWidth  : grid11.prefWidth(this)
                                Layout.preferredHeight : grid11.prefHeight(this)

                                Button {
                                    id: silverbtn
                                    height: 70
                                    anchors.bottomMargin: 30
                                    anchors.rightMargin: -10
                                    anchors.verticalCenter: parent.verticalCenter  
                                    anchors.right: parent.right                         
                                    text: ''
                                    highlighted: true
                                    flat: false
                                    padding: 25
                                    width: parent.width/3*2+10
                                    palette.buttonText: "black"
                                    font.weight: Font.Bold
                                    // icon.source: "../icon.png"
                                    font.pointSize: 20
                                    icon.height: 14
                                    icon.width: 14
                                    checkable: true
                                    background: Rectangle {
                                        color: "grey"
                                        border.width: 1
                                        border.color: "blue"
                                        radius: 10
                                    }

                                    Connections {
                                        onClicked: {
                                            // backend.play_trigger("buysilver", language)
                                            // stack.push(silver_secondscreen, StackView.Immediate)
                                        }
                                        // onClicked: {
                                        //         var component = Qt.createComponent("main.qml")
                                        //         win = component.createObject(root)
                                        //         win.show()
                                        //     }
                                    }
                                }
                            }
                            Rectangle {
                                id: right3rec
                                color: '#1A2e22'
                                Layout.rowSpan   : 4
                                Layout.columnSpan: 10
                                Layout.preferredWidth  : grid11.prefWidth(this)
                                Layout.preferredHeight : grid11.prefHeight(this)

                                Button {
                                    id: pendantsbtn
                                    height: 70
                                    anchors.bottomMargin: 30
                                    anchors.rightMargin: -10
                                    anchors.verticalCenter: parent.verticalCenter  
                                    anchors.right: parent.right                         
                                    text: ''
                                    highlighted: true
                                    flat: false
                                    padding: 25
                                    width: parent.width/3*2+10
                                    palette.buttonText: "black"
                                    font.weight: Font.Bold
                                    // icon.source: "../icon.png"
                                    font.pointSize: 20
                                    icon.height: 14
                                    icon.width: 14
                                    checkable: true
                                    background: Rectangle {
                                        color: "grey"
                                        border.width: 1
                                        border.color: "blue"
                                        radius: 10
                                    }

                                    Connections {
                                        onClicked: {
                                            // stack.push(pendants_screen, StackView.Immediate)
                                        }
                                        // onClicked: {
                                        //         var component = Qt.createComponent("main.qml")
                                        //         win = component.createObject(root)
                                        //         win.show()
                                        //     }
                                    }
                                }
                            }
                        }
                    }
            }


        }
    }

    Component {
        id: startup_screen

        Item {
            width: parent.width
            height: parent.height
            id: jsdbc

            Rectangle{
            width: parent.width
            height: parent.height
            color: 'white'

            Rectangle{
                width: parent.width/5*2
                height: parent.height/5*4
                color: 'white' 
                anchors.centerIn: parent   

                Component.onCompleted: {
                    backend.check_internet()
                }           

                Text{
                        id: headingText111
                        text: '<h3>Checking Internet...</h3>'
                        font.bold : bool
                        font.pixelSize : 25
                        color: 'black'
                        objectName: 'internet_text'
                        // anchors.top: button.bottom
                        font.family: Constants.font.family
                        anchors.horizontalCenter: parent.horizontalCenter
                    }
            } 
        }
        }      
    }

    Component {
        id: secondscreen 

        Item {
            width: parent.width
            height: parent.height

        Component.onCompleted: {
            // backend.play_trigger("selectgrams", language)
                                        backend.setviews_forstock("sample")

            backend.capture_trigger("Start")

            if(language == "hindi"){
                selecthead.text = "<h2> कृपया ग्राम चुनिए </h2>"
                // clickhere1.text = "<font color='#000000'> जारी रखना </font>"
                clickhere2.text = "<font color='#000000'> पीछे </font>"
            }else if(language == "english"){
                selecthead.text = "<h3> PLEASE SELECT GRAMS </h3>"
                // clickhere1.text = "<font color='#000000'> Continue >> </font>"
                clickhere2.text = "<font color='#000000'> Back </font>"
            }else if(language == "telugu"){
                selecthead.text = "<h3 దయచేసి గ్రాములను ఎంచుకోండి </h3>"
                // clickhere1.text = "<font color='#000000'> కొనసాగించు </font>"
                clickhere2.text = "<font color='#000000'> వెనుకకు </font>"
            }
            
        }

        Rectangle {
                id: rec1
                width: parent.width
                height: 80
                color: '#1A2e22'
                anchors.bottomMargin: 30
                anchors.topMargin: 30
                anchors.leftMargin: 100 
                anchors.rightMargin: 100

                Text {
                    id: selecthead
                    // anchors.top: cardimage1.bottom
                    text: ''
                    font.bold : bool
                    leftPadding: 30
                    topPadding: 50
                    font.pixelSize : 25                    
                    anchors.verticalCenter: parent.verticalCenter
                    color: '#fff'
                    // anchors.top: button.bottom
                    anchors.left: parent.left
                    font.family: Constants.font.family    
                }
                
                Image{
                    id: image2
                    width: 155
                    height: 60
                    source: '../assets/gslogo.png'
                    anchors.rightMargin: 100
                    anchors.verticalCenter: parent.verticalCenter
                    anchors.right: parent.right
                }

                Image{
                    width: parent.width
                    height: 5
                    anchors.topMargin: 20
                    anchors.top: image2.bottom
                    source: '../assets/goldline.png'
                    fillMode: Image.PreserveAspectCrop
                    clip: true
                }

                 TextField {
                            id: stockimage
                            objectName: "stockimage"
                            visible: false
                            text: 'hgchj'
                            onTextChanged: {
                                console.log("dgdfgdfdfdgnfgfgnfgnfgn             ",stockimage.text)
                                cardimage2.source = stockimage.text
                            }
                        }

                // Image {
                //     sourceSize.width: parent.width
                //     sourceSize.height: parent.height
                //     source: "../bg.jpg"
                //     fillMode: Image.PreserveAspectCrop
                // }
            }

        Rectangle {
            id: rec2
            anchors.fill: parent
            color: '#1A2e22'
            anchors.topMargin:100

            // Text {
            //         id: selecthead
            //         anchors.top: cardimage1.bottom
            //         text: ''
            //         font.bold : bool
            //         leftPadding: 30
            //         bottomPadding: 30
            //         topPadding: 10
            //         font.pixelSize : 25
            //         color: '#fff'
            //         // anchors.top: button.bottom
            //         font.family: Constants.font.family    
            //     }

            GridLayout {
                // anchors.top: selecthead.bottom
                id : grid
                anchors.fill: parent
                rows    : 10
                columns : 10  
                anchors.leftMargin: 30
                anchors.topMargin: 30    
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
                            width: grid2.width/3
                            Layout.preferredWidth  : grid2.prefWidth1(this)
                            Layout.preferredHeight : grid2.prefHeight1(this)
                            color: '#1A2e22'
                            Image{
                                id: cardimage1
                                width: 125
                                objectName: "gimg1"
                                cache: false
                                height: 225
                                source: '../assets/gold/gold1-disable.png'
                                anchors.horizontalCenter: parent.horizontalCenter
                                MouseArea {
                                    anchors.fill: parent
                                    onClicked: {
                                        if(cardimage1.source == "../assets/gold/gold1-disable.png"){
                                            return
                                        }else{
                                            selectedprice = Math.floor((lockprice*0.5) * 10 ** 2) / 10 ** 2
                                            selected_taxamount = Math.floor((((lockprice*4)/100)*0.5) * 10 ** 2) / 10 ** 2
                                            stack.push(thirdscreen,  {value: price1.text, denom: 0.5, type: "Gold", ratepergram : lockprice, amount : Math.floor((lockprice*0.5) * 10 ** 2) / 10 ** 2, taxamount: Math.floor((((lockprice*4)/100)*0.5) * 10 ** 2) / 10 ** 2}, StackView.Immediate)
                                            backend.count_trigger("cgc")
                                        }
                                    }
                                }
                               
                            }
                            Text {
                                id: price1
                                anchors.top: cardimage1.bottom
                                text: ''
                                font.bold : bool
                                anchors.topMargin: 10
                                font.pixelSize : 25
                                color: '#fff'
                                // anchors.top: button.bottom
                                font.family: Constants.font.family
                                anchors.horizontalCenter: parent.horizontalCenter

                                Component.onCompleted: {
                                    var tempamount = Math.round(lockprice/2)
                                    const toIndianCurrency = (num) => {
                                    const curr = num.toLocaleString('en-IN', {
                                        style: 'currency',
                                        currency: 'INR'
                                    });
                                    return curr;
                                    };

                                    price1.text = '<h5>₹ '+ toIndianCurrency(Math.round(lockprice/2)) + '</h5>'
                                }     
                            }
                        }
                        Rectangle{
                            id: cardrec2
                            Layout.rowSpan   : 5
                            width: grid2.width/3
                            Layout.preferredWidth  : grid2.prefWidth1(this)
                            Layout.preferredHeight : grid2.prefHeight1(this)
                            color: '#1A2e22'

                            Image{
                                id: cardimage2
                                width: 125
                                height: 225
                                objectName: "gimg2"
                                source: '../assets/gold/gold2-disable.png'
                                anchors.horizontalCenter: parent.horizontalCenter
                                MouseArea {
                                    anchors.fill: parent
                                    onClicked: {
                                        if(cardimage2.source == "../assets/gold/gold2-disable.png"){
                                            return
                                        }else{
                                            selectedprice = Math.floor((lockprice*1) * 10 ** 2) / 10 ** 2
                                            selected_taxamount = Math.floor((((lockprice*4)/100)*1) * 10 ** 2) / 10 ** 2
                                            stack.push(thirdscreen,  {value: price2.text, denom: 1, type: "Gold", ratepergram : lockprice, amount : Math.floor((lockprice*1) * 10 ** 2) / 10 ** 2, taxamount: Math.floor((((lockprice*4)/100)*1) * 10 ** 2) / 10 ** 2}, StackView.Immediate)
                                            backend.count_trigger("cgc")
                                        }
                                    }
                                }
                            }
                            Text {
                                id: price2
                                anchors.top: cardimage2.bottom
                                text: ''
                                font.bold : bool
                                anchors.topMargin: 10
                                font.pixelSize : 25
                                color: '#fff'
                                // anchors.top: button.bottom
                                font.family: Constants.font.family
                                anchors.horizontalCenter: parent.horizontalCenter

                                Component.onCompleted: {
                                    price2.text = '<h5>₹ '+ Math.round(lockprice) + '</h5>'
                                } 
                            }
                        }
                        Rectangle{
                            id: cardrec3
                            Layout.rowSpan   : 5
                            width: grid2.width/3
                            Layout.preferredWidth  : grid2.prefWidth1(this)
                            Layout.preferredHeight : grid2.prefHeight1(this)
                            color: '#1A2e22'
                            Image{
                                id: cardimage3
                                width: 125
                                height: 225
                                objectName: "gimg3"
                                source: '../assets/gold/gold3-disable.png'
                                anchors.horizontalCenter: parent.horizontalCenter
                                MouseArea {
                                    anchors.fill: parent
                                    onClicked: {
                                        if(cardimage3.source == "../assets/gold/gold3-disable.png"){
                                            return
                                        }else{
                                            selectedprice = Math.floor((lockprice*2) * 10 ** 2) / 10 ** 2
                                            selected_taxamount = Math.floor((((lockprice*4)/100)*2) * 10 ** 2) / 10 ** 2
                                            stack.push(thirdscreen,  {value: price3.text, denom: 2, type: "Gold", ratepergram : lockprice, amount : Math.floor((lockprice*2) * 10 ** 2) / 10 ** 2, taxamount: Math.floor((((lockprice*4)/100)*2) * 10 ** 2) / 10 ** 2}, StackView.Immediate)
                                            backend.count_trigger("cgc")
                                        }
                                    }
                                }
                            }
                            Text {
                                id: price3
                                anchors.top: cardimage3.bottom
                                text: ''
                                font.bold : bool
                                anchors.topMargin: 10
                                font.pixelSize : 25
                                anchors.horizontalCenter: parent.horizontalCenter
                                color: '#fff'
                                // anchors.top: button.bottom
                                font.family: Constants.font.family

                                Component.onCompleted: {
                                    price3.text = '<h5>₹ '+ Math.round(lockprice*2) + '</h5>'
                                } 
                            }
                        }
                                           
                    }

                    GridLayout {
                        id : grid3
                        anchors.fill: leftrec.width
                        width: leftrec.width
                        rows    : 5
                        columns : 12
                        anchors.topMargin: 10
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
                            width: grid2.width/3
                            Layout.preferredWidth  : grid2.prefWidth1(this)
                            Layout.preferredHeight : grid2.prefHeight1(this)
                            color: '#1A2e22'
                            Image{
                                id: cardimage5
                                width: 125
                                objectName: "gimg4"
                                height: 225
                                source: '../assets/gold/gold4-disable.png'
                                anchors.horizontalCenter: parent.horizontalCenter
                                MouseArea {
                                    anchors.fill: parent
                                    onClicked: {
                                        if(cardimage5.source == "../assets/gold/gold4-disable.png"){
                                            return
                                        }else{
                                            selectedprice = Math.floor((lockprice*5) * 10 ** 2) / 10 ** 2
                                            selected_taxamount = Math.floor((((lockprice*4)/100)*5) * 10 ** 2) / 10 ** 2
                                            stack.push(thirdscreen,  {value: price5.text, denom: 5, type: "Gold", ratepergram : lockprice, amount : Math.floor((lockprice*5) * 10 ** 2) / 10 ** 2, taxamount: Math.floor((((lockprice*4)/100)*5) * 10 ** 2) / 10 ** 2}, StackView.Immediate)
                                            backend.count_trigger("cgc")
                                        }
                                    }
                                }
                            }
                            Text {
                                id: price5
                                anchors.top: cardimage5.bottom
                                text: ''
                                font.bold : bool
                                anchors.topMargin: 10
                                font.pixelSize : 25
                                color: '#fff'
                                // anchors.top: button.bottom
                                font.family: Constants.font.family
                                anchors.horizontalCenter: parent.horizontalCenter

                                Component.onCompleted: {
                                    price5.text = '<h5>₹ '+ Math.round(lockprice*5) + '</h5>'
                                } 
                            }
                        }

                        Rectangle{
                            id: cardrec6
                            Layout.rowSpan   : 5
                            width: grid2.width/3
                            Layout.preferredWidth  : grid2.prefWidth1(this)
                            Layout.preferredHeight : grid2.prefHeight1(this)
                            color: '#1A2e22'
                            Image{
                                id: cardimage6
                                width: 125
                                height: 225
                                objectName: "gimg5"
                                source: '../assets/gold/gold5-disable.png'
                                anchors.horizontalCenter: parent.horizontalCenter
                                MouseArea {
                                    anchors.fill: parent
                                    onClicked: {
                                        if(cardimage6.source == "../assets/gold/gold5-disable.png"){
                                            return
                                        }else{
                                            selectedprice = Math.floor((lockprice*10) * 10 ** 2) / 10 ** 2
                                            selected_taxamount = Math.floor((((lockprice*4)/100)*10) * 10 ** 2) / 10 ** 2
                                            stack.push(thirdscreen,  {value: price6.text, denom: 10, type: "Gold", ratepergram : lockprice, amount : Math.floor((lockprice*10) * 10 ** 2) / 10 ** 2, taxamount: Math.floor((((lockprice*4)/100)*10) * 10 ** 2) / 10 ** 2}, StackView.Immediate)
                                            backend.count_trigger("cgc")
                                        }
                                    }
                                }
                            }
                            Text {
                                id: price6
                                anchors.top: cardimage6.bottom
                                text: ''
                                font.bold : bool
                                anchors.topMargin: 10
                                font.pixelSize : 25
                                color: '#fff'
                                // anchors.top: button.bottom
                                font.family: Constants.font.family
                                anchors.horizontalCenter: parent.horizontalCenter

                                Component.onCompleted: {
                                    price6.text = '<h5>₹ '+ Math.round(lockprice*10) + '</h5>'
                                } 
                            }
                        }

                        Rectangle{
                            id: cardrec7
                            Layout.rowSpan   : 5
                            width: grid2.width/3
                            Layout.preferredWidth  : grid2.prefWidth1(this)
                            Layout.preferredHeight : grid2.prefHeight1(this)
                            color: '#1A2e22'
                            Image{
                                id: cardimage7
                                width: 125
                                height: 225
                                objectName: "gimg6"
                                source: '../assets/gold/gold6-disable.png'
                                anchors.horizontalCenter: parent.horizontalCenter
                                MouseArea {
                                    anchors.fill: parent
                                    onClicked: {
                                        if(cardimage7.source == "../assets/gold/gold6-disable.png"){
                                            return
                                        }else{
                                            selectedprice = Math.floor((lockprice*20) * 10 ** 2) / 10 ** 2
                                            selected_taxamount = Math.floor((((lockprice*4)/100)*20) * 10 ** 2) / 10 ** 2
                                            stack.push(thirdscreen,  {value: price7.text, denom: 20, type: "Gold", ratepergram : lockprice, amount : Math.floor((lockprice*20) * 10 ** 2) / 10 ** 2, taxamount: Math.floor((((lockprice*4)/100)*20) * 10 ** 2) / 10 ** 2}, StackView.Immediate)
                                            backend.count_trigger("cgc")
                                        }
                                    }
                                }
                            }
                            Text {
                                id: price7
                                anchors.top: cardimage7.bottom
                                text: ''
                                font.bold : bool
                                anchors.topMargin: 10
                                font.pixelSize : 25
                                anchors.horizontalCenter: parent.horizontalCenter
                                color: '#fff'
                                // anchors.top: button.bottom
                                font.family: Constants.font.family

                                Component.onCompleted: {
                                    price7.text = '<h5>₹ '+ Math.round(lockprice*20) + '</h5>'
                                } 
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
                                height: 70
                                anchors.verticalCenter: parent.verticalCenter                            
                                text: ''
                                highlighted: true
                                flat: false
                                visible: false
                                padding: 25
                                width: parent.width/10*2+10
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
                                height: 70
                                anchors.verticalCenter: parent.verticalCenter                            
                                text: ''
                                highlighted: true
                                flat: false
                                padding: 25
                                width: parent.width/10*2+10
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
                                        stack.pop(StackView.Immediate)
                                            backend.count_trigger("cgc")

                                    }
                                   
                                }
                            }
                        }
                    }
                }
            }
        }

        }
    }



     Component {
        id: buyinfoscreen
       
        Item {
            width: parent.width
            height: parent.height
            property string value
            property string denom
            property string type
            property string ratepergram
            property string amount
            property string taxamount
            property string paytype
            property int count: 0

            Component.onCompleted: {
                if(language == "hindi"){
                    backbtn.text = "<font color='#000000'> पीछे </font>"
                    continuebtn.text = "<font color='#000000'> जारी रखना </font>"
                }else if(language == "english"){
                    backbtn.text = "<font color='#000000'> Back </font>"
                    continuebtn.text = "<font color='#000000'> Continue </font>"
                }else if(language == "telugu"){
                    backbtn.text = "<font color='#000000'> వెనుకకు </font>"
                    continuebtn.text = "<font color='#000000'> కొనసాగించు </font>"
                }

                backend.play_trigger("stop", "immediate")
            }


            
                //Header/////////////////////////////////////////
              Rectangle {
                id: rec1
                width: parent.width
                height: 80
                color: '#1A2e22'
                anchors.bottomMargin: 30
                anchors.topMargin: 30
                anchors.leftMargin: 100 
                anchors.rightMargin: 100
                
                // Image{
                //     id: image1
                //     width: 200
                //     height: 100
                //     anchors.verticalCenter: parent.verticalCenter
                //     anchors.leftMargin: 100
                //     source: '../dgbg.png'
                //     anchors.left: parent.left
                // }
                
                Image{
                    id: image2
                    width: 155
                    height: 60
                    source: '../assets/gslogo.png'
                    anchors.rightMargin: 100
                    anchors.verticalCenter: parent.verticalCenter
                    anchors.right: parent.right
                }

                Image{
                    width: parent.width
                    height: 5
                    anchors.topMargin: 20
                    anchors.top: image2.bottom
                    source: '../assets/goldline.png'
                    fillMode: Image.PreserveAspectCrop
                    clip: true
                }

                
                 Text{
                        id: myprice111
                        text: 'selectedvalue'
                        font.bold : bool
                        font.pixelSize : 25
                        color: '#000000'
                        visible: false
                        objectName: 'myprice_obj'
                        // anchors.top: button.bottom
                        font.family: Constants.font.family

                        Component.onCompleted: {
                        // backend.play_trigger("scanqr", language)
                        backend.save_amount_in_buyinfo(selectedprice, selected_taxamount, paytype)
                        }
                 }
                       

               
            }  

            //Body////////////////////////////////////////////
                 GridLayout {
                    anchors.top: rec1.bottom
                    id : grid
                    anchors.fill: parent
                    rows    : 10
                    columnSpacing: 0
                    columns : 12
                    width: parent.width
                    anchors.topMargin: 100     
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
                        Layout.rowSpan   : 10
                        Layout.columnSpan: 4
                        Layout.preferredWidth  : grid.prefWidth(this)
                        Layout.preferredHeight : grid.prefHeight(this)

                        Image{
                            id: goldimg
                           width: parent.width/5*2+20
                           height: parent.height/5*3
                           anchors.centerIn: parent
                           source: '../myqrcodefinal.jpeg'

                           Component.onCompleted: {
                                if(denom == 0.5){
                                    goldimg.source = '../assets/gold/gold1.png'
                                }else if(denom == 1){
                                    goldimg.source = '../assets/gold/gold2.png'
                                }else if(denom == 2){
                                    goldimg.source = '../assets/gold/gold3.png'
                                }else if(denom == 5){
                                    goldimg.source = '../assets/gold/gold4.png'
                                }else if(denom == 10){
                                    goldimg.source = '../assets/gold/gold5.png'
                                }else if(denom == 20){
                                    goldimg.source = '../assets/gold/gold6.png'
                                }
                           }
                           
                        }    
                    }


                    Rectangle {
                        id: middlerec
                        color: '#1A2e22'
                        Layout.rowSpan   : 10
                        Layout.columnSpan: 4
                        Layout.preferredWidth  : grid.prefWidth(this)+30
                        Layout.preferredHeight : grid.prefHeight(this)

                        // Component.onCompleted: {
                        //     backend.update_amount_in_buyinfo(self)
                        // }



                            Text{
                                    id: typetxt
                                    text: '<h2>Type : '+type+'</h2>'
                                    font.bold : bool
                                    width: parent.width/5*4
                                    font.pixelSize : 20
                                    anchors.verticalCenter: parent.verticalCenter
                                    color: '#fff'
                                    // anchors.top: button.bottom
                                    font.family: Constants.font.family
                                    topPadding: -430     
                            }

                            Text{
                                    id: weighttxt
                                    text: '<h2>Weight : '+denom+' GMS</h2>'
                                    font.bold : bool
                                    anchors.top: typetxt.bottom
                                    width: parent.width/5*4
                                    font.pixelSize : 20
                                    color: '#fff'
                                    // anchors.top: button.bottom
                                    font.family: Constants.font.family  
                            }
                            
                            Text{
                                    id: ratepergramtxt
                                    text: '<h2>Rate Per Gram : Rs. '+ratepergram+'</h2>'
                                    font.bold : bool
                                    anchors.top: weighttxt.bottom
                                    width: parent.width/5*4
                                    font.pixelSize : 20
                                    color: '#fff'
                                    // anchors.top: button.bottom
                                    font.family: Constants.font.family  
                            }
                            
                            Text{
                                    id: amounttxt
                                    text: '<h2>Amount : Rs. '+amount+'</h2>'
                                    font.bold : bool
                                    anchors.top: ratepergramtxt.bottom
                                    width: parent.width/5*4
                                    font.pixelSize : 20
                                    color: '#fff'
                                    // anchors.top: button.bottom
                                    font.family: Constants.font.family  
                            }

                            Text{
                                    id: taxtxt
                                    text: '<h2>TAX : 3% GST + 1% Other Levies</h2>'
                                    font.bold : bool
                                    anchors.top: amounttxt.bottom
                                    width: parent.width/5*4
                                    font.pixelSize : 20
                                    color: '#fff'
                                    // anchors.top: button.bottom
                                    font.family: Constants.font.family   
                            }

                            Text{
                                    id: taxamounttxt
                                    text: '<h2>TAX AMOUNT : Rs. '+taxamount+' </h2>'
                                    font.bold : bool
                                    anchors.top: taxtxt.bottom
                                    width: parent.width/5*4
                                    font.pixelSize : 20
                                    color: '#fff'
                                    // anchors.top: button.bottom
                                    font.family: Constants.font.family   
                            }

                            Text{
                                    id: paytaxtxt
                                    text: ''
                                    font.bold : bool
                                    anchors.top: taxamounttxt.bottom
                                    width: parent.width/5*4
                                    font.pixelSize : 20
                                    color: '#fff'
                                    objectName: "paytaxtxt_object"
                                    // anchors.top: button.bottom
                                    font.family: Constants.font.family   
                            }

                            Text{
                                    id: paytaxtxt11
                                    text: ''
                                    font.bold : bool
                                    anchors.top: paytaxtxt.bottom
                                    width: parent.width/5*4
                                    font.pixelSize : 15
                                    leftPadding: 210
                                    topPadding: -30
                                    color: '#fff'
                                    objectName: "paytaxtxt11_object"
                                    // anchors.top: button.bottom
                                    font.family: Constants.font.family   
                            }

                              

                            
                            Button {
                                id: mytotal
                                height: 70
                                anchors.top: paytaxtxt11.bottom                    
                                text: ''
                                highlighted: true
                                flat: false
                                padding: 20
                                visible: true
                                anchors.topMargin: 10
                                width: parent.width/3*2
                                palette.buttonText: "black"
                                font.weight: Font.Bold
                                // icon.source: "../icon.png"
                                objectName: "amountprice_obj_buyinfo"
                                font.pointSize: 25
                                icon.height: 14
                                icon.width: 14
                                checkable: true
                                background: Rectangle {
                                    color: "gray"
                                    border.width: 1
                                    border.color: "gold"
                                    radius: 10
                                }

                                

                            }

                        
                    }

                    Rectangle {
                        id: rightrec
                        color: '#1A2e22'
                        Layout.rowSpan   : 10
                        Layout.columnSpan: 4
                        Layout.preferredWidth  : grid.prefWidth(this)
                        Layout.preferredHeight : grid.prefHeight(this)

                        GridLayout {
                            anchors.top: rec1.bottom
                            id : grid11
                            anchors.fill: parent
                            rows    : 12
                            columns : 10
                            width: rightrec.width   
                            property double colMulti : grid11.width / grid11.columns
                            property double rowMulti : grid11.height / grid11.rows
                            function prefWidth(item){
                                return colMulti * item.Layout.columnSpan
                            }
                            function prefHeight(item){
                                return rowMulti * item.Layout.rowSpan
                            }

                            

                            Rectangle {
                                id: right2rec
                                color: '#1A2e22'
                                Layout.rowSpan   : 6
                                Layout.columnSpan: 10
                                Layout.preferredWidth  : grid11.prefWidth(this)
                                Layout.preferredHeight : grid11.prefHeight(this)

                                Button {
                                    id: continuebtn
                                    height: 70
                                    anchors.bottomMargin: 30
                                    anchors.rightMargin: -10
                                    anchors.verticalCenter: parent.verticalCenter  
                                    anchors.right: parent.right                         
                                    text: ''
                                    highlighted: true
                                    flat: false
                                    padding: 25
                                    width: parent.width/3*2+10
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
                                            // console.log("init "+value)
                                            // var finvar = value.substring(6);
                                            // var finvar1 = finvar.slice(0, -5);
                                            // console.log(finvar1)
                                           

                                            if(paytype=="credit"){
                                                backend.confirmprints(ratepergram, amount, taxamount, mytotal.text, paytaxtxt.text)
                                                console.log("init "+value)
                                                var finvar = value.substring(6);
                                                var finvar1 = finvar.slice(0, -5);
                                                console.log(finvar1)
                                                backend.payment_trigger("upload", finvar1+"00", "Gold", denom)
                                                stack.push(fourthscreen, StackView.Immediate)
                                            
                                            backend.stopcounter("sdgd")


                                            }else if(paytype=="debit"){
                                                backend.confirmprints(ratepergram, amount, taxamount, mytotal.text, paytaxtxt.text)
                                                console.log("init "+value)
                                                var finvar = value.substring(6);
                                                var finvar1 = finvar.slice(0, -5);
                                                console.log(finvar1)
                                                backend.payment_trigger("upload", finvar1+"00", "Gold", denom)
                                                stack.push(fourthscreen, StackView.Immediate)
                                            
                                            backend.stopcounter("sdgd")


                                            }else if(paytype=="qr"){
                                                backend.confirmprints(ratepergram, amount, taxamount, mytotal.text, paytaxtxt.text)
                                                backend.play_trigger('wait', language)
                                                // console.log(price111.text)
                                                // console.log(price112.text)
                                                backend.createQRCode(value, "Gold", denom)
                                                stack.push(scanqrscreen,  {selectedvalue : value, selectedgrams : denom}, StackView.Immediate)
                                            
                                            backend.stopcounter("sdgd")

                                            }
                                        }
                                        // onClicked: {
                                        //         var component = Qt.createComponent("main.qml")
                                        //         win = component.createObject(root)
                                        //         win.show()
                                        //     }
                                    }
                                }
                            }
                            Rectangle {
                                id: right3rec
                                color: '#1A2e22'
                                Layout.rowSpan   : 6
                                Layout.columnSpan: 10
                                Layout.preferredWidth  : grid11.prefWidth(this)
                                Layout.preferredHeight : grid11.prefHeight(this)

                                Button {
                                    id: backbtn
                                    height: 70
                                    anchors.bottomMargin: 30
                                    anchors.rightMargin: -10
                                    anchors.verticalCenter: parent.verticalCenter  
                                    anchors.right: parent.right                         
                                    text: ''
                                    highlighted: true
                                    flat: false
                                    padding: 25
                                    width: parent.width/3*2+10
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
                                            stack.pop(StackView.Immediate)
                                            backend.count_trigger("cgc")

                            //                 backend.play_trigger('wait', language)
                            //                 console.log(value)
                            //                 console.log(denom)
                            //                 backend.createQRCode(value, "Gold", denom)
                            //   stack.push(scanqrscreen,  {selectedvalue : price111.text, selectedgrams : price112.text}, StackView.Immediate)
                                          
                                            
                                        }
                                        // onClicked: {
                                        //         var component = Qt.createComponent("main.qml")
                                        //         win = component.createObject(root)
                                        //         win.show()
                                        //     }
                                    }
                                }
                            }
                        }
                    }
            }

        }  
    }


    Component {
        id: thirdscreen       

        Item {
            width: parent.width
            height: parent.height
            property string value
            property string denom
            property string type
            property string ratepergram
            property string amount
            property string taxamount
            property int count: 0

            Component.onCompleted: {
                if(language == "hindi"){
                    headingText.text = "<h3> भुगतान का तरीका </h3>"
                    creditcardbtn.text = "<font color='#000000'> क्रेडिट कार्ड </font>"
                    debitcardbtn.text = "<font color='#000000'> डेबिट कार्ड </font>"
                    scanqrcodebtn.text = "<font color='#000000'> QR कोड स्कैन करें </font>"
                    backbtn.text = "<font color='#000000'> पीछे </font>"
                }else if(language == "english"){
                    headingText.text = "<h3> Payment Method </h3>"
                    creditcardbtn.text = "<font color='#000000'> Credit Card </font>"
                    debitcardbtn.text = "<font color='#000000'> Debit Card </font>"
                    scanqrcodebtn.text = "<font color='#000000'> Scan QR Code </font>"
                    backbtn.text = "<font color='#000000'> Back </font>"
                }else if(language == "telugu"){
                    headingText.text = "<h3> చెల్లింపు విధానము </h3>"
                    creditcardbtn.text = "<font color='#000000'> క్రెడిట్ కార్డ్ </font>"
                    debitcardbtn.text = "<font color='#000000'> డెబిట్ కార్డు </font>"
                    scanqrcodebtn.text = "<font color='#000000'> QR కోడ్‌ని స్కాన్ చేయండి </font>"
                    backbtn.text = "<font color='#000000'> వెనుకకు </font>"
                }

                backend.play_trigger("selectpayment", language)
            }

            Rectangle {
                id: rec1
                width: parent.width
                height: 80
                color: '#1A2e22'
                anchors.bottomMargin: 30
                anchors.topMargin: 30
                anchors.leftMargin: 100 
                anchors.rightMargin: 100
                
                // Image{
                //     id: image1
                //     width: 200
                //     height: 100
                //     anchors.verticalCenter: parent.verticalCenter
                //     anchors.leftMargin: 100
                //     source: '../dgbg.png'
                //     anchors.left: parent.left
                // }
                
                Image{
                    id: image2
                    width: 155
                    height: 60
                    source: '../assets/gslogo.png'
                    anchors.rightMargin: 100
                    anchors.verticalCenter: parent.verticalCenter
                    anchors.right: parent.right
                }

                Image{
                    width: parent.width
                    height: 5
                    anchors.topMargin: 20
                    anchors.top: image2.bottom
                    source: '../assets/goldline.png'
                    fillMode: Image.PreserveAspectCrop
                    clip: true
                }

                 Text{
                        id: price111
                        text: value
                        font.bold : bool
                        font.pixelSize : 25
                        color: '#000000'
                        visible: false
                        // anchors.top: button.bottom
                        font.family: Constants.font.family
                    }
                Text{
                        id: price112
                        text: denom
                        font.bold : bool
                        font.pixelSize : 25
                        color: '#000000'
                        visible: false
                        // anchors.top: button.bottom
                        font.family: Constants.font.family
                        anchors.horizontalCenter: parent.horizontalCenter
                    }
                // Image {
                //     sourceSize.width: parent.width
                //     sourceSize.height: parent.height
                //     source: "../bg.jpg"
                //     fillMode: Image.PreserveAspectCrop
                // }
            }

                   
    
            GridLayout {
                    anchors.top: rec1.bottom
                    id : grid
                    anchors.fill: parent
                    rows    : 10
                    columnSpacing: 0
                    columns : 12
                    width: parent.width
                    anchors.topMargin: 150     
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
                        Layout.rowSpan   : 10
                        Layout.columnSpan: 4
                        Layout.preferredWidth  : grid.prefWidth(this)
                        Layout.preferredHeight : grid.prefHeight(this)

                        Button {
                                id: backbtn
                                height: 70
                                anchors.bottomMargin: 30
                                anchors.bottom: parent.bottom                            
                                text: ''
                                highlighted: true
                                flat: false
                                padding: 25
                                width: parent.width/3*2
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
                                        stack.pop(StackView.Immediate)
                                            backend.count_trigger("cgc")
                                    }
                                    // onClicked: {
                                    //         var component = Qt.createComponent("main.qml")
                                    //         win = component.createObject(root)
                                    //         win.show()
                                    //     }
                                }
                            }
                    }

                    Rectangle {
                        id: middlerec
                        color: '#1A2e22'
                        Layout.rowSpan   : 10
                        Layout.columnSpan: 4
                        Layout.preferredWidth  : grid.prefWidth(this)
                        Layout.preferredHeight : grid.prefHeight(this)
                        Text {
                            id: headingText
                            text: ''
                            font.bold : bool
                            font.pixelSize : 25
                            color: '#fff'
                            topPadding: 50
                            // anchors.top: button.bottom
                            font.family: Constants.font.family
                            anchors.horizontalCenter: parent.horizontalCenter
                           
                        }
                    }

                    Rectangle {
                        id: rightrec
                        color: '#1A2e22'
                        Layout.rowSpan   : 10
                        Layout.columnSpan: 4
                        Layout.preferredWidth  : grid.prefWidth(this)
                        Layout.preferredHeight : grid.prefHeight(this)

                        GridLayout {
                            anchors.top: rec1.bottom
                            id : grid11
                            anchors.fill: parent
                            rows    : 12
                            columns : 10
                            width: rightrec.width   
                            property double colMulti : grid11.width / grid11.columns
                            property double rowMulti : grid11.height / grid11.rows
                            function prefWidth(item){
                                return colMulti * item.Layout.columnSpan
                            }
                            function prefHeight(item){
                                return rowMulti * item.Layout.rowSpan
                            }

                            Rectangle {
                                id: right1rec
                                color: '#1A2e22'
                                Layout.rowSpan   : 4
                                Layout.columnSpan: 10
                                Layout.preferredWidth  : grid11.prefWidth(this)
                                Layout.preferredHeight : grid11.prefHeight(this)

                                Button {
                                    id: creditcardbtn
                                    height: 70
                                    anchors.bottomMargin: 30
                                    anchors.rightMargin: -10
                                    anchors.verticalCenter: parent.verticalCenter  
                                    anchors.right: parent.right                         
                                    text: ''
                                    highlighted: true
                                    flat: false
                                    padding: 25
                                    width: parent.width/3*2+10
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
                                        onClicked:{
                                            console.log("init "+value)
                                            // var finvar = value.substring(6);
                                            // var finvar1 = finvar.slice(0, -5);
                                            // console.log(finvar1)
                                            // backend.payment_trigger("upload", value.replace('.', ''), "Gold", denom)
                                            console.log(amount)
                                            // console.log(taxamount)
                                            // paytaxamount = Math.floor((amount+taxamount) * 10 ** 2) / 10 ** 2
                                            // console.log("paytaxamount-------"+paytaxamount)     
                                            stack.push(buyinfoscreen,  {"value": value, "denom": denom, "type": type, "ratepergram" : ratepergram, "amount" : amount, "taxamount": taxamount, "paytype": "credit"}, StackView.Immediate)
                                            // stack.push(fourthscreen, StackView.Immediate)
                                            backend.count_trigger("cgc")
                                            

                                        }
                                        // onClicked: {
                                        //         var component = Qt.createComponent("main.qml")
                                        //         win = component.createObject(root)
                                        //         win.show()
                                        //     }
                                    }
                                }
                            }

                            Rectangle {
                                id: right2rec
                                color: '#1A2e22'
                                Layout.rowSpan   : 4
                                Layout.columnSpan: 10
                                Layout.preferredWidth  : grid11.prefWidth(this)
                                Layout.preferredHeight : grid11.prefHeight(this)

                                Button {
                                    id: debitcardbtn
                                    height: 70
                                    anchors.bottomMargin: 30
                                    anchors.rightMargin: -10
                                    anchors.verticalCenter: parent.verticalCenter  
                                    anchors.right: parent.right                         
                                    text: ''
                                    highlighted: true
                                    flat: false
                                    padding: 25
                                    width: parent.width/3*2+10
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
                                            // console.log("init "+value)
                                            // var finvar = value.substring(6);
                                            // var finvar1 = finvar.slice(0, -5);
                                            // console.log(finvar1)
                                            // backend.payment_trigger("upload", finvar1+"00", "Gold", denom)
                                            // stack.push(fourthscreen, StackView.Immediate)

                                            stack.push(buyinfoscreen,  {"value": value, "denom": denom, "type": type, "ratepergram" : ratepergram, "amount" : amount, "taxamount": taxamount, "paytype": "debit"}, StackView.Immediate)
                                            backend.count_trigger("cgc")

                                        }
                                        // onClicked: {
                                        //         var component = Qt.createComponent("main.qml")
                                        //         win = component.createObject(root)
                                        //         win.show()
                                        //     }
                                    }
                                }
                            }

                            Rectangle {
                                id: right3rec
                                color: '#1A2e22'
                                Layout.rowSpan   : 4
                                Layout.columnSpan: 10
                                Layout.preferredWidth  : grid11.prefWidth(this)
                                Layout.preferredHeight : grid11.prefHeight(this)

                                Button {
                                    id: scanqrcodebtn
                                    height: 70
                                    anchors.bottomMargin: 30
                                    anchors.rightMargin: -10
                                    anchors.verticalCenter: parent.verticalCenter  
                                    anchors.right: parent.right                         
                                    text: ''
                                    highlighted: true
                                    flat: false
                                    padding: 25
                                    width: parent.width/3*2+10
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
                            //                 // loadingrec.visible = true
                            //                 backend.play_trigger('wait', language)
                            //                 console.log(price111.text)
                            //                 console.log(price112.text)
                            //                 backend.createQRCode(value, "Gold", denom)
                            //   stack.push(scanqrscreen,  {selectedvalue : price111.text, selectedgrams : price112.text}, StackView.Immediate)
                            //                 // backend.loading_trigger(currTime)
                                            stack.push(buyinfoscreen,  {"value": value, "denom": denom, "type": type, "ratepergram" : ratepergram, "amount" : amount, "taxamount": taxamount, "paytype": "qr"}, StackView.Immediate)

                                            backend.count_trigger("cgc")
                                            
                                        }
                                        // onClicked: {
                                        //         var component = Qt.createComponent("main.qml")
                                        //         win = component.createObject(root)
                                        //         win.show()
                                        //     }
                                    }
                                }
                            }
                        }
                    }
            }

            Rectangle {
                anchors.top: rec1.bottom 
                anchors.topMargin: 150
                anchors.fill: parent
                id: loadingrec
                color: '#1A2e22'
                visible: false

                Button {
                    id: loadingbtnrec
                    height: parent.height/5*3+20                       
                    text: ''
                    highlighted: true
                    flat: false
                    padding: 25
                    anchors.centerIn: parent
                    width: parent.width/5*2+30
                    palette.buttonText: "black"
                    font.weight: Font.Bold
                    // icon.source: "../icon.png"
                    font.pointSize: 20
                    icon.height: 14
                    icon.width: 14
                    checkable: true
                    background: Rectangle {
                        color: "white"
                        border.width: 1
                        border.color: "gold"
                        radius: 10
                    }
                    Text {
                        id: qrhead
                        text: '<h3>Please wait while we create QR Code for you</h3>'
                        font.bold : bool
                        font.pixelSize : 25
                        color: 'black'
                        topPadding: 50
                        // anchors.top: button.bottom
                        font.family: Constants.font.family
                        anchors.horizontalCenter: parent.horizontalCenter
                    }

                    Text{
                        id: trydummy
                        text: ""
                        visible: false
                        objectName: 'trydummy'

                        onTextChanged: {
                            console.log(price111.text)
                            console.log(price112.text)
                             backend.createQRCode("100")
                              stack.push(scanqrscreen, {selectedvalue : price111.text, selectedgrams : price112.text}, StackView.Immediate)
                            // trydummy1.text = "hjvcbf"
                        }
                    }

                    Text {
                        id : trydummy1
                        text:"hgc"
                        visible: false
                        objectName: 'trydummy1'
                        onTextChanged: {
                            backend.createQRCode("100")
                            console.log("Completed Creating Code")
                            loadingrec.visible = false
                            // stack.push(scanqrscreen, {selectedvalue : price111.text, selectedgrams : price112.text})
                            stack.push(firstscreen)
                        }
                    }
                    
                    Image { 
                        id: animation1
                        width: 260
                        height: 260
                        source: "../bhim.png"
                        anchors.top: qrhead.bottom
                        anchors.topMargin: 30
                        anchors.horizontalCenter: parent.horizontalCenter
                    }
                }
            }

        }
    }

    Component {
        id: fourthscreen


        Item {
            width: parent.width
            height: parent.height

            Component.onCompleted: {

                if(language == "hindi"){
                    headtext.text = "<h3> कार्ड डालें </h3>"
                    exitbtn.text = "<font color='#000000'> पीछे </font>"
                }else if(language == "english"){
                    headtext.text = "<h3> INSERT CARD </h3>"
                    exitbtn.text = "<font color='#000000'> Back </font>"
                }else if(language == "telugu"){
                    headtext.text = "<h3> కార్డును చొప్పించండి </h3>"
                    exitbtn.text = "<font color='#000000'> వెనుకకు </font>"
                }

                backend.play_trigger("insert", language)
            }

            Rectangle {
                id: rec1
                width: parent.width
                height: 80
                color: '#1A2e22'
                anchors.bottomMargin: 30
                anchors.topMargin: 30
                anchors.leftMargin: 100 
                anchors.rightMargin: 100
                
                // Image{
                //     id: image1
                //     width: 200
                //     height: 100
                //     anchors.verticalCenter: parent.verticalCenter
                //     anchors.leftMargin: 100
                //     source: '../dgbg.png'
                //     anchors.left: parent.left
                // }
                
                Image{
                    id: image2
                    width: 155
                    height: 60
                    source: '../assets/gslogo.png'
                    anchors.rightMargin: 100
                    anchors.verticalCenter: parent.verticalCenter
                    anchors.right: parent.right
                }

                Image{
                    width: parent.width
                    height: 5
                    anchors.topMargin: 20
                    anchors.top: image2.bottom
                    source: '../assets/goldline.png'
                    fillMode: Image.PreserveAspectCrop
                    clip: true
                }

                  Text{
                        id: price8
                        text: value
                        font.bold : bool
                        font.pixelSize : 25
                        color: '#fff'
                        // anchors.top: button.bottom
                        font.family: Constants.font.family
                    }
                // Image {
                //     sourceSize.width: parent.width
                //     sourceSize.height: parent.height
                //     source: "../bg.jpg"
                //     fillMode: Image.PreserveAspectCrop
                // }
            }

            
            
            

            Rectangle {
                anchors.top: rec1.bottom
                id: rec2
                anchors.topMargin: 50
                width: parent.width
                height: parent.height
                color: '#1A2e22'
                    Text {
                        topPadding: 110
                        id: headtext
                        text: ''
                        font.bold : bool
                        font.pixelSize : 25
                        color: '#fff'
                        anchors.horizontalCenter: parent.horizontalCenter
                        // anchors.top: button.bottom
                        font.family: Constants.font.family
                    }
                    Image{
                        anchors.top: headtext.bottom
                        id: image3
                        width: 330
                        height: 270
                        anchors.topMargin: 50
                        anchors.horizontalCenter: parent.horizontalCenter                    
                        source: '../assets/gswhitelogo.png'
                    }

                    TextField{
                        id: carddummy1
                        objectName: "carddummy1"
                        text: 'hgfxdghj'
                        visible: false
                        onTextChanged: {
                            console.log("GO TO STATUS SCREEN")
                            console.log("GO TO STATUS SCREEN")
                            console.log("GO TO STATUS SCREEN")
                            console.log("GO TO STATUS SCREEN")
                            stack.push(statusscreen, StackView.Immediate)
                        }
                    }

                    TextField{
                        id: myrefid
                        text: 'myrefid'
                        visible: false
                        objectName: "myrefid"
                    }
                    
                    TextField{
                        id: mycancelcall
                        text: 'mycancelcall'
                        visible: false
                        objectName: "mycancelcall"
                        onTextChanged: {
                            stack.push(failedscreen, StackView.Immediate)
                        }
                    }
        
                    Button {
                            id: exitbtn
                            height: 70
                            anchors.top: image3.bottom
                            anchors.topMargin: -30
                            anchors.rightMargin: -10
                            anchors.right: parent.right                    
                            text: ''
                            highlighted: true
                            flat: false
                            visible: false
                            padding: 25
                            width: parent.width/9*2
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
                                    backend.payment_trigger("cancel", myrefid.text, "Gold", "denom")
                                    // backend.payment_trigger("upload", finvar1+"00", "Gold", denom)
                                            // backend.count_trigger("cgc")

                                    // stack.pop(StackView.Immediate)
                                }
                                // onClicked: {
                                //         var component = Qt.createComponent("main.qml")
                                //         win = component.createObject(root)
                                //         win.show()
                                //     }
                            }
                        }
            }

        }
    }

    Component {
        id: scanqrscreen
       
        Item {
            width: parent.width
            height: parent.height
            property string selectedvalue
            property string selectedgrams
            property int count: 0

            Component.onCompleted: {
                if(language == "hindi"){
                    backbtn.text = "<font color='#000000'> रद्द करना </font>"
                }else if(language == "english"){
                    backbtn.text = "<font color='#000000'> Cancel Transaction </font>"
                }else if(language == "telugu"){
                    backbtn.text = "<font color='#000000'> రద్దు చేయండి </font>"
                }
            }


            
                //Header/////////////////////////////////////////
              Rectangle {
                id: rec1
                width: parent.width
                height: 80
                color: '#1A2e22'
                anchors.bottomMargin: 30
                anchors.topMargin: 30
                anchors.leftMargin: 100 
                anchors.rightMargin: 100
                
                // Image{
                //     id: image1
                //     width: 200
                //     height: 100
                //     anchors.verticalCenter: parent.verticalCenter
                //     anchors.leftMargin: 100
                //     source: '../dgbg.png'
                //     anchors.left: parent.left
                // }
                
                Image{
                    id: image2
                    width: 155
                    height: 60
                    source: '../assets/gslogo.png'
                    anchors.rightMargin: 100
                    anchors.verticalCenter: parent.verticalCenter
                    anchors.right: parent.right
                }

                Image{
                    width: parent.width
                    height: 5
                    anchors.topMargin: 20
                    anchors.top: image2.bottom
                    source: '../assets/goldline.png'
                    fillMode: Image.PreserveAspectCrop
                    clip: true
                }

                   Text{
                        id: myprice
                        text: selectedvalue
                        font.bold : bool
                        font.pixelSize : 25
                        color: '#000000'
                        visible: false
                        objectName: 'myprice_obj'
                        // anchors.top: button.bottom
                        font.family: Constants.font.family

                        Component.onCompleted: {
                        backend.play_trigger("scanqr", language)
                        backend.save_amount_in_scan(selectedprice)
                        }
                        
                    }
                
                    Text{
                            id: mygrams
                            text: selectedgrams
                            font.bold : bool
                            font.pixelSize : 25
                            color: '#000000'
                            visible: false
                            // anchors.top: button.bottom
                            font.family: Constants.font.family
                            anchors.horizontalCenter: parent.horizontalCenter
                        }
                // Image {
                //     sourceSize.width: parent.width
                //     sourceSize.height: parent.height
                //     source: "../bg.jpg"
                //     fillMode: Image.PreserveAspectCrop
                // }
            }  

            //Body////////////////////////////////////////////
                 GridLayout {
                    anchors.top: rec1.bottom
                    id : grid
                    anchors.fill: parent
                    rows    : 10
                    columnSpacing: 0
                    columns : 12
                    width: parent.width
                    anchors.topMargin: 150     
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
                        Layout.rowSpan   : 10
                        Layout.columnSpan: 6
                        Layout.preferredWidth  : grid.prefWidth(this)
                        Layout.preferredHeight : grid.prefHeight(this)

                        Image{
                           width: parent.width/5*3
                           height: parent.height/5*3
                           anchors.centerIn: parent
                           source: '../myqrcodefinal.jpeg'
                           
                        }

                        
                    }


                    Rectangle {
                        id: rightrec
                        color: '#1A2e22'
                        Layout.rowSpan   : 10
                        Layout.columnSpan: 6
                        Layout.preferredWidth  : grid.prefWidth(this)
                        Layout.preferredHeight : grid.prefHeight(this)

                        Component.onCompleted: {
                            backend.update_amount_in_scan(self)
                        }
                        // Rectangle{
                        //     anchors.verticalCenter: parent.verticalCenter
                        //     width: parent.width
                        //     height: parent.height
                            // anchors.horizontalCenter: parent.horizontalCenter

                            Text{
                                    id: header
                                    text: '<h2>Goldsikka Limited</h2>'
                                    font.bold : bool
                                    width: parent.width/5*4
                                    font.pixelSize : 25
                                    anchors.verticalCenter: parent.verticalCenter
                                    color: '#fff'
                                    // anchors.top: button.bottom
                                    font.family: Constants.font.family
                                    topPadding: -300      
                            }
                            
                            TextField{
                                id: dummytext
                                text: "failure printed"
                                visible: false
                                objectName: "dummytext"
                                onTextChanged: {
                                    stack.push(statusscreen, StackView.Immediate)
                                    // messageBox.visible = true
                                }
                            }
                            

                            // TextField{
                            //     id: paymentcaptured
                            //     text : 'false'
                            //     visible: false
                            //     objectName: "paymentcaptured"
                            //     onTextChanged: {
                            //         stack.push(statusscreen)
                            //     }
                            // }

                            // Popup {
                            //     id: popup
                            //     parent: Overlay.overlay
                            //     x: Math.round((parent.width - width) / 2)
                            //     y: Math.round((parent.height - height) / 2)
                            //     width: 100
                            //     height: 100
                            //     background: "red"
                            // }

                            
                            Button {
                                id: amountprice
                                height: 70
                                anchors.top: header.bottom                      
                                text: ''
                                highlighted: true
                                flat: false
                                padding: 25
                                width: parent.width/4*2
                                palette.buttonText: "black"
                                font.weight: Font.Bold
                                // icon.source: "../icon.png"
                                font.pointSize: 20
                                icon.height: 14
                                icon.width: 14
                                checkable: true
                                objectName: "amountprice_obj"
                                background: Rectangle {
                                    color: "gray"
                                    border.width: 1
                                    border.color: "gold"
                                    radius: 10
                                }

                                

                            }

                            // Text {
                            //     id:notetxt
                            //     text: 'Note * : Inclusive of TAX'
                            //     color: 'white'
                            //     width: 150
                            //     height: 20
                            //     anchors.top: amountprice.bottom 
                            //     topPadding: 2
                                
                            // }


                            Image{
                                id: bhimimage
                                width: 200
                                height: 100
                                source: '../bhim.png'
                                anchors.top: amountprice.bottom
                                anchors.topMargin: 100
                            }

                            Image{
                                id: upiimage
                                width: 200
                                height: 100
                                source: '../upi.png'
                                anchors.left: bhimimage.right
                                anchors.top: amountprice.bottom
                                anchors.leftMargin: 50
                                anchors.topMargin: 100
                            }


                            // Rectangle {
                            //     width: amounttext.implicitWidth*1
                            //     height: amounttext.implicitHeight*0.5+5
                            //     anchors.top: bhimimage.bottom
                            //     color: 'red'
                                
                            //     Text{
                            //         id: amounttext
                            //         text: '<h5>100.00</h5>'
                            //         font.bold : bool
                            //         width: parent.width/5*4
                            //         font.pixelSize : 25
                            //         topPadding: 10
                            //         leftPadding: 10
                            //         rightPadding: 10
                            //         bottomPadding: 10
                            //         // anchors.top: button.bottom
                            //         font.family: Constants.font.family
                                                                      
                            //     }
                            
                            // }

                        // }

                        Button {
                                id: backbtn
                                height: 70
                                anchors.bottomMargin: 30
                                anchors.bottom: parent.bottom 
                                anchors.right: parent.right                           
                                text: ''
                                highlighted: true
                                flat: false
                                padding: 25
                                width: parent.width/4*2
                                anchors.rightMargin: -30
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
                                       stack.push(failedscreen, StackView.Immediate)
                                    }
                                    // onClicked: {
                                    //         var component = Qt.createComponent("main.qml")
                                    //         win = component.createObject(root)
                                    //         win.show()
                                    //     }
                                }
                            }

                    }
            }

        }  
    }

    Component {
        id: statusscreen

        Item{
            width: parent.width
            height: parent.height

            Component.onCompleted: {
                if(language == "hindi"){
                    paymentstatustxt.text = "<h4> लेन-देन सफल </h4>"
                }else if(language == "english"){
                    paymentstatustxt.text = "<h4> Payment Successful </h4>"
                }else if(language == "telugu"){
                    paymentstatustxt.text = "<h4> లావాదేవీ విజయవంతమైంది </h4>"
                }
            }

            Rectangle {
                id: rec1
                width: parent.width
                height: 80
                color: '#1A2e22'
                anchors.bottomMargin: 30
                anchors.topMargin: 30
                anchors.leftMargin: 100 
                anchors.rightMargin: 100
                
                // Image{
                //     id: image1
                //     width: 200
                //     height: 100
                //     anchors.verticalCenter: parent.verticalCenter
                //     anchors.leftMargin: 100
                //     source: '../dgbg.png'
                //     anchors.left: parent.left
                // }
                
                Image{
                    id: image2
                    width: 155
                    height: 60
                    source: '../assets/gslogo.png'
                    anchors.rightMargin: 100
                    anchors.verticalCenter: parent.verticalCenter
                    anchors.right: parent.right
                }

                Image{
                    width: parent.width
                    height: 5
                    anchors.topMargin: 20
                    anchors.top: image2.bottom
                    source: '../assets/goldline.png'
                    fillMode: Image.PreserveAspectCrop
                    clip: true
                }
                // Image {
                //     sourceSize.width: parent.width
                //     sourceSize.height: parent.height
                //     source: "../bg.jpg"
                //     fillMode: Image.PreserveAspectCrop
                // }
            }

            Rectangle {
                id: rec2
                width: parent.width
                anchors.fill : parent
                color: '#1A2e22'
                anchors.topMargin: 150

                Component.onCompleted: {
                 backend.play_trigger('success', language)
                }

               

                Rectangle {
                    width: parent.width
                    color: '#1A2e22'
                    height: rec2.height/5*3
                    anchors.verticalCenter: rec2.verticalCenter
                    //  Component.onCompleted: {
                // function delay() {
                //     timer = new Timer();
                //     timer.interval = 2000;
                //     timer.repeat = false;
                //     timer.start();
                // }
               
                // delay();
                // stack.push(pleasewait_screen)
                // }
                    
                AnimatedImage {
                    id: successgif
                    anchors.horizontalCenter: parent.horizontalCenter
                    width: 150
                    height: 150
                    source: '../success.gif'
                }
                Timer {
                    id: timer1
                    interval: 5000
                    onTriggered: stack.push(pleasewait_screen, StackView.Immediate)
                }
                Text{
                    id: paymentstatustxt
                    anchors.top: successgif.bottom
                    topPadding: 100
                    font.pixelSize: 48
                    text: ''
                    anchors.horizontalCenter: parent.horizontalCenter
                    color : 'white'

                    Component.onCompleted: {
                        timer1.start()
                    }
                }
                }
            }
        
        }
    }
    
    Component {
        id: failedscreen

        Item{
            width: parent.width
            height: parent.height

            Component.onCompleted: {
                if(language == "hindi"){
                    paymentstatustxt1.text = "<h4> रद्द किया गया </h4>"
                }else if(language == "english"){
                    paymentstatustxt1.text = "<h4> Transaction Cancelled </h4>"
                }else if(language == "telugu"){
                    paymentstatustxt1.text = "<h4> రద్దు చేయబడింది </h4>"
                }

            }

             Rectangle {
                id: rec1
                width: parent.width
                height: 80
                color: '#1A2e22'
                anchors.bottomMargin: 30
                anchors.topMargin: 30
                anchors.leftMargin: 100 
                anchors.rightMargin: 100
                
                // Image{
                //     id: image1
                //     width: 200
                //     height: 100
                //     anchors.verticalCenter: parent.verticalCenter
                //     anchors.leftMargin: 100
                //     source: '../dgbg.png'
                //     anchors.left: parent.left
                // }
                
                Image{
                    id: image2
                    width: 155
                    height: 60
                    source: '../assets/gslogo.png'
                    anchors.rightMargin: 100
                    anchors.verticalCenter: parent.verticalCenter
                    anchors.right: parent.right
                }

                Image{
                    width: parent.width
                    height: 5
                    anchors.topMargin: 20
                    anchors.top: image2.bottom
                    source: '../assets/goldline.png'
                    fillMode: Image.PreserveAspectCrop
                    clip: true
                }
                // Image {
                //     sourceSize.width: parent.width
                //     sourceSize.height: parent.height
                //     source: "../bg.jpg"
                //     fillMode: Image.PreserveAspectCrop
                // }
            }

            Rectangle {
                id: rec2
                width: parent.width
                anchors.fill : parent
                color: '#1A2e22'
                anchors.topMargin: 150

                Component.onCompleted: {
                 backend.play_trigger('canceled', language)
                }

               

                Rectangle {
                    width: parent.width
                    color: '#1A2e22'
                    height: rec2.height/5*3
                    anchors.verticalCenter: rec2.verticalCenter
                    //  Component.onCompleted: {
                // function delay() {
                //     timer = new Timer();
                //     timer.interval = 2000;
                //     timer.repeat = false;
                //     timer.start();
                // }
               
                // delay();
                // stack.push(pleasewait_screen)
                // }
                    
                AnimatedImage {
                    id: successgif
                    anchors.horizontalCenter: parent.horizontalCenter
                    width: 200
                    height: 200
                    source: '../cancel.gif'
                }
                Timer {
                    id: timer1
                    interval: 5000
                    onTriggered: {
                        backend.canceltransaction(currTime)
                        stack.clear()
                        stack.push(firstscreen, StackView.Immediate)
                        lockstatus = false
                        backend.pricespage("show")
                    }
                }
                Text{
                    id: paymentstatustxt1
                    anchors.top: successgif.bottom
                    topPadding: 100
                    font.pixelSize: 48
                    text: ''
                    anchors.horizontalCenter: parent.horizontalCenter
                    color : 'white'

                    Component.onCompleted: {
                        timer1.start()
                    }
                }
                }
            }
        
        }
    }

    Component {
        id: pleasewait_screen

        Item{
            width: parent.width
            height: parent.height
            // property string denom

            Component.onCompleted: {
                if(language == "hindi"){
                    pleasewaittxt.text = "<h3> कृपया सिक्का देते समय प्रतीक्षा करें </h3>"
                }else if(language == "english"){
                    pleasewaittxt.text = "<h3>PLEASE WAIT WHILE DISPENSING COIN</h3>"
                }else if(language == "telugu"){
                    pleasewaittxt.text = "<h3> నాణెం పంపిణీ చేస్తున్నప్పుడు దయచేసి వేచి ఉండండి </h3>"
                }
                backend.dispense_trigger("test")
                backend.play_trigger('dispense', language)
            }

             Rectangle {
                id: rec1
                width: parent.width
                height: 80
                color: '#1A2e22'
                anchors.bottomMargin: 30
                anchors.topMargin: 30
                anchors.leftMargin: 100 
                anchors.rightMargin: 100
                
                // Image{
                //     id: image1
                //     width: 200
                //     height: 100
                //     anchors.verticalCenter: parent.verticalCenter
                //     anchors.leftMargin: 100
                //     source: '../dgbg.png'
                //     anchors.left: parent.left
                // }
                
                Image{
                    id: image2
                    width: 155
                    height: 60
                    source: '../assets/gslogo.png'
                    anchors.rightMargin: 100
                    anchors.verticalCenter: parent.verticalCenter
                    anchors.right: parent.right
                }

                Image{
                    width: parent.width
                    height: 5
                    anchors.topMargin: 20
                    anchors.top: image2.bottom
                    source: '../assets/goldline.png'
                    fillMode: Image.PreserveAspectCrop
                    clip: true
                }
                // Image {
                //     sourceSize.width: parent.width
                //     sourceSize.height: parent.height
                //     source: "../bg.jpg"
                //     fillMode: Image.PreserveAspectCrop
                // }
            }

            Rectangle {
                id: rec2
                width: parent.width
                anchors.fill : parent
                color: '#1A2e22'
                anchors.topMargin: 150

                Rectangle {
                    width: parent.width
                    color: '#1A2e22'
                    height: rec2.height/5*3
                    anchors.verticalCenter: rec2.verticalCenter
                    
                AnimatedImage {
                    id: successgif
                    anchors.horizontalCenter: parent.horizontalCenter
                    width: 200
                    height: 200
                    source: '../gsloading.gif'
                }

                Timer {
                    id: timer2
                    interval: 5000
                    onTriggered: stack.push(print_screen,StackView.Immediate)
                }

                Text{
                    id: pleasewaittxt
                    anchors.top: successgif.bottom
                    topPadding: 100
                    font.pixelSize: 36
                    text: ''
                    anchors.horizontalCenter: parent.horizontalCenter
                    color : 'white'

                    Component.onCompleted: {
                        timer2.start()
                    }
                }
                }
            }
        }
    }

    Component {
        id: print_screen

        Item{
            width: parent.width
            height: parent.height

            Component.onCompleted: {
                if(language == "hindi"){
                    printtxt.text = "<h3> कृपया अपनी रसीद एकत्र करें </h3>"
                }else if(language == "english"){
                    printtxt.text = "<h3>PLEASE COLLECT YOUR RECEIPT </h3>"
                }else if(language == "telugu"){
                    printtxt.text = "<h3> దయచేసి మీ రసీదుని సేకరించండి </h3>"
                }
                backend.play_trigger('print', language)
                backend.print_trigger("GLATM01-10001")
            }

             Rectangle {
                id: rec1
                width: parent.width
                height: 80
                color: '#1A2e22'
                anchors.bottomMargin: 30
                anchors.topMargin: 30
                anchors.leftMargin: 100 
                anchors.rightMargin: 100
                
                // Image{
                //     id: image1
                //     width: 200
                //     height: 100
                //     anchors.verticalCenter: parent.verticalCenter
                //     anchors.leftMargin: 100
                //     source: '../dgbg.png'
                //     anchors.left: parent.left
                // }
                
                Image{
                    id: image2
                    width: 155
                    height: 60
                    source: '../assets/gslogo.png'
                    anchors.rightMargin: 100
                    anchors.verticalCenter: parent.verticalCenter
                    anchors.right: parent.right
                }

                Image{
                    width: parent.width
                    height: 5
                    anchors.topMargin: 20
                    anchors.top: image2.bottom
                    source: '../assets/goldline.png'
                    fillMode: Image.PreserveAspectCrop
                    clip: true
                }
                // Image {
                //     sourceSize.width: parent.width
                //     sourceSize.height: parent.height
                //     source: "../bg.jpg"
                //     fillMode: Image.PreserveAspectCrop
                // }
            }

            Rectangle {
                id: rec2
                width: parent.width
                anchors.fill : parent
                color: '#1A2e22'
                anchors.topMargin: 150

                Rectangle {
                    width: parent.width
                    color: '#1A2e22'
                    height: rec2.height/5*3
                    anchors.verticalCenter: rec2.verticalCenter
                    
                Image {
                    id: successgif
                    anchors.horizontalCenter: parent.horizontalCenter
                    width: 200
                    height: 200
                    source: '../printwhite.png'
                }

                Timer {
                    id: timer2
                    interval: 5000
                    onTriggered: stack.push(thankyou_screen,StackView.Immediate)
                }

                Text{
                    id: printtxt
                    anchors.top: successgif.bottom
                    topPadding: 100
                    font.pixelSize: 36
                    text: ''
                    anchors.horizontalCenter: parent.horizontalCenter
                    color : 'white'

                    Component.onCompleted: {
                        timer2.start()
                    }
                }
                }
            }
        }
    }

    Component {
        id: thankyou_screen

        Item{
            width: parent.width
            height: parent.height


            Component.onCompleted: {
                if(language == "hindi"){
                    thanktxt.text = "<h3> धन्यवाद और कृपया फिर से पधारें </h3>"
                }else if(language == "english"){
                    thanktxt.text = "<h3>Thank You & Please Visit Again </h3>"
                }else if(language == "telugu"){
                    thanktxt.text = "<h3> ధన్యవాదాలు మరియు దయచేసి మళ్లీ సందర్శించండి </h3>"
                }
                backend.play_trigger('thankyou', language)
                language = "english"
                backend.updatestock_trig("hfbfg")
            }

            Rectangle {
                id: rec1
                width: parent.width
                height: 80
                color: '#1A2e22'
                anchors.bottomMargin: 30
                anchors.topMargin: 30
                anchors.leftMargin: 100 
                anchors.rightMargin: 100
                
                // Image{
                //     id: image1
                //     width: 200
                //     height: 100
                //     anchors.verticalCenter: parent.verticalCenter
                //     anchors.leftMargin: 100
                //     source: '../dgbg.png'
                //     anchors.left: parent.left
                // }
                
                Image{
                    id: image2
                    width: 155
                    height: 60
                    source: '../assets/gslogo1.png'
                    anchors.rightMargin: 100
                    anchors.verticalCenter: parent.verticalCenter
                    anchors.right: parent.right
                }

                Image{
                    width: parent.width
                    height: 5
                    anchors.topMargin: 20
                    anchors.top: image2.bottom
                    source: '../assets/goldline.png'
                    fillMode: Image.PreserveAspectCrop
                    clip: true
                }
                // Image {
                //     sourceSize.width: parent.width
                //     sourceSize.height: parent.height
                //     source: "../bg.jpg"
                //     fillMode: Image.PreserveAspectCrop
                // }
            }

            Rectangle {
                id: rec2
                width: parent.width
                anchors.fill : parent
                color: '#1A2e22'
                anchors.topMargin: 150

                Rectangle {
                    width: parent.width
                    color: '#1A2e22'
                    height: rec2.height/5*3
                    anchors.verticalCenter: rec2.verticalCenter
                    
                Image {
                    id: successgif
                    anchors.horizontalCenter: parent.horizontalCenter
                    width: 300
                    height: 250
                    source: '../assets/gswhitelogo.png'
                }

                Timer {
                    id: timer3
                    interval: 10000
                    onTriggered: {
                        stack.clear()
                        stack.push(firstscreen, StackView.Immediate)
                        lockstatus = false
                        backend.pricespage("show")
                    }
                }

                

                Text{
                    id: thanktxt
                    anchors.top: successgif.bottom
                    topPadding: 100
                    font.pixelSize: 36
                    text: ''
                    anchors.horizontalCenter: parent.horizontalCenter
                    color : 'white'

                    Component.onCompleted: {
                        timer3.start()
                    }
                }
               
                }
            }
        }
    }

    Component {
        id: silver_secondscreen 

        Item {
            width: parent.width
            height: parent.height

        Component.onCompleted: {
            // backend.play_trigger("selectgrams", language)
            backend.capture_trigger("Start")

            if(language == "hindi"){
                selecthead.text = "<h2> कृपया ग्राम चुनिए </h2>"
                // clickhere1.text = "<font color='#000000'> जारी रखना </font>"
                clickhere2.text = "<font color='#000000'> पीछे </font>"
            }else if(language == "english"){
                selecthead.text = "<h3>PLEASE SELECT GRAMS</h3>"
                // clickhere1.text = "<font color='#000000'> Continue >> </font>"
                clickhere2.text = "<font color='#000000'> Back </font>"
            }else if(language == "telugu"){
                selecthead.text = "<h3>గ్దయచేసి గ్రాములను ఎంచుకోండి</h3>"
                // clickhere1.text = "<font color='#000000'> కొనసాగించు </font>"
                clickhere2.text = "<font color='#000000'> వెనుకకు </font>"
            }
            
        }

        Rectangle {
                id: rec1
                width: parent.width
                height: 80
                color: '#1A2e22'
                anchors.bottomMargin: 30
                anchors.topMargin: 30
                anchors.leftMargin: 100 
                anchors.rightMargin: 100
                
                // Image{
                //     id: image1
                //     width: 200
                //     height: 100
                //     anchors.verticalCenter: parent.verticalCenter
                //     anchors.leftMargin: 100
                //     source: '../dgbg.png'
                //     anchors.left: parent.left
                // }
                
                Image{
                    id: image2
                    width: 155
                    height: 60
                    source: '../assets/gslogo.png'
                    anchors.rightMargin: 100
                    anchors.verticalCenter: parent.verticalCenter
                    anchors.right: parent.right
                }

                Image{
                    width: parent.width
                    height: 5
                    anchors.topMargin: 20
                    anchors.top: image2.bottom
                    source: '../assets/goldline.png'
                    fillMode: Image.PreserveAspectCrop
                    clip: true
                }
                // Image {
                //     sourceSize.width: parent.width
                //     sourceSize.height: parent.height
                //     source: "../bg.jpg"
                //     fillMode: Image.PreserveAspectCrop
                // }
            }

        Rectangle {
            id: rec2
            anchors.fill: parent
            color: '#1A2e22'
            anchors.topMargin: 150

            Text {
                    id: selecthead
                    anchors.top: cardimage1.bottom
                    text: ''
                    font.bold : bool
                    leftPadding: 30
                    bottomPadding: 30
                    topPadding: 30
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
                    // color: '#1A2e22'
                    color: '#1A2e22'
                    width: rec2.width/10*7
                    height: rec2.height
                    Layout.rowSpan   : 10
                    Layout.columnSpan: 8
                    Layout.preferredWidth  : grid.prefWidth(this)
                    Layout.preferredHeight : grid.prefHeight(this)
                    
                    GridLayout {
                        id : grid2
                        anchors.fill: leftrec.width
                        width: leftrec.width
                        rows    : 10
                        columns : 10
                        height: leftrec.height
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
                            width: leftrec.width/2
                            height: leftrec.height
                            Layout.rowSpan   : 10
                            Layout.columnSpan: 4
                            Layout.preferredWidth  : grid2.prefWidth1(this)
                            Layout.preferredHeight : grid2.prefHeight1(this)
                            color: '#1A2e22'
                            Image{
                                id: cardimage1
                                width: 225
                                height: 355
                                source: '../assets/silver/silver1.png'
                                anchors.centerIn: cardrec1
                                MouseArea {
                                    anchors.fill: parent
                                    onClicked: {
                                        selectedprice = price19191.text
                                        stack.push(thirdscreen,  {value: price19191.text, denom: 10}, StackView.Immediate)
                                    }
                                }
                               
                            }
                            Text {
                                id: price19191
                                anchors.top: cardimage1.bottom
                                text: ''
                                font.bold : bool
                                anchors.topMargin: 10
                                font.pixelSize : 25
                                color: '#fff'
                                // anchors.top: button.bottom
                                font.family: Constants.font.family
                                anchors.horizontalCenter: parent.horizontalCenter

                                Component.onCompleted: {
                                    console.log("hi hi hi hi hi hi",silverprice)
                                    price19191.text = '<h5>₹ '+ Math.round(silverprice/10) + '</h5>'
                                    console.log(price19191.text)
                                }     
                            }
                        }
                        Rectangle{
                            id: cardrec2
                            width: leftrec.width/2
                            height: leftrec.height
                            Layout.rowSpan   : 10
                            Layout.columnSpan: 4
                            Layout.preferredWidth  : grid2.prefWidth1(this)
                            Layout.preferredHeight : grid2.prefHeight1(this)
                            color: '#1A2e22'
                            Image{
                                id: cardimage2
                                width: 225
                                height: 355
                                source: '../assets/silver/silver2.png'
                                anchors.centerIn: cardrec2
                                MouseArea {
                                    anchors.fill: parent
                                    onClicked: {
                                        selectedprice = price2191.text
                                        stack.push(thirdscreen, {value: price2191.text, denom: 0.5}, StackView.Immediate)
                                    }
                                }
                               
                            }
                            Text {
                                id: price2191
                                anchors.top: cardimage2.bottom
                                text: ''
                                font.bold : bool
                                anchors.topMargin: 10
                                font.pixelSize : 25
                                color: '#fff'
                                // anchors.top: button.bottom
                                font.family: Constants.font.family
                                anchors.horizontalCenter: parent.horizontalCenter

                                Component.onCompleted: {
                                    console.log("hi hi hi hi hi hi",silverprice)
                                    price2191.text = '<h5>₹ '+ Math.round(silverprice/10*2) + '</h5>'
                                    console.log(price2191.text)
                                }     
                            }
                        }
                                 
                    }

                    // GridLayout {
                    //     id : grid3
                    //     anchors.fill: leftrec.width
                    //     width: leftrec.width
                    //     rows    : 5
                    //     columns : 12
                    //     anchors.topMargin: 20
                    //     anchors.top: grid2.bottom
                    //     property double colMulti1 : grid.width / grid.columns
                    //     property double rowMulti1 : grid.height / grid.rows
                    //     function prefWidth1(item){
                    //         return colMulti1 * item.Layout.columnSpan
                    //     }
                    //     function prefHeight1(item){
                    //         return rowMulti1 * item.Layout.rowSpan
                    //     }

                    //     Rectangle{
                    //         id: cardrec5
                    //         Layout.rowSpan   : 5
                    //         width: grid2.width/3
                    //         Layout.preferredWidth  : grid2.prefWidth1(this)
                    //         Layout.preferredHeight : grid2.prefHeight1(this)
                    //         color: '#1A2e22'
                    //         Image{
                    //             id: cardimage5
                    //             width: 125
                    //             height: 225
                    //             source: '../assets/gold/gold4.png'
                    //             anchors.horizontalCenter: parent.horizontalCenter
                    //             MouseArea {
                    //                 anchors.fill: parent
                    //                 onClicked: {
                    //                     selectedprice = price5.text
                    //                     stack.push(thirdscreen, {value: price5.text, denom: 10 })
                    //                 }
                    //             }
                    //         }
                    //         Text {
                    //             id: price5
                    //             anchors.top: cardimage5.bottom
                    //             text: ''
                    //             font.bold : bool
                    //             anchors.topMargin: 10
                    //             font.pixelSize : 25
                    //             color: '#fff'
                    //             // anchors.top: button.bottom
                    //             font.family: Constants.font.family
                    //             anchors.horizontalCenter: parent.horizontalCenter

                    //             Component.onCompleted: {
                    //                 price5.text = '<h5>₹ '+ Math.round(lockprice*5) + '</h5>'
                    //             } 
                    //         }
                    //     }

                    //     Rectangle{
                    //         id: cardrec6
                    //         Layout.rowSpan   : 5
                    //         width: grid2.width/3
                    //         Layout.preferredWidth  : grid2.prefWidth1(this)
                    //         Layout.preferredHeight : grid2.prefHeight1(this)
                    //         color: '#1A2e22'
                    //         Image{
                    //             id: cardimage6
                    //             width: 125
                    //             height: 225
                    //             source: '../assets/gold/gold5.png'
                    //             anchors.horizontalCenter: parent.horizontalCenter
                    //             MouseArea {
                    //                 anchors.fill: parent
                    //                 onClicked: {
                    //                     selectedprice = price6.text
                    //                     stack.push(thirdscreen, {value: price6.text, denom: 20 })
                    //                 }
                    //             }
                    //         }
                    //         Text {
                    //             id: price6
                    //             anchors.top: cardimage6.bottom
                    //             text: ''
                    //             font.bold : bool
                    //             anchors.topMargin: 10
                    //             font.pixelSize : 25
                    //             color: '#fff'
                    //             // anchors.top: button.bottom
                    //             font.family: Constants.font.family
                    //             anchors.horizontalCenter: parent.horizontalCenter

                    //             Component.onCompleted: {
                    //                 price6.text = '<h5>₹ '+ Math.round(lockprice*10) + '</h5>'
                    //             } 
                    //         }
                    //     }

                    //     Rectangle{
                    //         id: cardrec7
                    //         Layout.rowSpan   : 5
                    //         width: grid2.width/3
                    //         Layout.preferredWidth  : grid2.prefWidth1(this)
                    //         Layout.preferredHeight : grid2.prefHeight1(this)
                    //         color: '#1A2e22'
                    //         Image{
                    //             id: cardimage7
                    //             width: 125
                    //             height: 225
                    //             source: '../assets/gold/gold6.png'
                    //             anchors.horizontalCenter: parent.horizontalCenter
                    //             MouseArea {
                    //                 anchors.fill: parent
                    //                 onClicked: {
                    //                     selectedprice = price7.text
                    //                     stack.push(thirdscreen, {value: price7.text, denom: 50})
                    //                 }
                    //             }
                    //         }
                    //         Text {
                    //             id: price7
                    //             anchors.top: cardimage7.bottom
                    //             text: ''
                    //             font.bold : bool
                    //             anchors.topMargin: 10
                    //             font.pixelSize : 25
                    //             anchors.horizontalCenter: parent.horizontalCenter
                    //             color: '#fff'
                    //             // anchors.top: button.bottom
                    //             font.family: Constants.font.family

                    //             Component.onCompleted: {
                    //                 price7.text = '<h5>₹ '+ Math.round(lockprice*20) + '</h5>'
                    //             } 
                    //         }
                    //     }
                    // }

                    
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
                                height: 70
                                anchors.verticalCenter: parent.verticalCenter                            
                                text: ''
                                visible: false
                                highlighted: true
                                flat: false
                                padding: 25
                                width: parent.width/10*2+10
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
                                height: 70
                                anchors.verticalCenter: parent.verticalCenter                            
                                text: ''
                                highlighted: true
                                flat: false
                                padding: 25
                                width: parent.width/10*2+10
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
                                        stack.pop(StackView.Immediate)
                                    }
                                    // onClicked: {
                                    //         var component = Qt.createComponent("main.qml")
                                    //         win = component.createObject(root)
                                    //         win.show()
                                    //     }
                                }
                            }
                        }
                    }
                }
            }
        }

        }
    }

    Component {
        id: pendants_screen

        Item{
            width: parent.width
            height: parent.height

            Component.onCompleted: {
            // backend.play_trigger("selectanypendant", language)
            // backend.capture_trigger("Start")

            if(language == "hindi"){
                selecthead.text = "<h2> कोई भी विकल्प चुनें </h2>"
                clickhere1.text = "<font color='#000000'> जारी रखना </font>"
                clickhere2.text = "<font color='#000000'> पीछे </font>"
            }else if(language == "english"){
                selecthead.text = "<h3>SELECT ANY PENDANT </h3>"
                clickhere1.text = "<font color='#000000'> Continue >> </font>"
                clickhere2.text = "<font color='#000000'> Back </font>"
            }else if(language == "telugu"){
                selecthead.text = "<h3>ఏదైనా ఎంపికను ఎంచుకోండి</h3>"
                clickhere1.text = "<font color='#000000'> కొనసాగించు </font>"
                clickhere2.text = "<font color='#000000'> వెనుకకు </font>"
            }
                    }

            Rectangle {
                id: rec1
                width: parent.width
                height: 80
                color: '#1A2e22'
                anchors.bottomMargin: 30
                anchors.topMargin: 30
                anchors.leftMargin: 100 
                anchors.rightMargin: 100
                
                Image{
                    id: image2
                    width: 155
                    height: 60
                    source: '../assets/gslogo.png'
                    anchors.rightMargin: 100
                    anchors.verticalCenter: parent.verticalCenter
                    anchors.right: parent.right
                }

                Image{
                    width: parent.width
                    height: 5
                    anchors.topMargin: 20
                    anchors.top: image2.bottom
                    source: '../assets/goldline.png'
                    fillMode: Image.PreserveAspectCrop
                    clip: true
                }
            }

        Rectangle {
            id: rec2
            anchors.fill: parent
            color: '#1A2e22'
            anchors.topMargin: 150

            Text {
                    id: selecthead
                    anchors.top: cardimage1.bottom
                    text: '<h3>SELECT ANY OPTION</h3>'
                    font.bold : bool
                    leftPadding: 30
                    bottomPadding: 30
                    topPadding: 10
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
                            width: grid2.width/3
                            Layout.preferredWidth  : grid2.prefWidth1(this)
                            Layout.preferredHeight : grid2.prefHeight1(this)
                            color: '#1A2e22'
                            Image{
                                id: cardimage1
                                width: 155
                                height: 225
                                source: '../assets/pendants/pendant_1.png'
                                anchors.horizontalCenter: parent.horizontalCenter
                                MouseArea {
                                    anchors.fill: parent
                                    onClicked: {
                                        selectedprice = price1.text
                                        stack.push(thirdscreen, {value: price1.text, denom: 0.5}, StackView.Immediate)
                                    }
                                }
                               
                            }
                            Text {
                                id: price1
                                anchors.top: cardimage1.bottom
                                text: ''
                                font.bold : bool
                                anchors.topMargin: 10
                                font.pixelSize : 25
                                color: '#fff'
                                // anchors.top: button.bottom
                                font.family: Constants.font.family
                                anchors.horizontalCenter: parent.horizontalCenter

                                Component.onCompleted: {
                                    price1.text = '<h5>₹ '+ Math.round(lockprice/2) + '</h5>'
                                }     
                            }
                        }
                        Rectangle{
                            id: cardrec2
                            Layout.rowSpan   : 5
                            width: grid2.width/3
                            Layout.preferredWidth  : grid2.prefWidth1(this)
                            Layout.preferredHeight : grid2.prefHeight1(this)
                            color: '#1A2e22'
                            Image{
                                id: cardimage2
                                width: 155
                                height: 225
                                source: '../assets/pendants/pendant_2.png'
                                anchors.horizontalCenter: parent.horizontalCenter
                                MouseArea {
                                    anchors.fill: parent
                                    onClicked: {
                                        selectedprice = price2.text
                                        stack.push(thirdscreen,{value: price2.text, denom: 1},StackView.Immediate)
                                    }
                                }
                            }
                            Text {
                                id: price2
                                anchors.top: cardimage2.bottom
                                text: ''
                                font.bold : bool
                                anchors.topMargin: 10
                                font.pixelSize : 25
                                color: '#fff'
                                // anchors.top: button.bottom
                                font.family: Constants.font.family
                                anchors.horizontalCenter: parent.horizontalCenter

                                Component.onCompleted: {
                                    price2.text = '<h5>₹ '+ Math.round(lockprice) + '</h5>'
                                } 
                            }
                        }
                        Rectangle{
                            id: cardrec3
                            Layout.rowSpan   : 5
                            width: grid2.width/3
                            Layout.preferredWidth  : grid2.prefWidth1(this)
                            Layout.preferredHeight : grid2.prefHeight1(this)
                            color: '#1A2e22'
                            AnimatedImage{
                                id: cardimage3
                                width: 155
                                height: 225
                                source: '../assets/pendants/pendant_1.gif'
                                anchors.horizontalCenter: parent.horizontalCenter
                                MouseArea {
                                    anchors.fill: parent
                                    onClicked: {
                                        selectedprice = price3.text
                                        stack.push(thirdscreen, {value: price3.text, denom: 2}, StackView.Immediate)
                                    }
                                }
                            }
                            Text {
                                id: price3
                                anchors.top: cardimage3.bottom
                                text: ''
                                font.bold : bool
                                anchors.topMargin: 10
                                font.pixelSize : 25
                                anchors.horizontalCenter: parent.horizontalCenter
                                color: '#fff'
                                // anchors.top: button.bottom
                                font.family: Constants.font.family

                                Component.onCompleted: {
                                    price3.text = '<h5>₹ '+ Math.round(lockprice*2) + '</h5>'
                                } 
                            }
                        }
                        // Rectangle{
                        //     id: cardrec4
                        //     Layout.rowSpan   : 5
                        //     width: grid2.width/4
                        //     Layout.preferredWidth  : grid2.prefWidth1(this)
                        //     Layout.preferredHeight : grid2.prefHeight1(this)
                        //     color: '#1A2e22'
                        //     Image{
                        //         id: cardimage4
                        //         width: 155
                        //         anchors.horizontalCenter: parent.horizontalCenter
                        //         height: 225
                        //         source: '../assets/gold/gold1.png'
                        //         MouseArea {
                        //             anchors.fill: parent
                        //             onClicked: {
                        //                 selectedprice = price4.text
                        //                 stack.push(thirdscreen, {value: price4.text, denom: 5})
                        //             }
                        //         }
                        //     }
                        //     Text {
                        //         id: price4
                        //         anchors.top: cardimage4.bottom
                        //         text: ''
                        //         font.bold : bool
                        //         anchors.topMargin: 10
                        //         anchors.horizontalCenter: parent.horizontalCenter
                        //         font.pixelSize : 25
                        //         color: '#fff'
                        //         // anchors.top: button.bottom
                        //         font.family: Constants.font.family

                        //         Component.onCompleted: {
                        //             price4.text = '<h5>₹ '+ Math.round(lockprice*5) + '</h5>'
                        //         } 
                        //     }
                        // }                      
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
                            width: grid2.width/3
                            Layout.preferredWidth  : grid2.prefWidth1(this)
                            Layout.preferredHeight : grid2.prefHeight1(this)
                            color: '#1A2e22'
                            Image{
                                id: cardimage5
                                width: 155
                                height: 225
                                source: '../assets/pendants/pendant_4.png'
                                anchors.horizontalCenter: parent.horizontalCenter
                                MouseArea {
                                    anchors.fill: parent
                                    onClicked: {
                                        selectedprice = price5.text
                                        stack.push(thirdscreen,{value: price5.text, denom: 10 }, StackView.Immediate)
                                    }
                                }
                            }
                            Text {
                                id: price5
                                anchors.top: cardimage5.bottom
                                text: ''
                                font.bold : bool
                                anchors.topMargin: 10
                                font.pixelSize : 25
                                color: '#fff'
                                // anchors.top: button.bottom
                                font.family: Constants.font.family
                                anchors.horizontalCenter: parent.horizontalCenter

                                Component.onCompleted: {
                                    price5.text = '<h5>₹ '+ Math.round(lockprice*5) + '</h5>'
                                } 
                            }
                        }

                        Rectangle{
                            id: cardrec6
                            Layout.rowSpan   : 5
                            width: grid2.width/3
                            Layout.preferredWidth  : grid2.prefWidth1(this)
                            Layout.preferredHeight : grid2.prefHeight1(this)
                            color: '#1A2e22'
                            Image{
                                id: cardimage6
                                width: 155
                                height: 225
                                source: '../assets/pendants/pendant_5.png'
                                anchors.horizontalCenter: parent.horizontalCenter
                                MouseArea {
                                    anchors.fill: parent
                                    onClicked: {
                                        selectedprice = price6.text
                                        stack.push(thirdscreen, {value: price6.text, denom: 20 }, StackView.Immediate)
                                    }
                                }
                            }
                            Text {
                                id: price6
                                anchors.top: cardimage6.bottom
                                text: ''
                                font.bold : bool
                                anchors.topMargin: 10
                                font.pixelSize : 25
                                color: '#fff'
                                // anchors.top: button.bottom
                                font.family: Constants.font.family
                                anchors.horizontalCenter: parent.horizontalCenter

                                Component.onCompleted: {
                                    price6.text = '<h5>₹ '+ Math.round(lockprice*10) + '</h5>'
                                } 
                            }
                        }

                        Rectangle{
                            id: cardrec7
                            Layout.rowSpan   : 5
                            width: grid2.width/3
                            Layout.preferredWidth  : grid2.prefWidth1(this)
                            Layout.preferredHeight : grid2.prefHeight1(this)
                            color: '#1A2e22'
                            Image{
                                id: cardimage7
                                width: 155
                                height: 225
                                source: '../assets/pendants/pendants_6.png'
                                anchors.horizontalCenter: parent.horizontalCenter
                                MouseArea {
                                    anchors.fill: parent
                                    onClicked: {
                                        selectedprice = price7.text
                                        stack.push(thirdscreen, {value: price7.text, denom: 50},  StackView.Immediate)
                                    }
                                }
                            }
                            Text {
                                id: price7
                                anchors.top: cardimage7.bottom
                                text: ''
                                font.bold : bool
                                anchors.topMargin: 10
                                font.pixelSize : 25
                                anchors.horizontalCenter: parent.horizontalCenter
                                color: '#fff'
                                // anchors.top: button.bottom
                                font.family: Constants.font.family

                                Component.onCompleted: {
                                    price7.text = '<h5>₹ '+ Math.round(lockprice*20) + '</h5>'
                                } 
                            }
                        }

                    }

                    //     Rectangle{
                    //         id: cardrec8
                    //         Layout.rowSpan   : 5
                    //         width: grid2.width/4
                    //         Layout.preferredWidth  : grid2.prefWidth1(this)
                    //         Layout.preferredHeight : grid2.prefHeight1(this)
                    //         color: '#1A2e22'
                    //         Image{
                    //             id: cardimage8
                    //             width: 125
                    //             anchors.horizontalCenter: parent.horizontalCenter
                    //             height: 225
                    //             source: '../goldbar.png'
                    //             MouseArea {
                    //                 anchors.fill: parent
                    //                 onClicked: {
                    //                     selectedprice = price8.text
                    //                     console.log(selectedprice)
                    //                     // selectedprice.substring(5)
                    //                     stack.push(thirdscreen, {value: price8.text, denom: 100 })
                    //                 }
                    //             }
                    //         }
                    //         Text {
                    //             id: price8
                    //             anchors.top: cardimage8.bottom
                    //             text: ''
                    //             font.bold : bool
                    //             anchors.topMargin: 10
                    //             anchors.horizontalCenter: parent.horizontalCenter
                    //             font.pixelSize : 25
                    //             color: '#fff'
                    //             // anchors.top: button.bottom
                    //             font.family: Constants.font.family

                    //             Component.onCompleted: {
                    //                 price8.text = '<h5>₹ '+ Math.round(lockprice*100) + '</h5>'
                    //             } 
                    //         }
                    //     }                      
                    // }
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
                                height: 70
                                anchors.verticalCenter: parent.verticalCenter                            
                                text: ''
                                highlighted: true
                                flat: false
                                padding: 25
                                width: parent.width/10*2+10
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
                                height: 70
                                anchors.verticalCenter: parent.verticalCenter                            
                                text: ''
                                highlighted: true
                                flat: false
                                padding: 25
                                width: parent.width/10*2+10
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
                                        stack.pop(StackView.Immediate)
                                    }
                                    // onClicked: {
                                    //         var component = Qt.createComponent("main.qml")
                                    //         win = component.createObject(root)
                                    //         win.show()
                                    //     }
                                }
                            }
                        }
                    }
                }
            }
        }

            

        }
    }

}
    

   

    //     Rectangle {
    //         anchors.fill: parent
    //         color: "transparent"
    //         Text {
    //             anchors {
    //                 bottom: parent.bottom
    //                 bottomMargin: 12
    //                 left: parent.left
    //                 leftMargin: 12
    //             }
    //             text: currTime  // used to be; text: "16:38:33"
    //             font.pixelSize: 48
    //             color: "black"
    //         }
    //          Text {
    //     anchors.centerIn: verticalAlignment
    //     text: "Hello World"
    //     font.pixelSize: 24
    // }
    //     }
    

        
   

    // Connections {
    //     target: backend
    //     function onUpdated(msg) {
    //         currTime = msg;
    //     }
    // }


/*
This is a UI file (.ui.qml) that is intended to be edited in Qt Design Studio only.
It is supposed to be strictly declarative and only uses a subset of QML. If you edit
this file manually, you might introduce QML code that is not supported by Qt Design Studio.
Check out https://doc.qt.io/qtcreator/creator-quick-ui-forms.html for details on .ui.qml files.
*/

// import QtQuick 6.2
// import QtQuick.Controls 6.2
// // import UntitledProject3

// Rectangle {
//     id: rectangle
//     width: Constants.width
//     height: Constants.height

//     color: Constants.backgroundColor
//     border.color: "#047739"

//     Button {
//         id: button
//         width: 604
//         height: 100
//         text: qsTr("Click here to Buy Gold >>")
//         anchors.verticalCenter: parent.verticalCenter
//         highlighted: true
//         flat: false
//         font.weight: Font.Bold
//         icon.source: "c:/Users/start/Downloads/icon.png"
//         font.pointSize: 30
//         icon.height: 24
//         icon.width: 24
//         anchors.verticalCenterOffset: 436
//         anchors.horizontalCenterOffset: 686
//         checkable: true
//         anchors.horizontalCenter: parent.horizontalCenter

//         Connections {
//             target: button
//             onClicked: animation.start()
//         }
//     }

//     Text {
//         id: label
//         text: qsTr("Hello UntitledProject3")
//         anchors.top: button.bottom
//         anchors.horizontalCenterOffset: -106
//         font.family: Constants.font.family
//         anchors.topMargin: -573
//         anchors.horizontalCenter: parent.horizontalCenter

//         SequentialAnimation {
//             id: animation

//             ColorAnimation {
//                 id: colorAnimation1
//                 target: rectangle
//                 property: "color"
//                 to: "#2294c6"
//                 from: Constants.backgroundColor
//             }

//             ColorAnimation {
//                 id: colorAnimation2
//                 target: rectangle
//                 property: "color"
//                 to: Constants.backgroundColor
//                 from: "#2294c6"
//             }
//         }
//     }

//     Image {
//         id: image
//         x: 22
//         y: 30
//         width: 572
//         height: 164
//         source: "../../../../Downloads/icon.png"
//         fillMode: Image.PreserveAspectFit
//     }

//     Image {
//         id: image1
//         x: 1464
//         y: 30
//         width: 572
//         height: 164
//         source: "../../../../Downloads/icon.png"
//         fillMode: Image.PreserveAspectFit
//     }
//     states: [
//         State {
//             name: "clicked"
//             when: button.checked

//             PropertyChanges {
//                 target: label
//                 text: qsTr("Button Checked")
//             }
//         }
//     ]
// }

// /*##^##
// Designer {
//     D{i:0;formeditorZoom:0.5}D{i:8}
// }
// ##^##*/

Component {
//     id: firstscreen

//     Item {
//         width: parent.width
//         height: parent.height

//     // Component.onCompleted: {
//     //     backend.pricespage(currTime)
//     // }

//     Rectangle {
//         id: rec1
//         width: parent.width
//         height: 150
//         anchors.bottomMargin: 30
//         anchors.topMargin: 30
//         anchors.leftMargin: 100 
//         anchors.rightMargin: 100

//         Image{
//             id: image1
//             width: 200
//             height: 100
//             anchors.verticalCenter: parent.verticalCenter
//             anchors.leftMargin: 100
//             source: '../dgbg.png'
//             anchors.left: parent.left
//         }

//         Image{
//             id: image2
//             width: 200
//             height: 100
//             source: '../mkbg.png'
//             anchors.rightMargin: 100
//             anchors.verticalCenter: parent.verticalCenter
//             anchors.right: parent.right
//         }
//         // Image {
//         //     sourceSize.width: parent.width
//         //     sourceSize.height: parent.height
//         //     source: "../bg.jpg"
//         //     fillMode: Image.PreserveAspectCrop
//         // }
//     }

//     Rectangle {
//         id: rec2
//         anchors.fill: parent
//         color: '#1A2e22'
//         anchors.topMargin: 190

//         Text {
//             id: headingText
//             text: '<h1>WELCOME TO GOLDSIKKA ATM</h1>'
//             font.bold : bool
//             font.pixelSize : 25
//             color: '#fff'
//             // anchors.top: button.bottom
//             font.family: Constants.font.family
//             anchors.horizontalCenter: parent.horizontalCenter
//         }

//         Image{
//             anchors.topMargin: 50
//             anchors.top: headingText.bottom
//             id: image3
//             width: 450
//             height: 200                
//             anchors.horizontalCenter: parent.horizontalCenter
//             source: '../assets/gslogo1.png'

//         }
//         Image{
//             anchors.top: image3.bottom
//             id: image4
//             anchors.topMargin: 50
//             width: 300
//             height: 200
//             anchors.horizontalCenter: parent.horizontalCenter
//             source: '../goldicon.png'
//         }

//         Button {
//             id: clickhere
//             width: 500
//             height: 70
//             text: '<font color="#000000"> Click here to Buy Gold >> </font>'
//             highlighted: true
//             flat: false
//             palette.buttonText: "black"
//             font.weight: Font.Bold
//             // icon.source: "../icon.png"
//             font.pointSize: 20
//             icon.height: 14
//             icon.width: 14
//             checkable: true
//             anchors.bottom: parent.bottom
//             anchors.right: parent.right
//             anchors.bottomMargin: 100
//             anchors.rightMargin: -50
//             background: Rectangle {
//                 color: "gold"
//                 border.width: 1
//                 border.color: "blue"
//                 radius: 10
//             }

//             Connections {
//                 onClicked: {
//                     lockprice = currTime
//                     stack.push(languagescreen)
//                 }
//                 // onClicked: backend.testfun()
//                 // onClicked: {
//                 //         var component = Qt.createComponent("secondscreen.qml")
//                 //         win = component.createObject(root)
//                 //         win.show()
//                 //         // setupfile.openfun()

//                 //     }
//             }


//         }
//     }

//     Rectangle {
//         id: rec3
//         anchors.verticalCenter: parent.verticalCenter
//         color: '#1A2e22'
//         anchors.topMargin: 150
//         // function startupFunction() {
//         //     console.log("HI")
//         //     function loadJS(FILE_URL, async = true) {
//         //         let scriptEle = document.createElement("script");

//         //         scriptEle.setAttribute("src", FILE_URL);
//         //         scriptEle.setAttribute("type", "text/javascript");
//         //         scriptEle.setAttribute("async", async);

//         //         document.body.appendChild(scriptEle);

//         //         // success event 
//         //         scriptEle.addEventListener("load", () => {
//         //             console.log("File loaded")
//         //         });
//         //         // error event
//         //         scriptEle.addEventListener("error", (ev) => {
//         //             console.log("Error on loading file", ev);
//         //         });
//         //         }
//         //     // loadJS("./jquery.min.js", true);

//         //     jQuery(function($){
//         //         //var socket = io('http://209.59.158.15:3002/');
//         //         var socket = io.connect('https://winbull.in:3002/', { secure: true, transports: ['websocket'], rejectUnauthorized: false, reconnect: true });
//         //         socket.on("mcxratesupdate:App\\Events\\MCXRateUpdates", function(data){
//         //             if(data.updatedata){console.log(data.updatedata);
//         //                 $.each(JSON.parse(data.updatedata), function(key, val){
//         //                     if(val.gold1_symbol == "SPOT-GOLD"){
//         //                         console.log(val.gold1_ask)
//         //                         price.text = val.gold_usd_ask
//         //                         // $('#gold_usd_ask').html(val.gold1_ask);
//         //                     }else if(val.gold1_symbol == "SPOT-SILVER"){
//         //                         // $('#silver_usd_ask').html(val.gold1_ask);
//         //                     }else if(val.gold1_symbol == "SPOT-INR"){
//         //                         // $('#inr_ask').html(val.gold1_ask);
//         //                     }
//         //                 });
//         //             }
//         //         });
//         //         });
//         // }
//         // Component.onCompleted: startupFunction();
//         Text {
//             id: priceHead
//             text: '<h5>Live Price / Gram</h1>'
//             font.bold : bool
//             font.pixelSize : 25
//             color: '#fff'
//             // anchors.top: button.bottom
//             font.family: Constants.font.family
//             leftPadding: 100
//             topPadding: -8
//         }
//         // Image { 
//         //     id: animation
//         //     width: 30
//         //     height: 30
//         //     source: "../reddot.png" 
//         //     anchors.left: priceHead.right

//         // }
//         AnimatedImage { 
//             id: animation
//             width: 30
//             height: 30
//             source: "../live-price.gif" 
//             anchors.left: priceHead.right 
//             anchors.leftMargin: 10
//         }

//         Text {
//             id: price
//             text: "₹"+currTime
//             font.bold : bool
//             font.pixelSize : 25
//             color: unitcolor
//             anchors.top: priceHead.bottom
//             font.family: Constants.font.family
//             leftPadding: 100
//         }

//         Timer{
//             id: timer
//             interval: 500
//             running: true
//             repeat: true
//             onTriggered: price.opacity = price.opacity === 0 ? 1 : 0
//         }
//     }





//     Connections {
//         target: backend
//         function onUpdated(msg, msg1) {
//             currTime = msg;
//             unitcolor = msg1;
//             language = ""
//             // console.log(backend.pricespage(currTime))
//             if(!lockstatus){
//                 lockprice = currTime
//                 selectedprice = '0'
//                 lockstatus = true
//                 language = "hindi"
//             }
//         }
//     }

//     }
}
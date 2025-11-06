import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

ApplicationWindow {
    visible: true
    width: 500
    height: 600
    title: "数字选择器和下拉框"
    
    ScrollView {
        anchors.fill: parent
        contentWidth: availableWidth
        
        ColumnLayout {
            width: parent.width
            spacing: 30
            anchors.margins: 30
            
            // SpinBox 示例
            GroupBox {
                title: "SpinBox 数字选择器"
                Layout.fillWidth: true
                
                ColumnLayout {
                    anchors.fill: parent
                    spacing: 20
                    
                    // 基本数字选择器
                    RowLayout {
                        Layout.fillWidth: true
                        
                        Text {
                            text: "数量:"
                            Layout.preferredWidth: 80
                        }
                        
                        SpinBox {
                            id: quantitySpinBox
                            from: 0
                            to: 100
                            value: 1
                            Layout.preferredWidth: 150
                            
                            onValueChanged: {
                                console.log("数量:", value)
                            }
                        }
                        
                        Item { Layout.fillWidth: true }
                    }
                    
                    // 带小数的选择器
                    RowLayout {
                        Layout.fillWidth: true
                        
                        Text {
                            text: "价格:"
                            Layout.preferredWidth: 80
                        }
                        
                        SpinBox {
                            id: priceSpinBox
                            from: 0
                            to: 10000
                            value: 999
                            stepSize: 1
                            Layout.preferredWidth: 150
                            
                            property int decimals: 2
                            property real realValue: value / 100
                            
                            validator: DoubleValidator {
                                bottom: Math.min(priceSpinBox.from, priceSpinBox.to)
                                top: Math.max(priceSpinBox.from, priceSpinBox.to)
                            }
                            
                            textFromValue: function(value, locale) {
                                return Number(value / 100).toLocaleString(locale, 'f', decimals)
                            }
                            
                            valueFromText: function(text, locale) {
                                return Number.fromLocaleString(locale, text) * 100
                            }
                        }
                        
                        Text {
                            text: "元"
                            Layout.preferredWidth: 30
                        }
                        
                        Item { Layout.fillWidth: true }
                    }
                    
                    // 步长选择器
                    RowLayout {
                        Layout.fillWidth: true
                        
                        Text {
                            text: "步长:"
                            Layout.preferredWidth: 80
                        }
                        
                        SpinBox {
                            from: 0
                            to: 1000
                            value: 100
                            stepSize: 50
                            Layout.preferredWidth: 150
                        }
                        
                        Item { Layout.fillWidth: true }
                    }
                    
                    // 自定义样式选择器
                    RowLayout {
                        Layout.fillWidth: true
                        
                        Text {
                            text: "自定义:"
                            Layout.preferredWidth: 80
                        }
                        
                        SpinBox {
                            from: 0
                            to: 100
                            value: 50
                            Layout.preferredWidth: 150
                            
                            background: Rectangle {
                                implicitWidth: 140
                                implicitHeight: 40
                                border.color: parent.activeFocus ? "#2196F3" : "#CCCCCC"
                                border.width: 2
                                radius: 4
                                color: "#FFFFFF"
                            }
                            
                            contentItem: TextInput {
                                z: 2
                                text: parent.textFromValue(parent.value, parent.locale)
                                
                                font: parent.font
                                color: "#000000"
                                selectionColor: "#2196F3"
                                selectedTextColor: "#FFFFFF"
                                horizontalAlignment: Qt.AlignHCenter
                                verticalAlignment: Qt.AlignVCenter
                                
                                readOnly: !parent.editable
                                validator: parent.validator
                                inputMethodHints: Qt.ImhFormattedNumbersOnly
                            }
                            
                            up.indicator: Rectangle {
                                x: parent.mirrored ? 0 : parent.width - width
                                height: parent.height / 2
                                implicitWidth: 40
                                implicitHeight: 20
                                color: parent.up.pressed ? "#E0E0E0" : "#F5F5F5"
                                border.color: "#CCCCCC"
                                
                                Text {
                                    text: "+"
                                    font.pixelSize: parent.height * 0.6
                                    color: "#555555"
                                    anchors.centerIn: parent
                                }
                            }
                            
                            down.indicator: Rectangle {
                                x: parent.mirrored ? 0 : parent.width - width
                                y: parent.height / 2
                                height: parent.height / 2
                                implicitWidth: 40
                                implicitHeight: 20
                                color: parent.down.pressed ? "#E0E0E0" : "#F5F5F5"
                                border.color: "#CCCCCC"
                                
                                Text {
                                    text: "-"
                                    font.pixelSize: parent.height * 0.6
                                    color: "#555555"
                                    anchors.centerIn: parent
                                }
                            }
                        }
                        
                        Item { Layout.fillWidth: true }
                    }
                }
            }
            
            // ComboBox 示例
            GroupBox {
                title: "ComboBox 下拉框"
                Layout.fillWidth: true
                
                ColumnLayout {
                    anchors.fill: parent
                    spacing: 20
                    
                    // 基本下拉框
                    RowLayout {
                        Layout.fillWidth: true
                        
                        Text {
                            text: "城市:"
                            Layout.preferredWidth: 80
                        }
                        
                        ComboBox {
                            id: cityComboBox
                            model: ["北京", "上海", "广州", "深圳", "杭州", "南京"]
                            currentIndex: 0
                            Layout.preferredWidth: 200
                            
                            onCurrentTextChanged: {
                                console.log("选择城市:", currentText)
                            }
                        }
                        
                        Item { Layout.fillWidth: true }
                    }
                    
                    // 可编辑下拉框
                    RowLayout {
                        Layout.fillWidth: true
                        
                        Text {
                            text: "语言:"
                            Layout.preferredWidth: 80
                        }
                        
                        ComboBox {
                            id: languageComboBox
                            model: ["中文", "English", "日本語", "Français", "Deutsch"]
                            editable: true
                            Layout.preferredWidth: 200
                            
                            onAccepted: {
                                if (find(editText) === -1) {
                                    model.push(editText)
                                    currentIndex = find(editText)
                                }
                            }
                        }
                        
                        Item { Layout.fillWidth: true }
                    }
                    
                    // 带图标的下拉框
                    RowLayout {
                        Layout.fillWidth: true
                        
                        Text {
                            text: "主题:"
                            Layout.preferredWidth: 80
                        }
                        
                        ComboBox {
                            id: themeComboBox
                            model: ListModel {
                                ListElement { text: "浅色主题"; icon: "🌞" }
                                ListElement { text: "深色主题"; icon: "🌙" }
                                ListElement { text: "自动切换"; icon: "🔄" }
                            }
                            
                            textRole: "text"
                            Layout.preferredWidth: 200
                            
                            delegate: ItemDelegate {
                                width: themeComboBox.width
                                contentItem: RowLayout {
                                    Text {
                                        text: model.icon
                                        font.pixelSize: 16
                                    }
                                    Text {
                                        text: model.text
                                        color: themeComboBox.highlightedIndex === index ? "#FFFFFF" : "#000000"
                                        Layout.fillWidth: true
                                    }
                                }
                                highlighted: themeComboBox.highlightedIndex === index
                            }
                            
                            contentItem: RowLayout {
                                Text {
                                    text: themeComboBox.model.get(themeComboBox.currentIndex).icon
                                    font.pixelSize: 16
                                }
                                Text {
                                    text: themeComboBox.displayText
                                    font: themeComboBox.font
                                    color: "#000000"
                                    verticalAlignment: Text.AlignVCenter
                                    Layout.fillWidth: true
                                }
                            }
                        }
                        
                        Item { Layout.fillWidth: true }
                    }
                    
                    // 自定义样式下拉框
                    RowLayout {
                        Layout.fillWidth: true
                        
                        Text {
                            text: "状态:"
                            Layout.preferredWidth: 80
                        }
                        
                        ComboBox {
                            model: ["在线", "忙碌", "离开", "隐身"]
                            currentIndex: 0
                            Layout.preferredWidth: 200
                            
                            background: Rectangle {
                                implicitWidth: 120
                                implicitHeight: 40
                                border.color: parent.pressed ? "#2196F3" : "#CCCCCC"
                                border.width: parent.visualFocus ? 2 : 1
                                radius: 6
                                color: "#FFFFFF"
                            }
                            
                            contentItem: Text {
                                leftPadding: 10
                                rightPadding: parent.indicator.width + 10
                                
                                text: parent.displayText
                                font: parent.font
                                color: "#000000"
                                verticalAlignment: Text.AlignVCenter
                                elide: Text.ElideRight
                            }
                            
                            indicator: Canvas {
                                id: canvas
                                x: parent.width - width - 10
                                y: parent.topPadding + (parent.availableHeight - height) / 2
                                width: 12
                                height: 8
                                contextType: "2d"
                                
                                Connections {
                                    target: parent
                                    function onPressedChanged() { canvas.requestPaint(); }
                                }
                                
                                onPaint: {
                                    context.reset();
                                    context.moveTo(0, 0);
                                    context.lineTo(width, 0);
                                    context.lineTo(width / 2, height);
                                    context.closePath();
                                    context.fillStyle = parent.pressed ? "#2196F3" : "#666666";
                                    context.fill();
                                }
                            }
                            
                            popup: Popup {
                                y: parent.height - 1
                                width: parent.width
                                implicitHeight: contentItem.implicitHeight
                                padding: 1
                                
                                contentItem: ListView {
                                    clip: true
                                    implicitHeight: contentHeight
                                    model: parent.popup.visible ? parent.delegateModel : null
                                    currentIndex: parent.highlightedIndex
                                    
                                    ScrollIndicator.vertical: ScrollIndicator { }
                                }
                                
                                background: Rectangle {
                                    border.color: "#CCCCCC"
                                    radius: 6
                                    color: "#FFFFFF"
                                }
                            }
                        }
                        
                        Item { Layout.fillWidth: true }
                    }
                }
            }
            
            Item {
                Layout.fillHeight: true
            }
        }
    }
}
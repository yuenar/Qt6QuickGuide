

/**************************************************************************
 * Copyright(C),2025, OwenZhang
 * 模块名称:   TableView表格视图示例界面
 * 文件名:     TableViewExample.qml
 * 模块功能:
 *           - 展示带翻页功能的表格视图
 *           - 支持数据的增删改查操作
 *           - 实现分页显示大量数据
 *           - 提供用户友好的操作界面
 * 创建者:     OwenZhang
 * 创建日期:   2025-11-10
 * 版本号:     V1.0.0
 * 说明:      保持代码简洁易懂
 * 历史记录:
 * 1、修改者:   OwenZhang
 *    修改日期: 2025-11-10
 *    修改内容: 初版，创建文件
 ***************************************************************************/
import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import ProjectModel 1.0

ApplicationWindow {
    id: rootWindow

    // 窗口基本属性
    width: 900
    height: 700
    visible: true
    title: "TableView 表格视图示例 - 带翻页功能"

    // 窗口背景色
    color: "#f5f5f5"

    // 项目表格模型
    ProjectTableModel {
        id: projectModel

        Component.onCompleted: {
            console.log("开始初始化数据...")
            initializeData()
            paginationLogic.totalItems = totalCount()
            paginationLogic.totalPages = Math.ceil(
                        paginationLogic.totalItems / paginationLogic.itemsPerPage)
            console.log("数据初始化完成，共", totalCount(), "条记录")

            // 初始加载第一页数据
            paginationLogic.updatePagedView()
        }
    }

    // 翻页逻辑管理对象
    QtObject {
        id: paginationLogic

        // 分页相关属性
        property int itemsPerPage: 10 // 每页显示条数
        property int currentPage: 1 // 当前页码
        property int totalItems: 0 // 总数据条数
        property int totalPages: Math.ceil(totalItems / itemsPerPage) // 总页数


        /**
         * @brief 更新分页视图数据
         * 根据当前页码从完整数据模型中提取对应页面的数据
         */
        function updatePagedView() {
            console.log("更新分页视图，当前页:", currentPage)

            // 计算数据索引范围
            var startIndex = (currentPage - 1) * itemsPerPage
            var endIndex = Math.min(startIndex + itemsPerPage, totalItems)

            console.log("数据范围:", startIndex, "到", endIndex - 1)

            // 更新模型的分页数据
            projectModel.setPageData(currentPage, itemsPerPage)

            console.log("分页数据更新完成，当前页显示", projectModel.rowCount(), "条记录")
        }


        /**
         * @brief 跳转到上一页
         */
        function prevPage() {
            if (currentPage > 1) {
                currentPage--
                updatePagedView()
                console.log("跳转到上一页:", currentPage)
            }
        }


        /**
         * @brief 跳转到下一页
         */
        function nextPage() {
            if (currentPage < totalPages) {
                currentPage++
                updatePagedView()
                console.log("跳转到下一页:", currentPage)
            }
        }


        /**
         * @brief 跳转到指定页码
         * @param pageNum 目标页码
         */
        function goToPage(pageNum) {
            if (pageNum >= 1 && pageNum <= totalPages
                    && pageNum !== currentPage) {
                currentPage = pageNum
                updatePagedView()
                console.log("跳转到第", pageNum, "页")
            }
        }
    }

    // 主界面布局
    ColumnLayout {
        anchors {
            fill: parent
            margins: 20
        }
        spacing: 15

        // 标题栏
        RowLayout {
            Layout.fillWidth: true

            Text {
                text: "项目管理表格视图"
                font {
                    pixelSize: 24
                    bold: true
                }
                color: "#333333"
            }

            Item {
                Layout.fillWidth: true
            } // 弹性空间

            // 数据统计信息
            Text {
                text: "共 " + paginationLogic.totalItems + " 条记录"
                font.pixelSize: 14
                color: "#666666"
            }
        }

        // 操作按钮栏
        RowLayout {
            Layout.fillWidth: true
            spacing: 10

            Button {
                text: "添加项目"
                icon.name: "list-add"

                onClicked: {
                    console.log("添加新项目")
                    projectModel.addProject("新项目")
                    paginationLogic.totalItems = projectModel.totalCount()
                    paginationLogic.totalPages = Math.ceil(
                                paginationLogic.totalItems / paginationLogic.itemsPerPage)

                    // 跳转到最后一页显示新添加的项目
                    var lastPage = paginationLogic.totalPages
                    paginationLogic.goToPage(lastPage)
                }
            }

            Button {
                text: "刷新数据"
                icon.name: "view-refresh"

                onClicked: {
                    console.log("刷新数据")
                    paginationLogic.updatePagedView()
                }
            }

            Item {
                Layout.fillWidth: true
            } // 弹性空间

            // 每页显示条数选择
            Text {
                text: "每页显示:"
                font.pixelSize: 12
                color: "#666666"
            }

            ComboBox {
                id: pageSizeCombo
                model: [5, 10, 20, 50]
                currentIndex: 1 // 默认选择10

                onCurrentValueChanged: {
                    if (currentValue !== paginationLogic.itemsPerPage) {
                        paginationLogic.itemsPerPage = currentValue
                        paginationLogic.totalPages = Math.ceil(
                                    paginationLogic.totalItems / paginationLogic.itemsPerPage)
                        paginationLogic.currentPage = 1 // 重置到第一页
                        paginationLogic.updatePagedView()
                        console.log("每页显示条数改为:", currentValue)
                    }
                }
            }
        }

        // 表格头部
        Rectangle {
            Layout.fillWidth: true
            height: 35
            color: "#f0f0f0"
            radius: 8
            border {
                color: "#d0d0d0"
                width: 1
            }

            Row {
                anchors.fill: parent

                // 表头列定义
                Repeater {
                    model: ["项目ID", "项目名称", "状态", "进度", "负责人", "截止日期", "操作"]

                    Rectangle {
                        width: {
                            switch (index) {
                            case 0:
                                return 100 // ID列
                            case 1:
                                return 150 // 项目名称列
                            case 2:
                                return 100 // 状态列
                            case 3:
                                return 120 // 进度列
                            case 4:
                                return 100 // 负责人列
                            case 5:
                                return 120 // 截止日期列
                            case 6:
                                return 100 // 操作列
                            default:
                                return 100
                            }
                        }
                        height: parent.height
                        color: "transparent"
                        border {
                            color: "#d0d0d0"
                            width: 0.5
                        }

                        Text {
                            anchors.centerIn: parent
                            text: modelData
                            font {
                                pixelSize: 12
                                bold: true
                            }
                            color: "#333333"
                        }
                    }
                }
            }
        }

        // 表格视图容器
        Rectangle {
            Layout.fillWidth: true
            Layout.fillHeight: true
            color: "white"
            radius: 8
            border {
                color: "#e0e0e0"
                width: 1
            }

            // 表格视图
            TableView {
                id: tableView
                anchors {
                    fill: parent
                    margins: 1
                }
                clip: true

                // 绑定分页数据模型
                model: projectModel

                // 列宽度设置
                columnWidthProvider: function (column) {
                    switch (column) {
                    case 0:
                        return 100 // ID列
                    case 1:
                        return 150 // 项目名称列
                    case 2:
                        return 100 // 状态列
                    case 3:
                        return 120 // 进度列
                    case 4:
                        return 100 // 负责人列
                    case 5:
                        return 120 // 截止日期列
                    case 6:
                        return 100 // 操作列
                    default:
                        return 100
                    }
                }

                // 行高度设置
                rowHeightProvider: function (row) {
                    return 40
                }

                // 表格单元格委托
                delegate: Rectangle {
                    implicitWidth: tableView.columnWidthProvider(column)
                    implicitHeight: 40
                    color: row % 2 === 0 ? "#fafafa" : "white"
                    border {
                        color: "#e8e8e8"
                        width: 0.5
                    }

                    // 单元格内容
                    Text {
                        anchors {
                            fill: parent
                            margins: 8
                        }
                        text: {
                            // 使用自定义角色名称访问模型数据
                            switch (column) {
                            case 0:
                                return model.projectId // 对应 IdRole
                            case 1:
                                return model.projectName // 对应 NameRole
                            case 2:
                                return model.projectStatus // 对应 StatusRole
                            case 3:
                                return model.projectProgress + "%" // 对应 ProgressRole
                            case 4:
                                return model.projectManager // 对应 ManagerRole
                            case 5:
                                return model.projectDeadline // 对应 DeadlineRole
                            case 6:
                                return "编辑/删除" // 操作列
                            default:
                                return model.display || ""
                            }
                        }
                        font.pixelSize: 12
                        color: column === 1 ? "#2196F3" : "#333333"
                        verticalAlignment: Text.AlignVCenter
                        elide: Text.ElideRight
                    }

                    // 鼠标悬停效果
                    MouseArea {
                        anchors.fill: parent
                        hoverEnabled: true

                        onEntered: parent.color = "#e3f2fd"
                        onExited: parent.color = row % 2 === 0 ? "#fafafa" : "white"

                        onClicked: {
                            console.log("点击行:", row, "列:", column)
                            if (column === 6) {
                                // 操作列
                                rootWindow.showRowActions(row)
                            }
                        }
                    }
                }
            }
        }

        // 分页控制栏
        RowLayout {
            Layout.fillWidth: true
            Layout.preferredHeight: 40

            Text {
                text: "第 " + paginationLogic.currentPage + " / " + paginationLogic.totalPages + " 页"
                font.pixelSize: 14
                color: "#666666"
            }

            Item {
                Layout.fillWidth: true
            } // 弹性空间

            // 分页按钮组
            RowLayout {
                spacing: 5

                Button {
                    text: "首页"
                    enabled: paginationLogic.currentPage > 1
                    onClicked: paginationLogic.goToPage(1)
                }

                Button {
                    text: "上一页"
                    enabled: paginationLogic.currentPage > 1
                    onClicked: paginationLogic.prevPage()
                }

                // 页码输入框
                SpinBox {
                    id: pageSpinBox
                    from: 1
                    to: paginationLogic.totalPages
                    value: paginationLogic.currentPage

                    onValueModified: {
                        if (value !== paginationLogic.currentPage) {
                            paginationLogic.goToPage(value)
                        }
                    }
                }

                Button {
                    text: "下一页"
                    enabled: paginationLogic.currentPage < paginationLogic.totalPages
                    onClicked: paginationLogic.nextPage()
                }

                Button {
                    text: "末页"
                    enabled: paginationLogic.currentPage < paginationLogic.totalPages
                    onClicked: paginationLogic.goToPage(
                                   paginationLogic.totalPages)
                }
            }
        }
    }

    // 单元格组件定义

    // ID列组件
    Component {
        id: idCellComponent
        Text {
            property var rowData
            property int row
            text: rowData ? rowData.col_id || "" : ""
            font.pixelSize: 12
            color: "#333333"
            verticalAlignment: Text.AlignVCenter
        }
    }

    // 项目名称列组件
    Component {
        id: nameCellComponent
        Text {
            property var rowData
            property int row
            text: rowData ? rowData.col_name || "" : ""
            font {
                pixelSize: 12
                bold: true
            }
            color: "#2196F3"
            verticalAlignment: Text.AlignVCenter
            elide: Text.ElideRight
        }
    }

    // 状态列组件
    Component {
        id: statusCellComponent
        Rectangle {
            property var rowData
            property int row
            width: parent.width
            height: 20
            radius: 10
            color: {
                if (!rowData)
                    return "#f0f0f0"
                switch (rowData.col_status) {
                case "已完成":
                    return "#4CAF50"
                case "进行中":
                    return "#FF9800"
                case "待开始":
                    return "#9E9E9E"
                default:
                    return "#f0f0f0"
                }
            }

            Text {
                anchors.centerIn: parent
                text: rowData ? rowData.col_status || "" : ""
                font.pixelSize: 10
                color: "white"
            }
        }
    }

    // 进度列组件
    Component {
        id: progressCellComponent
        Item {
            property var rowData
            property int row
            width: parent.width
            height: parent.height

            // 进度条背景
            Rectangle {
                width: parent.width - 20
                height: 8
                anchors.centerIn: parent
                color: "#e0e0e0"
                radius: 4

                // 进度条填充
                Rectangle {
                    width: parent.width * ((rowData ? rowData.col_progress
                                                      || 0 : 0) / 100)
                    height: parent.height
                    color: "#2196F3"
                    radius: 4
                }
            }

            // 进度文本
            Text {
                anchors.centerIn: parent
                text: (rowData ? rowData.col_progress || 0 : 0) + "%"
                font.pixelSize: 10
                color: "#333333"
            }
        }
    }

    // 负责人列组件
    Component {
        id: managerCellComponent
        Text {
            property var rowData
            property int row
            text: rowData ? rowData.col_manager || "" : ""
            font.pixelSize: 12
            color: "#666666"
            verticalAlignment: Text.AlignVCenter
        }
    }

    // 截止日期列组件
    Component {
        id: deadlineCellComponent
        Text {
            property var rowData
            property int row
            text: rowData ? rowData.col_deadline || "" : ""
            font.pixelSize: 12
            color: "#666666"
            verticalAlignment: Text.AlignVCenter
        }
    }

    // 操作列组件
    Component {
        id: actionCellComponent
        RowLayout {
            property var rowData
            property int row
            anchors.centerIn: parent
            spacing: 2

            Button {
                text: "编辑"
                font.pixelSize: 10
                Layout.preferredWidth: 35
                Layout.preferredHeight: 20

                onClicked: {
                    console.log("编辑项目:", rowData ? rowData.col_name || "" : "")
                    if (row >= 0) {
                        rootWindow.editProject(row)
                    }
                }
            }

            Button {
                text: "删除"
                font.pixelSize: 10
                Layout.preferredWidth: 35
                Layout.preferredHeight: 20

                onClicked: {
                    console.log("删除项目:", rowData ? rowData.col_name || "" : "")
                    if (row >= 0) {
                        rootWindow.deleteProject(row)
                    }
                }
            }
        }
    }

    // 默认文本组件
    Component {
        id: textCellComponent
        Text {
            property var rowData
            property int row
            text: rowData ? rowData.display || "" : ""
            font.pixelSize: 12
            color: "#333333"
            verticalAlignment: Text.AlignVCenter
        }
    }

    // 业务逻辑函数


    /**
     * @brief 编辑项目
     * @param rowIndex 行索引
     */
    function editProject(rowIndex) {
        console.log("编辑项目功能待实现，行索引:", rowIndex)
        // TODO: 实现编辑对话框
    }


    /**
     * @brief 删除项目
     * @param rowIndex 行索引
     */
    function deleteProject(rowIndex) {
        if (rowIndex >= 0 && rowIndex < projectModel.rowCount()) {
            // 从模型中删除
            projectModel.removeProject(rowIndex)

            // 更新统计信息
            paginationLogic.totalItems = projectModel.totalCount()
            paginationLogic.totalPages = Math.ceil(
                        paginationLogic.totalItems / paginationLogic.itemsPerPage)

            // 如果当前页没有数据了，跳转到上一页
            if (paginationLogic.currentPage > paginationLogic.totalPages
                    && paginationLogic.totalPages > 0) {
                paginationLogic.currentPage = paginationLogic.totalPages
            }

            // 刷新当前页
            paginationLogic.updatePagedView()

            console.log("删除项目成功，行索引:", rowIndex)
        }
    }


    /**
     * @brief 显示行操作菜单
     * @param rowIndex 行索引
     */
    function showRowActions(rowIndex) {
        console.log("显示第", rowIndex, "行的操作菜单")
        // TODO: 实现右键菜单或操作面板
    }
}

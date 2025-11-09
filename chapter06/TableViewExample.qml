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
 * 创建日期:   2025-01-20
 * 版本号:     V1.0.0
 * 说明:      遵循KISS原则，保持代码简洁易懂
 * 历史记录:
 * 1、修改者:   OwenZhang
 *    修改日期: 2025-01-20
 *    修改内容: 初版，创建文件
 ***************************************************************************/

import QtQuick
import QtQuick.Controls
import QtQuick.Layouts

ApplicationWindow {
    id: rootWindow

    // 窗口基本属性
    width: 900
    height: 700
    visible: true
    title: "TableView 表格视图示例 - 带翻页功能"

    // 窗口背景色
    color: "#f5f5f5"

    // 完整数据模型 - 存储所有数据
    ListModel {
        id: fullDataModel

        /**
         * @brief 组件完成加载后初始化数据
         * 动态生成100条模拟项目数据用于演示
         */
        Component.onCompleted: {
            console.log("开始初始化数据...")

            // 生成100条模拟数据
            for (var i = 1; i <= 100; i++) {
                append({
                    col_id: "PRJ-" + String(i).padStart(3, '0'),           // 项目ID，格式化为PRJ-001
                    col_name: "项目 " + i,                                  // 项目名称
                    col_status: (i % 3 === 0) ? "已完成" :
                               (i % 3 === 1) ? "进行中" : "待开始",          // 状态轮换
                    col_progress: Math.floor(Math.random() * 100),         // 随机进度0-99
                    col_manager: "负责人" + (i % 10 + 1),                   // 项目负责人
                    col_deadline: getRandomDate()                          // 随机截止日期
                });
            }

            console.log("数据初始化完成，共", fullDataModel.count, "条记录")

            // 初始加载第一页数据
            paginationLogic.updatePagedView();
        }

        /**
         * @brief 生成随机日期字符串
         * @return 格式化的日期字符串 YYYY-MM-DD
         */
        function getRandomDate() {
            var start = new Date(2024, 0, 1);  // 2024年1月1日
            var end = new Date(2024, 11, 31);  // 2024年12月31日
            var randomTime = start.getTime() + Math.random() * (end.getTime() - start.getTime());
            var randomDate = new Date(randomTime);

            return randomDate.getFullYear() + "-" +
                   String(randomDate.getMonth() + 1).padStart(2, '0') + "-" +
                   String(randomDate.getDate()).padStart(2, '0');
        }
    }

    // 分页显示模型 - 仅包含当前页数据
    ListModel {
        id: pagedDataModel
    }

    // 翻页逻辑管理对象
    QtObject {
        id: paginationLogic

        // 分页相关属性
        property int itemsPerPage: 10                                    // 每页显示条数
        property int currentPage: 1                                      // 当前页码
        property int totalItems: fullDataModel.count                     // 总数据条数
        property int totalPages: Math.ceil(totalItems / itemsPerPage)    // 总页数

        /**
         * @brief 更新分页视图数据
         * 根据当前页码从完整数据模型中提取对应页面的数据
         */
        function updatePagedView() {
            console.log("更新分页视图，当前页:", currentPage)

            // 清空当前页数据
            pagedDataModel.clear();

            // 计算数据索引范围
            var startIndex = (currentPage - 1) * itemsPerPage;
            var endIndex = Math.min(startIndex + itemsPerPage, totalItems);

            console.log("数据范围:", startIndex, "到", endIndex - 1)

            // 从完整模型复制数据到分页模型
            for (var i = startIndex; i < endIndex; i++) {
                pagedDataModel.append(fullDataModel.get(i));
            }

            console.log("分页数据更新完成，当前页显示", pagedDataModel.count, "条记录")
        }

        /**
         * @brief 跳转到上一页
         */
        function prevPage() {
            if (currentPage > 1) {
                currentPage--;
                updatePagedView();
                console.log("跳转到上一页:", currentPage)
            }
        }

        /**
         * @brief 跳转到下一页
         */
        function nextPage() {
            if (currentPage < totalPages) {
                currentPage++;
                updatePagedView();
                console.log("跳转到下一页:", currentPage)
            }
        }

        /**
         * @brief 跳转到指定页码
         * @param pageNum 目标页码
         */
        function goToPage(pageNum) {
            if (pageNum >= 1 && pageNum <= totalPages && pageNum !== currentPage) {
                currentPage = pageNum;
                updatePagedView();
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

            Item { Layout.fillWidth: true } // 弹性空间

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
                    addNewProject()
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

            Item { Layout.fillWidth: true } // 弹性空间

            // 每页显示条数选择
            Text {
                text: "每页显示:"
                font.pixelSize: 12
                color: "#666666"
            }

            ComboBox {
                id: pageSizeCombo
                model: [5, 10, 20, 50]
                currentIndex: 1  // 默认选择10

                onCurrentValueChanged: {
                    if (currentValue !== paginationLogic.itemsPerPage) {
                        paginationLogic.itemsPerPage = currentValue;
                        paginationLogic.totalPages = Math.ceil(paginationLogic.totalItems / paginationLogic.itemsPerPage);
                        paginationLogic.currentPage = 1;  // 重置到第一页
                        paginationLogic.updatePagedView();
                        console.log("每页显示条数改为:", currentValue)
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
                model: pagedDataModel

                // 列宽度设置
                columnWidthProvider: function(column) {
                    switch (column) {
                        case 0: return 100;  // ID列
                        case 1: return 150;  // 项目名称列
                        case 2: return 100;  // 状态列
                        case 3: return 120;  // 进度列
                        case 4: return 100;  // 负责人列
                        case 5: return 120;  // 截止日期列
                        case 6: return 100;  // 操作列
                        default: return 100;
                    }
                }

                // 行高度设置
                rowHeightProvider: function(row) {
                    return 40;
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

                    // 获取当前行数据
                    property var rowData: model

                    // 单元格内容
                    Item {
                        anchors {
                            fill: parent
                            margins: 8
                        }

                        // 根据列索引显示不同内容
                        Loader {
                            id: loader
                            anchors.fill: parent
                            sourceComponent: tableView.getCellComponent(column, rowData)

                            // 传递数据给组件
                            onLoaded: {
                                if (item) {
                                    item.rowData = rowData
                                    item.row = row
                                }
                            }
                        }
                    }

                    // 鼠标悬停效果
                    MouseArea {
                        anchors.fill: parent
                        hoverEnabled: true

                        onEntered: parent.color = "#e3f2fd"
                        onExited: parent.color = row % 2 === 0 ? "#fafafa" : "white"

                        onClicked: {
                            console.log("点击行:", row, "列:", column)
                            if (column === 6) { // 操作列
                                rootWindow.showRowActions(row)
                            }
                        }
                    }
                }

                /**
                 * @brief 获取单元格组件
                 * @param columnIndex 列索引
                 * @param data 行数据
                 * @return 对应的组件
                 */
                function getCellComponent(columnIndex, data) {
                    switch (columnIndex) {
                        case 0: return idCellComponent;
                        case 1: return nameCellComponent;
                        case 2: return statusCellComponent;
                        case 3: return progressCellComponent;
                        case 4: return managerCellComponent;
                        case 5: return deadlineCellComponent;
                        case 6: return actionCellComponent;
                        default: return textCellComponent;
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
                                case 0: return 100;  // ID列
                                case 1: return 150;  // 项目名称列
                                case 2: return 100;  // 状态列
                                case 3: return 120;  // 进度列
                                case 4: return 100;  // 负责人列
                                case 5: return 120;  // 截止日期列
                                case 6: return 100;  // 操作列
                                default: return 100;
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

        // 分页控制栏
        RowLayout {
            Layout.fillWidth: true
            Layout.preferredHeight: 40

            Text {
                text: "第 " + paginationLogic.currentPage + " / " + paginationLogic.totalPages + " 页"
                font.pixelSize: 14
                color: "#666666"
            }

            Item { Layout.fillWidth: true } // 弹性空间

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
                    onClicked: paginationLogic.goToPage(paginationLogic.totalPages)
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
                if (!rowData) return "#f0f0f0"
                switch (rowData.col_status) {
                    case "已完成": return "#4CAF50"
                    case "进行中": return "#FF9800"
                    case "待开始": return "#9E9E9E"
                    default: return "#f0f0f0"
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
                    width: parent.width * ((rowData ? rowData.col_progress || 0 : 0) / 100)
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
     * @brief 添加新项目
     */
    function addNewProject() {
        var newId = fullDataModel.count + 1
        var newProject = {
            col_id: "PRJ-" + String(newId).padStart(3, '0'),
            col_name: "新项目 " + newId,
            col_status: "待开始",
            col_progress: 0,
            col_manager: "负责人" + (newId % 10 + 1),
            col_deadline: "2024-12-31"
        }

        fullDataModel.append(newProject)
        paginationLogic.totalItems = fullDataModel.count
        paginationLogic.totalPages = Math.ceil(paginationLogic.totalItems / paginationLogic.itemsPerPage)

        // 跳转到最后一页显示新添加的项目
        var lastPage = paginationLogic.totalPages
        paginationLogic.goToPage(lastPage)

        console.log("添加新项目成功:", newProject.col_name)
    }

    /**
     * @brief 编辑项目
     * @param rowIndex 行索引
     */
    function editProject(rowIndex) {
        if (rowIndex >= 0 && rowIndex < pagedDataModel.count) {
            var project = pagedDataModel.get(rowIndex)
            console.log("编辑项目功能待实现:", project.col_name)
            // TODO: 实现编辑对话框
        }
    }

    /**
     * @brief 删除项目
     * @param rowIndex 行索引
     */
    function deleteProject(rowIndex) {
        if (rowIndex >= 0 && rowIndex < pagedDataModel.count) {
            var project = pagedDataModel.get(rowIndex)

            // 计算在完整模型中的实际索引
            var actualIndex = (paginationLogic.currentPage - 1) * paginationLogic.itemsPerPage + rowIndex

            // 从完整模型中删除
            fullDataModel.remove(actualIndex)

            // 更新统计信息
            paginationLogic.totalItems = fullDataModel.count
            paginationLogic.totalPages = Math.ceil(paginationLogic.totalItems / paginationLogic.itemsPerPage)

            // 如果当前页没有数据了，跳转到上一页
            if (paginationLogic.currentPage > paginationLogic.totalPages && paginationLogic.totalPages > 0) {
                paginationLogic.currentPage = paginationLogic.totalPages
            }

            // 刷新当前页
            paginationLogic.updatePagedView()

            console.log("删除项目成功:", project.col_name)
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

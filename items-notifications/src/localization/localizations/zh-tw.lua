localizations['zh-tw'] = {
    general = {
        translation = {
            authors = {
                { name = 'AI Deepseek', source = 'ai' },
            },
            reviewed = false,
        },
        nameNative = '繁體中文',
        nameEnglish = 'Chinese (Traditional)',
    },
    addon = {
        name = '物品通知',
        author = '作者',
        thanks = '致謝',
    },
    settings = {
        defaultValue = {
            title = '預設值',
            enabled = '啟用',
            disabled = '停用',
        },
        general = {
            title = '一般',
            language = '語言',
            reset = {
                title = '重設設定',
                confirm = '確認重設',
                tooltip = '將所有設定回復為預設值，\n包括語言與視窗位置',
            },
            translationInfo = {
                authors = '譯者',
                reviewed = '已由母語者審核',
                yes = '是',
                no = '否',
                native = '母語者',
            },
        },
        notificationWindow = {
            title = '通知視窗設定',
            tooltip = '通知視窗可用滑鼠拖曳\n位置會自動儲存',
            showBackground = '顯示背景',
            locked = {
                title = '固定視窗',
                tooltip = '視窗無法拖曳，且不會阻擋遊戲點擊',
            },
            size = {
                title = '通知大小',
                tooltip = '列高、圖示大小與字型大小',
                presets = {
                    xsmall = '非常小',
                    small = '小',
                    medium = '中等',
                    large = '大',
                    xlarge = '非常大',
                },
                details = {
                    fontSize = '字型大小',
                    iconSize = '圖示大小',
                    rowHeight = '列高',
                },
            },
            width = {
                title = '視窗寬度',
                tooltip = '通知視窗寬度（像素）',
            },
            maxRows = {
                title = '最大通知數',
                tooltip = '同時顯示的通知數量\n其餘通知會排隊等待, 等待期間不計入存活時間',
            },
            fadeIn = {
                title = '通知出現時間（毫秒）',
                tooltip = '淡入持續時間\n0 - 無動畫',
            },
            fadeOut = {
                title = '通知消失時間（毫秒）',
                tooltip = '淡出持續時間\n0 - 無動畫',
            },
            preview = {
                title = '顯示範例',
                tooltip = '在通知視窗中顯示測試通知',
                sampleItem = '範例物品',
                clear = '清除測試通知',
            },
        },
        notifications = {
            title = '通知設定',
            lifetime = {
                title = '通知存活時間（毫秒）',
                tooltip = '通知停留在畫面上的時間\n僅在通知可見時才計時',
            },
            format = {
                title = '通知格式',
                tooltipAvailableFormats = '可用格式',
                tooltipGenerateFormat = '產生格式\n組合總數',
            },
            merge = {
                title = '合併',
                tooltip = '相同物品的通知會合併為一則\n@combo — 重複次數',
            },
            mergeResetLifetime = {
                title = '合併時重設存活時間',
                tooltip = '重複時通知會重新計算完整存活時間\n例如: 5 秒中已過 2 秒 — 重新變為 5 秒',
            },
            soundOnAdd = {
                title = '新通知音效',
                tooltip = '通知出現或合併時的音效',
            },
            soundOnRemove = {
                title = '通知消失音效',
                tooltip = '通知存活時間結束時的音效',
            },
        },
    },
    formats = {
        sign = '正負號 (+/-)',
        count = '物品數量',
        countAll = '物品總數量',
        name = '物品名稱',
        action = '動作（例如：新增、移除等）',
        id = '物品 ID',
        combo = '組合次數（僅在啟用「合併」設定時有效）（例如：你兩次收到相同物品，@combo 會等於 2)',
    },
    actions = {
        ['ADD'] = '新增',
        ['CONSUMED'] = '使用',
        ['EXPIRED'] = '到期',
        ['DESTROYED'] = '移除',
        ['CONVERTED'] = '分解',
    },
}

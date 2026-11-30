localizations['zh-cn'] = {
    general = {
        translation = {
            authors = {
                { name = 'AI Deepseek', source = 'ai' },
            },
            reviewed = false,
        },
        nameNative = '简体中文',
        nameEnglish = 'Chinese (Simplified)',
    },
    addon = {
        name = '物品通知',
        author = '作者',
        thanks = '致谢',
    },
    settings = {
        defaultValue = {
            title = '默认值',
            enabled = '启用',
            disabled = '禁用',
        },
        general = {
            title = '常规',
            language = '语言',
            reset = {
                title = '重置设置',
                confirm = '确认重置',
                tooltip = '将所有设置恢复为默认值，\n包括语言和窗口位置',
            },
            translationInfo = {
                authors = '译者',
                reviewed = '已由母语者审核',
                yes = '是',
                no = '否',
                native = '母语者',
            },
        },
        notificationWindow = {
            title = '通知窗口设置',
            tooltip = '通知窗口可用鼠标拖动\n位置会自动保存',
            showBackground = '显示背景',
            locked = {
                title = '固定窗口',
                tooltip = '窗口无法拖动，且不会阻挡游戏点击',
            },
            size = {
                title = '通知大小',
                tooltip = '行高、图标大小和字体大小',
                presets = {
                    xsmall = '非常小',
                    small = '小',
                    medium = '中等',
                    large = '大',
                    xlarge = '非常大',
                },
                details = {
                    fontSize = '字体大小',
                    iconSize = '图标大小',
                    rowHeight = '行高',
                },
            },
            width = {
                title = '窗口宽度',
                tooltip = '通知窗口宽度（像素）',
            },
            maxRows = {
                title = '最大通知数',
                tooltip = '同时显示的通知数量\n其余通知排队等待, 等待期间不计入存活时间',
            },
            fadeIn = {
                title = '通知出现时间（毫秒）',
                tooltip = '淡入持续时间\n0 - 无动画',
            },
            fadeOut = {
                title = '通知消失时间（毫秒）',
                tooltip = '淡出持续时间\n0 - 无动画',
            },
            preview = {
                title = '显示示例',
                tooltip = '在通知窗口中显示测试通知',
                sampleItem = '示例物品',
                clear = '清除测试通知',
            },
        },
        notifications = {
            title = '通知设置',
            lifetime = {
                title = '通知存活时间（毫秒）',
                tooltip = '通知在屏幕上停留的时间\n仅在通知可见时计时',
            },
            format = {
                title = '通知格式',
                tooltipAvailableFormats = '可用格式',
                tooltipGenerateFormat = '生成格式\n组合总数',
            },
            merge = {
                title = '合并',
                tooltip = '相同物品的通知会合并为一条\n@combo — 重复次数',
            },
            mergeResetLifetime = {
                title = '合并时重置存活时间',
                tooltip = '重复时通知会重新计算完整存活时间\n例如: 5 秒中已过 2 秒 — 重新变为 5 秒',
            },
            soundOnAdd = {
                title = '新通知音效',
                tooltip = '通知出现或合并时的音效',
            },
            soundOnRemove = {
                title = '通知消失音效',
                tooltip = '通知存活时间结束时的音效',
            },
        },
    },
    formats = {
        sign = '正负号 (+/-)',
        count = '物品数量',
        countAll = '物品总数量',
        name = '物品名称',
        action = '动作（例如：添加、移除等）',
        id = '物品 ID',
        combo = '组合次数（仅在启用“合并”设置时有效）（例如：你两次收到相同物品，@combo 会等于 2)',
    },
    actions = {
        ['ADD'] = '添加',
        ['CONSUMED'] = '使用',
        ['EXPIRED'] = '到期',
        ['DESTROYED'] = '移除',
        ['CONVERTED'] = '分解',
    },
}

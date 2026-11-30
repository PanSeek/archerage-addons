localizations['ja-jp'] = {
    general = {
        translation = {
            authors = {
                { name = 'AI Deepseek', source = 'ai' },
            },
            reviewed = false,
        },
        nameNative = '日本語',
        nameEnglish = 'Japanese',
    },
    addon = {
        name = 'アイテム通知',
        author = '作者',
        thanks = '謝辞',
    },
    settings = {
        defaultValue = {
            title = 'デフォルト',
            enabled = '有効',
            disabled = '無効',
        },
        general = {
            title = '一般',
            language = '言語',
            reset = {
                title = '設定をリセット',
                confirm = 'リセットを確認',
                tooltip = 'すべての設定をデフォルトに戻します。\n言語とウィンドウ位置を含みます',
            },
            translationInfo = {
                authors = '翻訳者',
                reviewed = 'ネイティブスピーカーによる確認済み',
                yes = 'はい',
                no = 'いいえ',
                native = 'ネイティブスピーカー',
            },
        },
        notificationWindow = {
            title = '通知ウィンドウの設定',
            tooltip = '通知ウィンドウはマウスでドラッグできます\n位置は自動的に保存されます',
            showBackground = '背景を表示',
            locked = {
                title = 'ウィンドウを固定',
                tooltip = 'ウィンドウをドラッグできなくなり、ゲームのクリックを妨げません',
            },
            size = {
                title = '通知のサイズ',
                tooltip = '行の高さ、アイコンとフォントのサイズ',
                presets = {
                    xsmall = '非常に小さい',
                    small = '小さい',
                    medium = '普通',
                    large = '大きい',
                    xlarge = '非常に大きい',
                },
                details = {
                    fontSize = 'フォントサイズ',
                    iconSize = 'アイコンサイズ',
                    rowHeight = '行の高さ',
                },
            },
            width = {
                title = 'ウィンドウの幅',
                tooltip = '通知ウィンドウの幅（ピクセル）',
            },
            maxRows = {
                title = '最大通知数',
                tooltip = '同時に表示される通知の数\n残りはキューで待機し、その間は寿命が減りません',
            },
            fadeIn = {
                title = '通知の表示時間（ミリ秒）',
                tooltip = 'フェードインの長さ\n0 - アニメーションなし',
            },
            fadeOut = {
                title = '通知の消去時間（ミリ秒）',
                tooltip = 'フェードアウトの長さ\n0 - アニメーションなし',
            },
            preview = {
                title = 'プレビューを表示',
                tooltip = '通知ウィンドウにテスト通知を表示します',
                sampleItem = 'サンプルアイテム',
                clear = 'テスト通知を消去',
            },
        },
        notifications = {
            title = '通知の設定',
            lifetime = {
                title = '通知の寿命（ミリ秒）',
                tooltip = '通知が画面に表示される時間\n表示されている間のみカウントされます',
            },
            format = {
                title = '通知のフォーマット',
                tooltipAvailableFormats = '利用可能なフォーマット',
                tooltipGenerateFormat = 'フォーマットを生成\n組み合わせの総数',
            },
            merge = {
                title = '統合',
                tooltip = '同じアイテムの通知が1つに統合されます\n@combo — 繰り返し回数',
            },
            mergeResetLifetime = {
                title = '統合時に寿命をリセット',
                tooltip = '繰り返し時に通知が再び全寿命を持ちます\n例：5秒のうち2秒経過 — 再び5秒に',
            },
            soundOnAdd = {
                title = '新しい通知時のサウンド',
                tooltip = '通知が表示または統合されたときのサウンド',
            },
            soundOnRemove = {
                title = '通知消去時のサウンド',
                tooltip = '通知の寿命が終了したときのサウンド',
            },
        },
    },
    formats = {
        sign = '符号 (+/-)',
        count = 'アイテムの数量',
        countAll = 'アイテムの総数量',
        name = 'アイテム名',
        action = 'アクション（例：追加、削除など）',
        id = 'アイテムID',
        combo = '繰り返し回数（「統合」設定が有効な場合のみ機能します）（例：同じアイテムを2回受け取ると、@comboは2になります）',
    },
    actions = {
        ['ADD'] = '追加',
        ['CONSUMED'] = '使用',
        ['EXPIRED'] = '期限切れ',
        ['DESTROYED'] = '削除',
        ['CONVERTED'] = '分解',
    },
}

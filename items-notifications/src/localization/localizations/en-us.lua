localizations['en-us'] = {
    general = {
        translation = {
            authors = {
                { name = 'PanSeek', source = 'human' },
                { name = 'Google Translate', source = 'machine' },
            },
            reviewed = false,
        },
        nameNative = 'English',
        nameEnglish = 'English',
    },
    addon = {
        name = 'Items notifications',
        author = 'Author',
        thanks = 'Thanks',
    },
    settings = {
        defaultValue = {
            title = 'Default',
            enabled = 'Enabled',
            disabled = 'Disabled',
        },
        general = {
            title = 'General',
            language = 'Language',
            reset = {
                title = 'Reset settings',
                confirm = 'Confirm reset',
                tooltip = 'Reset all settings to default,\nincluding language and window position',
            },
            translationInfo = {
                authors = 'Authors',
                reviewed = 'Reviewed by a native speaker',
                yes = 'Yes',
                no = 'No',
                native = 'Native speaker',
            },
        },
        notificationWindow = {
            title = 'Notification window settings',
            tooltip = 'The notification window can be dragged with the mouse\nIts position is saved automatically',
            showBackground = 'Show background',
            locked = {
                title = 'Lock window',
                tooltip = 'The window cannot be dragged and does not block clicks in the game',
            },
            size = {
                title = 'Notification size',
                tooltip = 'Row height, icon and font size',
                presets = {
                    xsmall = 'Very small',
                    small = 'Small',
                    medium = 'Medium',
                    large = 'Large',
                    xlarge = 'Very large',
                },
                details = {
                    fontSize = 'Font size',
                    iconSize = 'Icon size',
                    rowHeight = 'Row height',
                },
            },
            width = {
                title = 'Window width',
                tooltip = 'Notification window width in pixels',
            },
            maxRows = {
                title = 'Max notifications',
                tooltip = 'How many notifications are visible at once\nThe rest wait in the queue, their lifetime does not run yet',
            },
            fadeIn = {
                title = 'Fade-in time (ms)',
                tooltip = 'Duration of the fade-in\n0 - no animation',
            },
            fadeOut = {
                title = 'Fade-out time (ms)',
                tooltip = 'Duration of the fade-out\n0 - no animation',
            },
            preview = {
                title = 'Show preview',
                tooltip = 'Show test notifications in the notification window',
                sampleItem = 'Sample item',
                clear = 'Clear test notifications',
            },
        },
        notifications = {
            title = 'Notification settings',
            lifetime = {
                title = 'Notification lifetime (ms)',
                tooltip = 'How long a notification stays on screen\nThe countdown runs only while it is visible',
            },
            format = {
                title = 'Notification format',
                tooltipAvailableFormats = 'Available formats',
                tooltipGenerateFormat = 'Generate format\nTotal combinations',
            },
            merge = {
                title = 'Merge',
                tooltip = 'Identical notifications for an item are merged into one\n@combo — number of repeats',
            },
            mergeResetLifetime = {
                title = 'Reset lifetime on merge',
                tooltip = 'On repeat the notification lives its full time again\nExample: 2 of 5 seconds passed — back to 5'
            },
            soundOnAdd = {
                title = 'Sound on new notification',
                tooltip = 'Sound when a notification appears or merges',
            },
            soundOnRemove = {
                title = 'Sound when a notification disappears',
                tooltip = 'Sound when a notification lifetime ends',
            },
        },
    },
    formats = {
        sign = 'Sign (+/-)',
        count = 'Item count',
        countAll = 'Total item count',
        name = 'Item name',
        action = 'Action (e.g.: Added, Removed, etc.)',
        id = 'Item ID',
        combo = 'Number of repeats (only works with "Merge" enabled) (e.g.: you got the same item twice, @combo will be 2)',
    },
    actions = {
        ['ADD'] = 'Added',
        ['CONSUMED'] = 'Consumed',
        ['EXPIRED'] = 'Expired',
        ['DESTROYED'] = 'Destroyed',
        ['CONVERTED'] = 'Converted',
    },
}

localizations['de-de'] = {
    general = {
        translation = {
            authors = {
                { name = 'AI Deepseek', source = 'ai' },
            },
            reviewed = false,
        },
        nameNative = 'Deutsch',
        nameEnglish = 'German',
    },
    addon = {
        name = 'Gegenstandsbenachrichtigungen',
        author = 'Autor',
        thanks = 'Danksagungen',
    },
    settings = {
        defaultValue = {
            title = 'Standard',
            enabled = 'Aktiviert',
            disabled = 'Deaktiviert',
        },
        general = {
            title = 'Allgemein',
            language = 'Sprache',
            reset = {
                title = 'Einstellungen zurücksetzen',
                confirm = 'Zurücksetzen bestätigen',
                tooltip = 'Alle Einstellungen auf Standard zurücksetzen,\neinschließlich Sprache und Fensterposition',
            },
            translationInfo = {
                authors = 'Autoren',
                reviewed = 'Von einem Muttersprachler geprüft',
                yes = 'Ja',
                no = 'Nein',
                native = 'Muttersprachler',
            },
        },
        notificationWindow = {
            title = 'Einstellungen des Benachrichtigungsfensters',
            tooltip = 'Das Benachrichtigungsfenster kann mit der Maus verschoben werden\nDie Position wird automatisch gespeichert',
            showBackground = 'Hintergrund anzeigen',
            locked = {
                title = 'Fenster fixieren',
                tooltip = 'Das Fenster kann nicht verschoben werden und blockiert keine Klicks im Spiel',
            },
            size = {
                title = 'Benachrichtigungsgröße',
                tooltip = 'Zeilenhöhe, Symbol- und Schriftgröße',
                presets = {
                    xsmall = 'Sehr klein',
                    small = 'Klein',
                    medium = 'Mittel',
                    large = 'Groß',
                    xlarge = 'Sehr groß',
                },
                details = {
                    fontSize = 'Schriftgröße',
                    iconSize = 'Symbolgröße',
                    rowHeight = 'Zeilenhöhe',
                },
            },
            width = {
                title = 'Fensterbreite',
                tooltip = 'Breite des Benachrichtigungsfensters in Pixeln',
            },
            maxRows = {
                title = 'Maximale Benachrichtigungen',
                tooltip = 'Wie viele Benachrichtigungen gleichzeitig sichtbar sind\nDer Rest wartet in der Warteschlange, ihre Lebenszeit läuft noch nicht',
            },
            fadeIn = {
                title = 'Einblendzeit (ms)',
                tooltip = 'Dauer des sanften Einblendens\n0 - keine Animation',
            },
            fadeOut = {
                title = 'Ausblendzeit (ms)',
                tooltip = 'Dauer des sanften Ausblendens\n0 - keine Animation',
            },
            preview = {
                title = 'Vorschau anzeigen',
                tooltip = 'Testbenachrichtigungen im Benachrichtigungsfenster anzeigen',
                sampleItem = 'Beispielgegenstand',
                clear = 'Testbenachrichtigungen löschen',
            },
        },
        notifications = {
            title = 'Benachrichtigungseinstellungen',
            lifetime = {
                title = 'Lebenszeit der Benachrichtigung (ms)',
                tooltip = 'Wie lange eine Benachrichtigung auf dem Bildschirm bleibt\nDer Countdown läuft nur, solange sie sichtbar ist',
            },
            format = {
                title = 'Benachrichtigungsformat',
                tooltipAvailableFormats = 'Verfügbare Formate',
                tooltipGenerateFormat = 'Format generieren\nGesamtzahl der Kombinationen',
            },
            merge = {
                title = 'Zusammenführen',
                tooltip = 'Identische Benachrichtigungen zu einem Gegenstand werden zu einer zusammengeführt\n@combo — Anzahl der Wiederholungen',
            },
            mergeResetLifetime = {
                title = 'Lebenszeit beim Zusammenführen zurücksetzen',
                tooltip = 'Bei Wiederholung lebt die Benachrichtigung wieder ihre volle Zeit\nBeispiel: Von 5 Sekunden sind 2 vergangen — wieder 5',
            },
            soundOnAdd = {
                title = 'Ton bei neuer Benachrichtigung',
                tooltip = 'Ton beim Erscheinen oder Zusammenführen einer Benachrichtigung',
            },
            soundOnRemove = {
                title = 'Ton beim Verschwinden einer Benachrichtigung',
                tooltip = 'Ton, wenn die Lebenszeit einer Benachrichtigung endet',
            },
        },
    },
    formats = {
        sign = 'Vorzeichen (+/-)',
        count = 'Gegenstandsanzahl',
        countAll = 'Gesamtanzahl des Gegenstands',
        name = 'Gegenstandsname',
        action = 'Aktion (z. B.: Hinzugefügt, Entfernt usw.)',
        id = 'Gegenstands-ID',
        combo = 'Anzahl der Wiederholungen (funktioniert nur bei aktivierter Einstellung "Zusammenführen") (z. B.: Sie haben denselben Gegenstand zweimal erhalten, @combo ist dann 2)',
    },
    actions = {
        ['ADD'] = 'Hinzugefügt',
        ['CONSUMED'] = 'Verbraucht',
        ['EXPIRED'] = 'Abgelaufen',
        ['DESTROYED'] = 'Entfernt',
        ['CONVERTED'] = 'Zerlegt',
    },
}

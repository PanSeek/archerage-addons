localizations['pl-pl'] = {
    general = {
        translation = {
            authors = {
                { name = 'Alleen', source = 'human' },
            },
            reviewed = false,
        },
        nameNative = 'Polski',
        nameEnglish = 'Polish',
    },
    addon = {
        name = 'Powiadomienia o przedmiotach',
        author = 'Autor',
        thanks = 'Podziękowania',
    },
    settings = {
        defaultValue = {
            title = 'Domyślnie',
            enabled = 'Włączone',
            disabled = 'Wyłączone',
        },
        general = {
            title = 'Ogólne',
            language = 'Język ',
            reset = {
                title = 'Resetuj ustawienia',
                confirm = 'Potwierdź resetowanie',
                tooltip = 'Przywróć wszystkie ustawienia domyślne,\nw tym język oraz pozycję okna',
            },
            translationInfo = {
                authors = 'Autorzy',
                reviewed = 'Sprawdzone przez użytkownika języka',
                yes = 'Tak',
                no = 'Nie',
                native = 'Użytkownik języka',
            },
        },
        notificationWindow = {
            title = 'Ustawienia okna powiadomień',
            tooltip = 'Okno powiadomień można przeciągnąć myszą\nPozycja zapisuje się automatycznie',
            showBackground = 'Pokaż tło',
            locked = {
                title = 'Przypnij okno',
                tooltip = 'Okna nie można przeciągnąć i nie blokuje ono kliknięć w grze',
            },
            size = {
                title = 'Rozmiar powiadomień',
                tooltip = 'Wysokość wiersza, rozmiar ikony oraz czcionki',
                presets = {
                    xsmall = 'Bardzo małe',
                    small = 'Małe',
                    medium = 'Średnie',
                    large = 'Duże',
                    xlarge = 'Bardzo duże',
                },
                details = {
                    fontSize = 'Rozmiar czcionki',
                    iconSize = 'Rozmiar ikony',
                    rowHeight = 'Wysokość wiersza',
                },
            },
            width = {
                title = 'Szerokość okna',
                tooltip = 'Szerokość okna powiadomień w pikselach',
            },
            maxRows = {
                title = 'Maksymalna liczba powiadomień',
                tooltip = 'Ile powiadomień jest widocznych jednocześnie\nPozostałe czekają w kolejce, a ich czas wyświetlania jeszcze nie biegnie',
            },
            fadeIn = {
                title = 'Czas pojawiania się powiadomienia (ms)',
                tooltip = 'Czas trwania płynnego pojawiania się\n0 — bez animacji',
            },
            fadeOut = {
                title = 'Czas zanikania powiadomienia (ms)',
                tooltip = 'Czas trwania płynnego zanikania\n0 — bez animacji',
            },
            preview = {
                title = 'Pokaż przykład',
                tooltip = 'Pokaż testowe powiadomienia w oknie powiadomień',
                sampleItem = 'Przykładowy przedmiot',
                clear = 'Wyczyść testowe powiadomienia',
            },
        },
        notifications = {
            title = 'Ustawienia powiadomień',
            lifetime = {
                title = 'Czas wyświetlania powiadomienia (ms)',
                tooltip = 'Jak długo powiadomienie pozostaje na ekranie\nOdliczanie trwa tylko wtedy, gdy powiadomienie jest widoczne',
            },
            format = {
                title = 'Format powiadomień',
                tooltipAvailableFormats = 'Dostępne formaty',
                tooltipGenerateFormat = 'Wygeneruj format\nŁącznie kombinacji',
            },
            merge = {
                title = 'Łączenie',
                tooltip = 'Identyczne powiadomienia o przedmiocie są łączone w jedno\n@combo — liczba powtórzeń',
            },
            mergeResetLifetime = {
                title = 'Resetuj czas wyświetlania przy łączeniu',
                tooltip = 'Przy powtórzeniu powiadomienie ponownie wyświetla się przez pełny czas\nNa przykład: z 5 sekund minęły 2 — znów będzie 5'
            },
            soundOnAdd = {
                title = 'Dźwięk przy nowym powiadomieniu',
                tooltip = 'Dźwięk przy pojawieniu się lub połączeniu powiadomienia',
            },
            soundOnRemove = {
                title = 'Dźwięk przy znikaniu powiadomienia',
                tooltip = 'Dźwięk, gdy czas wyświetlania powiadomienia dobiegnie końca',
            },
        },
    },
    formats = {
        sign = 'Znak (+/-)',
        count = 'Liczba przedmiotów',
        countAll = 'Łączna liczba przedmiotów',
        name = 'Nazwa przedmiotu',
        action = 'Akcja (Na przykład: Dodano, Usunięto itp.)',
        id = 'ID przedmiotu',
        combo = 'Liczba kombinacji (Działa tylko przy włączonej opcji "Łączenie") (Na przykład: Otrzymałeś 2 razy ten sam przedmiot, @combo będzie równe 2)',
    },
    actions = {
        ['ADD'] = 'Dodano',
        ['CONSUMED'] = 'Użyto',
        ['EXPIRED'] = 'Wygasło',
        ['DESTROYED'] = 'Usunięto',
        ['CONVERTED'] = 'Rozpylono',
    },
}

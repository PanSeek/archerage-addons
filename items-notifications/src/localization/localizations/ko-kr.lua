localizations['ko-kr'] = {
    general = {
        translation = {
            authors = {
                { name = 'AI Deepseek', source = 'ai' },
            },
            reviewed = false,
        },
        nameNative = '한국어',
        nameEnglish = 'Korean',
    },
    addon = {
        name = '아이템 알림',
        author = '제작자',
        thanks = '감사의 말',
    },
    settings = {
        defaultValue = {
            title = '기본값',
            enabled = '켜짐',
            disabled = '꺼짐',
        },
        general = {
            title = '일반',
            language = '언어',
            reset = {
                title = '설정 초기화',
                confirm = '초기화 확인',
                tooltip = '모든 설정을 기본값으로 되돌립니다.\n언어 및 창 위치 포함',
            },
            translationInfo = {
                authors = '번역자',
                reviewed = '원어민 검수 완료',
                yes = '예',
                no = '아니오',
                native = '원어민',
            },
        },
        notificationWindow = {
            title = '알림 창 설정',
            tooltip = '알림 창은 마우스로 드래그할 수 있습니다.\n위치는 자동으로 저장됩니다.',
            showBackground = '배경 표시',
            locked = {
                title = '창 고정',
                tooltip = '창을 드래그할 수 없으며 게임 클릭을 방해하지 않습니다.',
            },
            size = {
                title = '알림 크기',
                tooltip = '행 높이, 아이콘 크기 및 글꼴 크기',
                presets = {
                    xsmall = '매우 작게',
                    small = '작게',
                    medium = '보통',
                    large = '크게',
                    xlarge = '매우 크게',
                },
                details = {
                    fontSize = '글꼴 크기',
                    iconSize = '아이콘 크기',
                    rowHeight = '행 높이',
                },
            },
            width = {
                title = '창 너비',
                tooltip = '알림 창의 너비(픽셀)',
            },
            maxRows = {
                title = '최대 알림 수',
                tooltip = '동시에 표시되는 알림 수\n나머지는 대기열에서 기다리며, 대기 중에는 수명이 줄어들지 않습니다.',
            },
            fadeIn = {
                title = '알림 나타남 시간 (ms)',
                tooltip = '부드럽게 나타나는 시간\n0 - 애니메이션 없음',
            },
            fadeOut = {
                title = '알림 사라짐 시간 (ms)',
                tooltip = '부드럽게 사라지는 시간\n0 - 애니메이션 없음',
            },
            preview = {
                title = '미리보기 표시',
                tooltip = '알림 창에 테스트 알림을 표시합니다.',
                sampleItem = '예시 아이템',
                clear = '테스트 알림 지우기',
            },
        },
        notifications = {
            title = '알림 설정',
            lifetime = {
                title = '알림 수명 (ms)',
                tooltip = '알림이 화면에 유지되는 시간\n알림이 보이는 동안에만 카운트됩니다.',
            },
            format = {
                title = '알림 형식',
                tooltipAvailableFormats = '사용 가능한 형식',
                tooltipGenerateFormat = '형식 생성\n총 조합 수',
            },
            merge = {
                title = '병합',
                tooltip = '동일한 아이템 알림이 하나로 병합됩니다.\n@combo — 반복 횟수',
            },
            mergeResetLifetime = {
                title = '병합 시 수명 초기화',
                tooltip = '반복 시 알림이 다시 전체 수명을 갖습니다.\n예: 5초 중 2초가 지난 후 다시 5초',
            },
            soundOnAdd = {
                title = '새 알림 시 소리',
                tooltip = '알림이 나타나거나 병합될 때 소리',
            },
            soundOnRemove = {
                title = '알림 사라짐 시 소리',
                tooltip = '알림 수명이 끝났을 때 소리',
            },
        },
    },
    formats = {
        sign = '부호 (+/-)',
        count = '아이템 수량',
        countAll = '아이템 총 수량',
        name = '아이템 이름',
        action = '동작 (예: 추가됨, 제거됨 등)',
        id = '아이템 ID',
        combo = '조합 횟수 ("병합" 설정이 켜져 있을 때만 작동) (예: 같은 아이템을 2번 받으면 @combo는 2가 됩니다.)',
    },
    actions = {
        ['ADD'] = '추가됨',
        ['CONSUMED'] = '사용됨',
        ['EXPIRED'] = '만료됨',
        ['DESTROYED'] = '제거됨',
        ['CONVERTED'] = '분해됨',
    },
}

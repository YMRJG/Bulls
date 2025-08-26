$(document).ready(function () {
    //사용안내 클릭 이벤트
    $('.d-hosp-recommend .top-txt > a, .d-hosp-select .top-txt > a, .d-emp-reg-check .top-txt > a').on('click', function (e) {
        if (!$('#dvSide').hasClass('fold')) {
            //$.Alert('좌측 메뉴를 닫고 진행해주세요 ');
        }
        else {
            e.preventDefault();
            $('.d-covertip').find('.cover').removeClass('active');
            $('.d-covertip').addClass('active').find('.cover:first-child').addClass('active');
        }
    });

    $('.d-popup-header .usage, .d-inner-layer-header .usage').on('click', function () {
        $('.d-covertip').find('.cover').removeClass('active');
        $('.d-covertip').addClass('active').find('.cover:first-child').addClass('active');
    })

    //커버팁 이전/다음 클릭 이벤트
    $('.d-covertip .balloon .buttons button').on('click', function () {
        var $currentCover = $(this).closest('.cover');
        $currentCover.removeClass('active');

        if ($(this).hasClass('next')) {
            var $nextCover = $currentCover.next();
            if ($nextCover.hasClass('cover') && $nextCover.length > 0) {
                $nextCover.addClass('active');
            }
            else {
                $currentCover.closest('.d-covertip').removeClass('active');
            }

        }
        else if ($(this).hasClass('prev')) {
            $currentCover.prev().addClass('active');
        }
        else {
            $currentCover.next().addClass('active');
        }
    })

    //커버팁 페이지 수 계산 및 현재 페이지 표시
    $('.d-covertip').each(function (i, ct) {
        var hasIntro = $(ct).find('.cover.intro').length > 0 ? true : false;
        $(ct).find('.cover').each(function (i, c) {
            $(c).find('.buttons .total').html($(ct).find('.cover:not(.intro)').length);
            if (hasIntro) {
                $(c).find('.buttons .current').html(i);
            } else {
                $(c).find('.buttons .current').html(i + 1);
            }

        })
    })

    //커버팁 닫기
    $('.d-covertip .balloon .close, .d-covertip .end').on('click', function () {
        $(this).closest('.d-covertip').removeClass('active');
    })


})

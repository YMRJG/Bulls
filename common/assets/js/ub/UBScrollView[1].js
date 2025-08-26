function UBScrollView(options){

    $(window).resize(function(e){
        drawUBScrollPanel();
    })

    var _ubScrollBarTop = 0;
    var _ubParentHeight, _ubContentHeight, _ubScrollBarPercent, _ubScrollBarHeight;
    var _eleParent = $(options.parentElement);
    var _eleContents = $(options.contentsElementec);
    $(options.parentElement).append('<div class="ub-scroll-track"><div class="ub-scroll-bar"></div></div>');
    var _eleScrollTrack = $(options.parentElement).find('.ub-scroll-track');
    var _eleScrollBar = _eleScrollTrack.find('.ub-scroll-bar');
    _eleParent.addClass('ub-scrollview-parent');
    _eleContents.addClass('ub-scrollview-contents');

    if(options.scrollBarStyle){
        var styleArr, pairArr;
        try{
            var styleArr = options.scrollBarStyle.split(';');
            styleArr.forEach(function(element, index, array){
                pairArr = element.split(':');
                _eleScrollBar.css(pairArr[0].trim(), pairArr[1].trim());
            })
        }
        catch(e){console.log(e);}
    }


    var drawUBScrollPanel = function(contentsResized){
        if(contentsResized !== true){
            _ubScrollBarTop = 0;
            _eleScrollBar.css('top', "0px");
            _eleContents.css('top', '0px');
        }
        _ubParentHeight = _eleParent.outerHeight();
        _ubContentHeight = _eleContents.outerHeight();

        _ubScrollBarPercent = _ubParentHeight * 100 / _ubContentHeight;
        setTimeout(function(){
            if(_ubScrollBarPercent >= 100) _ubScrollBarPercent = 0;
            _eleScrollBar.css('height', _ubScrollBarPercent+'%');
            if(_ubScrollBarPercent === 0){
                _eleScrollBar.css('top', '0');
            }
        })
        _ubScrollBarHeight = _eleScrollTrack.outerHeight() * _ubScrollBarPercent / 100;

        if(contentsResized === true){
            resizeContents();
        }
    }

    var resizeContents = function(){
        var currentTop = Math.abs(parseInt(_eleContents.css('top').replace('px')));
        if(currentTop + _ubParentHeight > _ubContentHeight){
            setScrollTop(_ubParentHeight - _ubScrollBarHeight);
        }

        var rate = Math.abs(currentTop / (_ubContentHeight - _ubParentHeight));
        _ubScrollBarTop = (_ubParentHeight - _ubScrollBarHeight) * rate;
        _eleScrollBar.css('top', _ubScrollBarTop + "px");

    }

    var setScrollTop = function(barTop, keepVal){
        var contentsTop = -1 * (_ubContentHeight - _ubParentHeight) * (barTop / (_ubParentHeight - _ubScrollBarHeight));
        if((barTop + _ubScrollBarHeight) > _ubParentHeight){
            barTop = _ubParentHeight - _ubScrollBarHeight;
            contentsTop = _ubParentHeight - _ubContentHeight;
        }
        if(barTop < 0){
            barTop = 0;
            contentsTop = 0;
        }
        setTimeout(function(){
            _eleScrollBar.css('top', barTop + "px");
        })
        setTimeout(function(){
            _eleContents.css('top', contentsTop + 'px');
        })

        if(keepVal !== false){
            _ubScrollBarTop = barTop;
        }
    }

    var _ubScrollDeltaY = options.scrollDeltaY || 30;
    _eleParent.bind('wheel', function(e) {
        if(e.originalEvent.deltaY > 0){
            _ubScrollBarTop += _ubScrollDeltaY;
            setScrollTop(_ubScrollBarTop);
        }else{
            _ubScrollBarTop -= _ubScrollDeltaY;
            setScrollTop(_ubScrollBarTop);
        }
    });

    var controlMouseScrolling  = function(){
        var _ubScrollBarClicked;
        var startPointY;
        var draggingY = 0;
        var tempBarTop;

        _eleScrollBar.mousedown(function(e){
            _ubScrollBarClicked = true;
            startPointY = e.pageY;
            _eleScrollBar.css('transition', 'all 0s !important');
            _eleContents.css('transition', 'all 0s !important');
            return false;
        })
        $(document).mousemove(function(e){
            if(_ubScrollBarClicked === true){
                draggingY = e.pageY - startPointY;
                tempBarTop = _ubScrollBarTop + draggingY;
                if(tempBarTop < 0) tempBarTop = 0;
                if((tempBarTop + _ubScrollBarHeight) > _ubParentHeight){
                    tempBarTop = _ubParentHeight - _ubScrollBarHeight;
                }
                setScrollTop(tempBarTop, false);
            }
        }).mouseup(function(e){
            if(_ubScrollBarClicked === true){
                draggingY = 0;
                _ubScrollBarTop = tempBarTop;
                // _eleScrollBar.css('transition', 'all .3s');
                // _eleContents.css('transition', 'all .3s');
                _ubScrollBarClicked = false;
            }
            return false;
        })

        _eleScrollTrack.mousedown(function(e){
            var clickDeltaY = 300;
            if(e.originalEvent.offsetY < _ubScrollBarTop){
                clickDeltaY *= -1;
            }

            tempBarTop = _ubScrollBarTop + clickDeltaY;
            if(tempBarTop < 0) tempBarTop = 0;
            if((tempBarTop + _ubScrollBarHeight) > _ubParentHeight){
                tempBarTop = _ubParentHeight - _ubScrollBarHeight;
            }
            tempContentTop = -1 * (_ubContentHeight - _ubParentHeight) * (tempBarTop / (_ubParentHeight - _ubScrollBarHeight));
            setScrollTop(tempBarTop);

        })
    }

    //contents영역 사이즈변경 감지
    var contentSizeChanging = false;
    setInterval(function(){
        if(_ubContentHeight !== _eleContents.outerHeight() && contentSizeChanging === false){
            contentSizeChanging = true;
            _ubContentHeight = _eleContents.outerHeight();
            drawUBScrollPanel(true);
            contentSizeChanging = false;
        }
    }, 30)

    drawUBScrollPanel();
    controlMouseScrolling();

}

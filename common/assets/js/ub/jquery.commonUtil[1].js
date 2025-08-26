/*
   ※ 수정금지 ※ 
   수정시 전체 페이지의 영향이 발생할 수 있습니다. - LKH -    
*/
(function ($) {
        var checkString = 'abcdefghijklmnopqrstuvwxyz';//체크할 스트링 문자
        var denyExt = 'exe,asp,aspx,php,jsp,cs,js,bat,css,htm,html,eml';//체크할 확장자
        var banStr = new Array('select', 'update', 'delete', 'exec', 'union', '\'', '\"', "\\");
        //var banStr = new Array('--', 'select', ';', 'update', 'insert', 'exec', 'delete', 'union', '\'', '%', '&', '<', '>');
        var banStr2 = new Array('update');
        var banStr3 = new Array('select');
        var REGSET = {
            id: /^[a-zA-Z0-9]{8,20}$/,//문자열 시작이 영대/영소/숫자로 구성되어 있고, 8-20자리
            eLowerCase: /[a-z]/,//영어 소문자로 구성
            eUpperCase: /[A-Z]/,//영어 대문자로 구성
            number: /^[0-9]+$/,//숫자로 구성
            lTrim: /(^\s*)/,//문자의 좌 공백 제거
            rTrim: /(\s*$)/,//문자의 우 공백 제거
            onlyNum: /^[0-9]+$/,//숫자만 가져오기  /[^0-9]/g, /\d/
            onlyNumFormat: /^(?:[1-9]\d*(?:\.\d\d?)?|0\.[1-9]\d?|0\.0[1-9])$/,//숫자만 가져오기(소수점포함)
            isPhoneNum: /^(01[016789]{1}|02|0[3-9]{1}[0-9]{1})-?[0-9]{3,4}-?[0-9]{4}$/,
            onlyKor: /^[가-힣]*$/,
            numFommat: /(-?[0-9]+)([0-9]{3})/,//숫자에 3자리마다 , 를 찍어서 반환
            isNum: /\d/,//숫자로 구성 
            password: /^[a-z0-9_-]{6,18}$/,//패스워드
            email: /^([\w\.-]+)@([a-z\d\.-]+)\.([a-z\.]{2,6})$/,//이메일
            isEng: /^[a-zA-Z]/,
            isKor: /^[ㄱ-ㅎㅏ-ㅣ가-힣]/,
            isKorEng: /[가-힣a-zA-Z]/,
            //isSpecial: /[^0-9a-zA-Zㄱ-ㅎㅏ-ㅣ가-힝]/,  //var regExp =/^[\<(script)+\>]/gi;//    스크립트 제거
            isSpecial: /[^~!@#$%<>^&*’]/gi,  //var regExp =/^[\<(script)+\>]/gi;//    스크립트 제거
            findSpecial: /[\{\}\[\]\/?.,;:|\)*~`!^\-_+<>@\#$%&\\\=\(\'\"]/gi,  //    특수문자
            url: /^(http\:\/\/)?((\w+)[.])+(asia|biz|cc|cn|com|de|eu|in|info|jobs|jp|kr|mobi|mx|name|net|nz|org|travel|tv|tw|uk|us)(\/(\w*))*$/i,
            ip: /^(([0-9]|[1-9][0-9]|1[0-9]{2}|2[0-4][0-9]|25[0-5])\.){3}([0-9]|[1-9][0-9]|1[0-9]{2}|2[0-4][0-9]|25[0-5])$/,
            oid: /^[0-9]+$|[%]\d/,////oid 체크 숫자와 '%' 조합으로 해야하기때문에 ex)123%123%123
            port: /^(6553[0-5]|655[0-2][0-9]|65[0-4][0-9]{2}|6[0-4][0-9]{3}|[1-5][0-9]{4}|[1-9][0-9]{1,3}|[0-9])$/,
            isDateYYYY: /^(19[7-9][0-9]|20\d{2})$/,//1970 ~ 20YY
            isDateMM: /^(1[0-2]|[1-9])$/,//1 to 12
            isDateDD: /^(0[1-9]|[1-2][0-9]|3[0-1]|[0-9])$/,//1 to 31
            isDateHH: /^(2[0-4]|1[0-9]|[1-9])$/,//1 to 24
            isDatemm: /^[1-5]?[0-9]$/,//1 to 59,
            isBanWord: /^<+([a-zA-Zㄱ-ㅎㅏ-ㅣ가-힣~!@\#$%<>^&*\()\-=+_]).{0,}$/,
            isSperCol: /^([3-9]|1[0-9]|2[0-9]|3[0-9]|4[0-9]|5[0-9]|6[0-0])$/,//3 to 60,
            isRealGraphCol: /^([1-9]|1[0-9]|2[0-9]|3[0-9]|4[0-9]|5[0-9]|6[0-0])$/,//3 to 60,
        };

        var matched, browser;
        jQuery.uaMatch = function (ua) {
            ua = ua.toLowerCase();

            var match = /(chrome)[ \/]([\w.]+)/.exec(ua) ||
                /(webkit)[ \/]([\w.]+)/.exec(ua) ||
                /(opera)(?:.*version|)[ \/]([\w.]+)/.exec(ua) ||
                /(msie) ([\w.]+)/.exec(ua) ||
                ua.indexOf('compatible') < 0 && /(mozilla)(?:.*? rv:([\w.]+)|)/.exec(ua) ||
                [];

            return {
                browser: match[1] || '',
                version: match[2] || '0'
            };
        };
        matched = jQuery.uaMatch(navigator.userAgent);
        browser = {};

        if (matched.browser) {
            browser[matched.browser] = true;
            browser.version = matched.version;
        }

        // Chrome is Webkit, but Webkit is also Safari.
        if (browser.chrome) {
            browser.webkit = true;
        } else if (browser.webkit) {
            browser.safari = true;
        }
        jQuery.browser = browser;
    

    /**************************************************
    Error Code에 따른 반환 메세지 설정
     NONE = 0,
     SELECT,
     INSERT,
     UPDATE,
     DELETE,
     UNKNOWN
    **************************************************/
    $.ErrorAlert = function (errorcode) {
        switch (errorcode) {
            case 1:
                "검색중"
                break;
            case 2:
                "추가중"
                break;
            case 3:
                "수정중"
                break;
            case 4:
                "삭제중"
                break;            
            default:
                "알수없는 "
                break;        
        }
    }


    /**************************************************
    정규식체크 로직
    **************************************************/
    $.regCheck = function (pattern, tgt) {
        return pattern.test(tgt);
    }

    /**************************************************
    Memory 해제:자바스크립트버전별,브라우저별로 다른 GC를 못믿어 명확히 클리어
    $.clearMemory(msg);
    **************************************************/
    $.clearMemory = function (a, b, c, d, e, f, g, h, i, j, k, l, m, l) {
        for (var i = 0; i < arguments.length; i++) {
            arguments[i] = null;
        }
    }

    /**************************************************
    null, undefined 체크
    alert($.isEmpty(''));
    **************************************************/
    $.isEmpty = function (obj) {
        if (obj != null && typeof obj != 'undefined' && obj != "")
            return false;
        else
            return true;
    };

    /**************************************************
    null 체크
    $.getNullParam('')
    **************************************************/
    $.getNullParam = function (obj) {
        if (obj !== null && typeof obj !== 'undefined')
            return obj;
        else
            return '';
    };

    /**************************************************
    리턴 타입 확인
    $.getType(function () { })
    **************************************************/
    $.getType = function (obj) {
        if (!$.isEmpty(obj))
            return $.type(obj);
    };

    /**************************************************
    Int형으로 변환 Integer값이 아닐경우 0 리턴
    alert($.tryParseInt('-435345.111'));
    **************************************************/
    $.tryParseInt = function (num) {
        if (!isNaN(num)) {
            parseInt(num);
            return parseInt(num);
        } else {
            return 0;
        }
    };

    /**************************************************
    해당 뎁스만큼 상위로 이동한 jquery object반환
    alert($('#txt_keycode').getParent(2).attr('id'));
    **************************************************/
    $.fn.getParent = function (depth) {
        try {
            $parent = $(this).parent();
            if ($.isEmpty(depth) && depth < 2)
                return $parent;
            else {
                for (var i = 1; i < depth; i++) {
                    $parent = $parent.parent();
                }
                return $parent;
            }
        } catch (e) {
            $.Alert('문제가 발생하였습니다.');
        } finally {
            $.clearMemory(depth);
        }
    };


    /**************************************************
    파일확장자 구하기
    alert($.getFileExt('test_1.jpg'));
    **************************************************/
    $.getFileExt = function (tgt) {
        try {
            return tgt.slice(tgt.indexOf('.')).toLowerCase().replace('.', '').toLowerCase();
            //return (tgt.indexOf('.') < 0) ? '' : tgt.substring(tgt.lastIndexOf('.') + 1, tgt.length);
        } catch (e) {
            $.clearMemory(tgt);
        } finally {
            $.clearMemory(tgt);
        }
    };


    /**************************************************
    파일확장자 체크
    alert($.checkFileExt('test_1.asp'));
    **************************************************/
    $.checkFileExt = function (tgt) {
        try {
            denyExt = denyExt.split(',');

            for (i = 0; i < denyExt.length; i++) {
                if ($.getFileExt(tgt) == denyExt[i]) {
                    return false;
                }
            }
            return true;
        } catch (e) {
            $.clearMemory(tgt);
        } finally {
            $.clearMemory(tgt);
        }
    };

    /**************************************************
    로그를 찍음
    $.log('Test');
    **************************************************/
    $.log = function (msg) {
        try {
            //var msg = msg || 'log';
            //위에구문 주석처리함(2015-04-10);
            if (window.console) {
                console.log(msg);
            } else if (window.opera) {//opera
                window.opera.postError(msg);
            } else {
                console.log(msg);
            }
        } catch (e) {
            $.clearMemory(msg);
        } finally {
            $.clearMemory(msg);
        }
    }

    /**************************************************
    문자의 좌 공백 제거
    $('#txt_keycode').val($.regLTrimedString('      a   '));
    **************************************************/
    $.regLTrim = function (tgt) {
        return tgt.replace(REGSET.lTrim, '')
    };


    /**************************************************
    문자의 우 공백 제거
    $('#txt_keycode').val($.regRTrimedString('      a   '));
    **************************************************/
    $.regRTrim = function (tgt) {
        return tgt.replace(REGSET.rTrim, '')
    };


    /**************************************************
    숫자만인지 체크
    alert($.regOnlyNumFormat('123234'));
    **************************************************/
    $.regOnlyNum = function (tgt) {
        return $.regCheck(REGSET.onlyNum, tgt);
    };


    /**************************************************
    숫자만인지 체크(소수점포함)
    alert($.regOnlyNumFormat('1232.34.232'));
    **************************************************/
    $.regOnlyNumFormat = function (tgt) {
        return $.regCheck(REGSET.number, tgt.replace(/\./g, ""));
    };

    /**************************************************
    숫자에 3자리마다 , 를 찍어서 반환
    alert($.regNumFormat('123234'));
    **************************************************/
    $.regNumFormat = function (tgt) {
        while ((REGSET.numFommat).test(tgt)) {
            tgt = tgt.replace((REGSET.numFommat), '$1,$2');
        }
        return tgt;
    };

    /**************************************************
    핸드폰번호, 전화번호 체크
    alert($.regHandPhoneNum('01062639255'));
    **************************************************/
    $.regPhoneNum = function (tgt) {
        return $.regCheck(REGSET.isPhoneNum, tgt);
    };

    /**************************************************
    패스워드 체크
    alert($.regPassword('11225a'));
    **************************************************/
    $.regPassword = function (tgt) {
        return $.regCheck(REGSET.password, tgt);
    };

    /**************************************************
    email 체크
    alert($.regEmail('5dfg5@naver.com'));
    **************************************************/
    $.regEmail = function (tgt) {
        return $.regCheck(REGSET.email, tgt);
    };

    /**************************************************
    영어인지 체크
    alert($.regIsEng('kwanghee'));
    **************************************************/
    $.regIsEng = function (tgt) {
        return $.regCheck(REGSET.isEng, tgt);
    };

    /**************************************************
    한글인지 체크
    alert($.regIsKor('광희'));
    **************************************************/
    $.regIsKor = function (tgt) {
        return $.regCheck(REGSET.isKor, tgt);
    };

    /**************************************************
    특수문자 체크
    alert($.regIsSpecial('ㅁㅁㅁ11'));
    **************************************************/
    $.regIsSpecial = function (tgt) {
        return $.regCheck(REGSET.isSpecial, tgt);
    };

    /**************************************************
    특수문자 찾기
    alert($.regfindSpeciall('ㅁㅁㅁ11'));
    **************************************************/
    $.regfindSpecial = function (tgt) {
        return $.regCheck(REGSET.findSpecial, tgt);
    };



    /***************** 패스워드 관련 *****************/
    //비밀번호 영문 및 특수문자포함여부
    $.pwdspCharFormat = function (tgt) {
        return $.regCheck(pwdcheck.spCharFormat, tgt);
    };

    //비밀번호 영문 및 특수문자포함여부 - 8자리이상
    $.pwdspCharFormatEight = function (tgt) {
        return $.regCheck(pwdcheck.spCharFormatEight, tgt);
    };

    //비밀번호 숫자포함여부
    $.pwdisNum = function (tgt) {
        return $.regCheck(pwdcheck.isNum, tgt);
    };

    //비밀번호 반복되는문자열 여부
    $.pwdreplayChar = function (tgt) {
        return $.regCheck(pwdcheck.replayChar, tgt);
    };

    //비밀번호 연속되는문자열 여부
    $.pwdorderChar = function (tgt) {
        return $.regCheck(pwdcheck.orderChar, tgt);
    };

    //금지어정규식 : <로 시작하며 문자
    $.banWordChar = function (tgt) {
        return $.regCheck(REGSET.isBanWord, tgt);
    };
    /*************************************************/



    /**************************************************
    쿼리스트링 전체가져오기
    alert($.getAllQueryString('http://search.naver.com/search.naver?where=nexearch&query=%EC%96%B4%EB%82%98%EB%8B%88%EB%A8%B8%EC%8A%A4&sm=top_lve&ie=utf8'));
    **************************************************/
    $.getAllQueryString = function (url) {
        return url.match(new RegExp('=.*', 'g'))[0].substr(1);
    };

    /**************************************************
    쿼리스트링에서 키로 값찾기
    **************************************************/
    $.getQuerystring = function (key, _default) {
        if (_default == null) _default = "";
        // 문자열을 넘기는 경우 toUpperCase 로 인해 영문이 모두 대문자로 변경 후 반환되어 수정
        if (key) {
            key = key;
            key = key.replace(/[\[]/, "\\\[").replace(/[\]]/, "\\\]");
            var regex = new RegExp("[\\?&]" + key + "=([^&#]*)");
            var qs = regex.exec(window.location.href);
            if (qs == null)
                return _default;
            else
                return qs[1];
        }
    };

    /**************************************************
    사용자의 IP를 얻어냄
    $.getClientIP(callback);
    **************************************************/
    $.getClientIP = function (callback) {
        $.getJSON("http://smart-ip.net/geoip-json?callback=?", callback);
    }


    /**************************************************
    마우스 오른쪽버튼을 막음 $(this)는 document
    $.setPreventMouse();
    **************************************************/
    $.setPreventMouse = function () {
        $(document).on("contextmenu", function (e) {
            return false;
        });
    }



    /**************************************************
    컨텐츠 load
    $("#contents").custLoad('/Main/MainContentsByReal', params, ncGetList, true);
    **************************************************/
    $.fn.custLoad = function (url, params, complete, isShow, isValidate) {
        if (isShow)
            $.showLoading(true);

        var tgt = this;

        var chkStrRtn = true;
        var chkStrRtn2 = true;

        if (chkStrRtn && chkStrRtn2) {
            tgt.load(url, params, function (a, b, c) {
                try {
                    if (b == 'success') {//추가
                    } else {
                        alert(c.statusText || 'Error');
                        return;
                    }

                    if (typeof complete == 'function') {
                        complete(a, b, c);
                    }
                } catch (e) {
                    $.log("exception=" + e.toString());
                } finally {
                    if (isShow)
                        $.showLoading(false);
                }
            });
        } else {
            if (!chkStrRtn2)
                $.Alert("기호 '<' 뒤에는 숫자만 사용할 수 있습니다.");
            else
                $.Alert("사용할 수 없는 문자입니다.\r\n" + banStr);
        }
    };

    
    /**************************************************
    alert 창 스타일 적용
    $.Alert("만지면안됩니다.","경고",function(){
        this.close()
    });
    **************************************************/        
    $.Alert = function (message, title, callback) {
        $.alerts.alert(message, title, callback);
    }    

    /**************************************************
    Confirm 창 스타일 적용
    $.Confirm('만져보시겠습니까?','Confirm', function (result) {
                if (result) {                            
                    $.ajax({
                        type: "POST",
                        async: false,
                        data: params,
                        url: '/test/test',
                        error: function (r) {
                            alert('error');
                        },
                        success: function (msg) {
                            $.ncAlert(msg);
                        }
                    });
                }
            });
    **************************************************/  
    $.Confirm = function (message, title , callback) {
        $.alerts.confirm(message, title, callback);
    };


    $.alerts = {       
        verticalOffset: -75,     
        horizontalOffset: 0,     
        repositionOnResize: true,
        overlayOpacity: 0.3,     
        overlayColor: '#000',    
        draggable: true,      
        EnterButton: ' 확인 ',          
        okButton: ' 예 ',        
        cancelButton: ' 아니오 ',
        dialogClass: null,       


        alert: function (message, title, callback) {
            if (title == null) title = '안내';
            $.alerts._show(title, message, null, 'alert', function (result) {
                if (callback) callback(result);
                $.showLoading(false);
            });
        },

        confirm: function (message, title, callback) {
            if (title == null) title = 'Confirm';
            $.alerts._show(title, message, null, 'confirm', function (result) {
                if (callback) { callback(result); }
                $.showLoading(false);
            });
        },
        
        _show: function (title, msg, value, type, callback) {

            $.alerts._hide();
            $.alerts._overlay('show');

            $("BODY").append(
              '<div id="popup_container">' +                
                '<div id="popup_content">' +
                '<img src="../../Content/Images/alert.png">' + 
                '<div id="popup_message"></div>' +
                '</div>' +
              '</div>');

            if ($.alerts.dialogClass) $("#popup_container").addClass($.alerts.dialogClass);

            // IE6 Fix
            var pos = ($.browser.msie && parseInt($.browser.version) <= 6) ? 'absolute' : 'fixed';

            $("#popup_container").css({
                position: pos,
                zIndex: 99999,
                padding: 0,
                margin: 0
            });

            $("#popup_title").text(title);
            $("#popup_content").addClass(type);
            $("#popup_message").text(msg);
            $("#popup_message").html($("#popup_message").text().replace(/\n/g, '<br />'));

            $("#popup_container").css({
                minWidth: $("#popup_container").outerWidth() + 10,
                maxWidth: $("#popup_container").outerWidth() + 10
            });

            $.alerts._reposition();

            switch (type) {
                case 'alert':
                    $("#popup_message").after('<div id="popup_panel"><a id="popup_ok" href="#" class="primary">확인</a></div>');
                    $("#popup_ok").click(function () {
                        $.alerts._hide();
                        callback(true);
                    });
                    $("#popup_ok").focus().keypress(function (e) {
                        if (e.keyCode == 13 || e.keyCode == 27) $("#popup_ok").trigger('click');
                    });
                    break;
                case 'confirm':
                    $("#popup_message").after('<div id="popup_panel"><a id="popup_ok" href="#" class="primary">확인</a><a id="popup_cancel" href="#" class="">취소</a></div>');
                    $("#popup_ok").click(function () {
                        $.alerts._hide();
                        if (callback) callback(true);
                    });
                    $("#popup_cancel").click(function () {
                        $.alerts._hide();
                        if (callback) callback(false);
                    });
                    $("#popup_ok").focus();
                    $("#popup_ok, #popup_cancel").keypress(function (e) {
                        if (e.keyCode == 13) $("#popup_ok").trigger('click');
                        if (e.keyCode == 27) $("#popup_cancel").trigger('click');
                    });
                    break;
            }
        },

        _hide: function () {
            $("#popup_container").remove();
            $.alerts._overlay('hide');
            //$.alerts._maintainPosition(false);
        },

        _overlay: function (status) {
            var h = $(document).height();            
            var w = $(document).width();
            switch (status) {
                case 'show':
                    $.alerts._overlay('hide');
                    $("BODY").append('<div id="popup_overlay"></div>');
                    $("#popup_overlay").css("min-width",w);
                    $("#popup_overlay").css("min-height",h);
                    $("#popup_overlay").css({
                        position: 'absolute',
                        zIndex: 99998,
                        top: '0px',
                        left: '0px',
                        width: '100%',
                        height: h,
                        background: $.alerts.overlayColor,
                        opacity: $.alerts.overlayOpacity
                    });
                    break;
                case 'hide':
                    $("#popup_overlay").remove();
                    break;
            }
        },

        _reposition: function () {
            var top = (($(window).height() / 2) - ($("#popup_container").outerHeight() / 2)) + $.alerts.verticalOffset;
            var left = (($(window).width() / 2) - ($("#popup_container").outerWidth() / 2)) + $.alerts.horizontalOffset;
            if (top < 0) top = 0;
            if (left < 0) left = 0;

            // IE6 fix
            if ($.browser.msie && parseInt($.browser.version) <= 6) top = top + $(window).scrollTop();

            $("#popup_container").css({
                top: top + 'px',
                left: left + 'px'
            });
            $("#popup_overlay").height(window.innerHeight);
        },

    };

    /**************************************************
    Ajax 호출 - 기본

    var userSettings = {
        url: "/CheckupManage/CheckupConfirmStep3",
        async: true,
        data: {year : _year},
        showLoading : false,
        callback: function (r) {
            $("#Popup").html(r);
            $('body').css('overflow', 'hidden');
        },
        callerror: function () {
            alert("작업중 오류가 발생하였습니다. 문의 바랍니다.");
        }
    };
    $.custAjax(userSettings);
    **************************************************/
    $.custAjax = function (userSettings) {
        var settings = $.extend({
            async: false,
            cache: false,
            type: 'POST',
            url: null,
            data: null,
            callback: null,
            callerror: null,
            showLoading : false
        }, userSettings || {});

        if (settings.url) {
            $.ajax({
                async: settings.async,
                type: settings.type,
                url: settings.url,
                data: settings.data,
                beforeSend: function () {
                    $.showLoading(settings.showLoading);    
                },
                success: function (r) {
                    if (!r.status) {
                        if ($.getType(settings.callback) == 'function') {
                            settings.callback(r);
                        }
                    }
                },
                error: function (r) {
                    if (settings.callerror) {
                        if ($.getType(settings.callback) == 'function') {
                            settings.callerror(r);
                        }
                    } 
                    $.showLoading(false);
                }   
            });            
        }
    };

    /**************************************************
    Ajax 호출   - Params가 Json 형태일 경우 사용

    var userSettings = {
        url: "/CheckupManage/CheckupConfirmStep2TabPartialView",
        data: JSON.stringify({ _param: data }),
        contentType: "application/json",
        callback: function (r) {
            $("#HB_tabstrip").remove();
            $(".dev-CheckupConfirmStep2TabPartialView").append(r);
        },
        callerror: function () {
            alert("작업중 오류가 발생하였습니다. 문의 바랍니다.");
        }
    };
    $.custAjaxJson(userSettings);
    **************************************************/
    $.custAjaxJson = function (userSettings) {
        var settings = $.extend({
            async: false,
            cache: false,
            type: 'POST',
            data: null,
            url: null,
            callback: null,
            callerror: null,
            contentType: "application/json"
        }, userSettings || {});

        if (settings.url) {
            $.ajax({
                async: settings.async,
                cache: settings.cache,
                contentType: settings.contentType,
                type: settings.type,
                url: settings.url,
                data: settings.data,
                beforeSend: function () {
                    $.showLoading(true);
                },
                success: function (r) {
                    if (!r.status) {
                        if ($.getType(settings.callback) == 'function') {
                            settings.callback(r);
                        }
                    }
                },
                error: function (r) {
                    if (settings.callerror) {
                        if ($.getType(settings.callback) == 'function') {
                            settings.callerror(r);
                        }
                    } 
                    $.showLoading(false);
                }          
            });
        }
    };
    

    /**************************************************
    로딩창 보이기 안보기
    $.showLoading(false);
    **************************************************/
    $.showLoading = function (show, tgtId) {
        if (show) {
            var html = '<img src="/Content/Images/common/etc/loader.gif" alt="loading" class="img_loading" /><div class="modal_bg"></div>';
            if (tgtId) {
                $(tgtId).append(html);
            }
            else {
                $('body').append(html);
            }
        } else {
            var $modalBg = $('.modal_bg');
            $modalBg.fadeOut(200, function () {
                $modalBg.remove();
            });
            $img = $('.img_loading');
            $img.fadeOut(200, function () {
                $img.remove();
            });
        }
    };

    /**************************************************
    팝업창 띄우기
    var popSettings = {
        url: '/Test/Test',
        isFull: true,
        name: 'Test_PopName'
    };
    $.PopupOpen(popSettings);
    **************************************************/
    $.PopupOpen = function (userSettings) {
        if (userSettings.height >= screen.availHeight)
            userSettings.isFull = true;

        var settings = $.extend({
            url: '',
            name: '',
            params: {},
            isFull: false,
            width: 950,
            height: 650
        }, userSettings || {});

        var left = parseInt((screen.availWidth / 2) - (settings.width / 2));
        var top = parseInt((screen.availHeight / 2) - (settings.height / 2)) - 25;
        if (!settings.url)
            alert('url은 필수 파라메터입니다.');

        settings.params.isFull = settings.isFull;
        var newUrl = settings.url + '?' + $.param(settings.params);
        if (settings.isFull) {
        	var obj = window.open(newUrl, settings.name, "left=0, top=0, width=" + (window.screen.availWidth - 10) + ", height=" + (window.screen.availHeight - 65) + ",resizable=1"); // fullscreen=yes IE에서만 지원(최소, 닫기 버튼이 없이 뜬다고함)
        } else {
        	var obj = window.open(newUrl, settings.name, "width=" + settings.width + ",height=" + settings.height + ",left=" + left + ",top=" + top + ",screenX=" + left + ",screenY=" + top + ",scrollbars=1,resizable=1");
        }        
    };

    /**************************************************
    현재 날짜오기 시분초
    $.getNowDay();
    **************************************************/
    $.getNowDay = function () {
        var date = new Date();
        return $.formatDate(date);
    };

    /**************************************************
    오늘기준 시간(일)
    alert($.getHourSet("2012-12-12 00:00");
    **************************************************/
    $.getHourSet = function (sDate) {
        var yy = parseInt(sDate.substr(0, 4));
        var mm = parseInt(sDate.substr(5, 2));
        var dd = parseInt(sDate.substr(8, 2));
        var hh = parseInt(sDate.substr(11, 2));
        var hourset = new Array();
        for (var i = 0; i < 24; i++) {//다시
            var hour = new Date(yy, mm - 1, dd + 1, hh - i).getHours();
            hourset.push((hour < 10) ? "0" + hour : hour);
        }
        return hourset;
    }

    /**************************************************
    오늘기준 일(주)
    alert($.getWeekdaySet("2012-12-12 00:00");
    **************************************************/
    $.getWeekdaySet = function (sDate) {
        var yy = parseInt(sDate.substr(0, 4));
        var mm = parseInt(sDate.substr(5, 2));
        var dd = parseInt(sDate.substr(8, 2));
        var d = new Date(yy, mm - 1, dd); //현재일
        var d_1 = new Date(yy, mm - 1, dd + 1);
        var d_2 = new Date(yy, mm - 1, dd + 2);
        var d_3 = new Date(yy, mm - 1, dd + 3);
        var d_4 = new Date(yy, mm - 1, dd + 4);
        var d_5 = new Date(yy, mm - 1, dd + 5);
        var d_6 = new Date(yy, mm - 1, dd + 6);
        var weekday = new Array(7);
        var dayset = new Array();

        weekday[0] = "일";
        weekday[1] = "월";
        weekday[2] = "화";
        weekday[3] = "수";
        weekday[4] = "목";
        weekday[5] = "금";
        weekday[6] = "토";

        dayset.push(weekday[d.getDay()]);
        dayset.push(weekday[d_1.getDay()]);
        dayset.push(weekday[d_2.getDay()]);
        dayset.push(weekday[d_3.getDay()]);
        dayset.push(weekday[d_4.getDay()]);
        dayset.push(weekday[d_5.getDay()]);
        dayset.push(weekday[d_6.getDay()]);

        return dayset;
    } //오늘기준 일주일 뽑기

    
    /**************************************************
    오늘기준 일(년)
    alert($.getYearSet("2012-12-12 00:00");
    **************************************************/
    $.getYearSet = function (sDate) {
        var yy = parseInt(sDate.substr(0, 4));
        var mm = parseInt(sDate.substr(5, 2));
        var dd = parseInt(sDate.substr(8, 2));
        var monthset = new Array();
        for (var i = 0; i < 12; i++) {//
            var month = new Date(yy, mm - i).getMonth();
            if (month == 0) {
                month = 12;
            }
            monthset.push((month < 10) ? "0" + month : month);
        }
        return monthset;
    }


    /**************************************************
    오늘기준 일(월)
    alert($.getMonthSet("2012-12-12 00:00");
    **************************************************/
    $.getMonthSet = function (sDate) {
        //var day = new Date(2012, 12, 12).getDate();
        var yy = parseInt(sDate.substr(0, 4));
        var mm = parseInt(sDate.substr(5, 2));
        var dd = parseInt(sDate.substr(8, 2));
        var dayset = new Array();
        for (var i = 0; i < 30; i++) {//
            var day = new Date(yy, mm - 1, (dd - i)).getDate() + 1;
            dayset.push((day < 10) ? "0" + day : day);
        }
        return dayset;
    }


    /**************************************************
    현재시간
    **************************************************/
    $.getNow = function () {
        var date = new Date();
        date.setDate(date.getDate());
        return $.formatDate(date);
    }


    /**************************************************
    Hash 관련 함수 목록 - 시작
    **************************************************/
    function formatHash(hash) {
        if (!hash)
            hash = '#';
        else if (hash.charAt(0) != '#')
            hash = '#' + hash;

        return hash;
    }

    $.fn.extend({
        hashchange: function (callback) { return this.bind('hashchange', callback) },
        openOnClick: function (href) {
            if (href === undefined || href.length == 0)
                href = '#';
            return this.click(function (ev) {
                if (href && href.charAt(0) == '#') {
                    // execute load in separate call stack
                    window.setTimeout(function () { $.History.add(href) }, 0);
                }
                else {
                    window.location(href);
                }
                ev.stopPropagation();
                return false;
            });
        }
    });

    function isHashchangeEventSupported() {
        var el = window;
        var eventName = 'onhashchange';
        var isSupported = (eventName in el);
        if (!isSupported) {
            try {
                el.setAttribute(eventName, 'return;');
                isSupported = typeof el[eventName] == 'function';
            } catch (e) { }
        }
        el = null;
        return isSupported;
    }

    $.support.hashchange = isHashchangeEventSupported();

    if ($.support.hashchange) {
        $.support.hashchange = true
        $.extend({
            History: {
                fireInitialChange: true,
                init: function () {
                    if ($.History.fireInitialChange)
                        $.event.trigger('hashchange');
                },

                add: function (hash) {
                    location.hash = formatHash(hash);
                },

                replace: function (hash) {
                    var path = location.href.split('#')[0] + formatHash(hash);
                    location.replace(path);
                }
            }
        });
        return;
    }

    var curHash;
    var iframe;

    $.extend({
        History: {
            fireInitialChange: true,
            init: function () {
                curHash = location.hash;

                if ($.browser.msie) {
                    if (curHash == '')
                        curHash = '#';
                    // add hidden iframe for IE
                    iframe = $('<iframe />').hide().get(0);
                    $('body').prepend(iframe);
                    updateIEFrame(location.hash);
                    setInterval(checkHashIE, 100);
                }
                else if (!$.browser.rhino)
                    setInterval(checkHash, 100);

                if ($.History.fireInitialChange)
                    $.event.trigger('hashchange');
            },

            add: function (hash) {
                if (curHash === undefined)
                    return;

                location.hash = formatHash(hash);
            },

            replace: function (hash) {
                var path = location.href.split('#')[0] + formatHash(hash);
                location.replace(path);
            }
        }
    });

    $(window).unload(function () { iframe = null });

    function checkHash() {
        var hash = location.hash;
        if (hash != curHash) {
            curHash = hash;
            $.event.trigger('hashchange');
        }
    }

    function checkHashIE() {
        var hash = location.hash;
        if (hash != curHash) {
            updateIEFrame(hash);
            curHash = hash;
            $.event.trigger('hashchange');
            return
        }

        var idoc = iframe.contentDocument || iframe.contentWindow.document;
        var hash = idoc.location.hash;
        if (hash == '')
            hash = '#';

        if (hash != curHash) {
            if (location.hash != hash)
                location.hash = hash;
            curHash = hash;
            $.event.trigger('hashchange');
        }
    }

    function updateIEFrame(hash) {
        if (hash == '#')
            hash = '';
        var idoc = iframe.contentDocument || iframe.contentWindow.document;
        idoc.open();
        idoc.close();
        if (idoc.location.hash != hash)
            idoc.location.hash = hash;
    }
    /**************************************************
    Hash 관련 함수 목록 - 종료
    **************************************************/



})(jQuery);
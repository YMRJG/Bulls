
$(document).ready(function () {
    
	$(document)[0].oncontextmenu = function () { return false; }

    
	$(document).mousedown(function (e) {
       
	if (e.button == 2) {
            $.Alert("마우스 오른쪽 버튼은 사용하실 수 없습니다!");
 
			return true;
        
				}
        
			return true;
    
				});

	});


function SearchPostNumberPopup_NonSplittPostNumber(Post1, Address1) {
    
				window.open('/Common/SearchPostNumberPopup?prmPost=' + Post1 + '&prmAddress1=' + Address1, 'postpopup', 'toolboar=no. location=no, directories=no, status=no, menubar=no, scrollbars=yes,resizable=yes
			, width=600, height=800, resizeable=no');
}
function PostSet(data, Post1, Address1) {
    document.getElementById(Post1).value = data.ZipCode;

    if (data.AddressType == 'J') 
			{
        document.getElementById(Address1).value = data.JiBunAddress;
    }
    
				else if (data.AddressType == 'R') {
        document.getElementById(Address1).value = data.RoadAddress;
    }
    
				else {
        document.getElementById(Address1).value = '';
    }
}

function fnEmptyCheck(id, message, kendo) {
    var txtVal = $("#" + id);
    if (!txtVal.val()) {
        $.Alert(message);
        if (kendo) {
            txtVal.data(kendo).input.focus();
        } else {
            txtVal.focus();
        }
        return true;
    }
    return false;
};
		

ko.bindingHandlers.readonly = {
    update: function (element, valueAccessor) {
        if (valueAccessor()) {
            $(element).attr("readonly", "readonly");

		$(element).addClass("disabled");
        } else {
            $(element).removeAttr("readonly");
            $(element).removeClass("disabled");
        }
    }
};
		

//@(Html.Kendo().DatePicker()
//.Name("FromDate")
//.Events(e => e.Change("ChangStDt"))
//.HtmlAttributes(new { RangeDate = "dpEdDate" })

function ChangStDt(e) {
    var endPicker = $("#" + this.element.attr("rangedate")).data("kendoDatePicker"),
        startDate = this.value();

    
    if (startDate) {
        startDate = new Date(startDate);
        startDate.setDate(startDate.getDate() + 1);        
        endPicker.min(startDate);
    }
}

function ChangEdDt() {
    var startPicker = $("#" + this.element.attr("rangedate")).data("kendoDatePicker"),
        endDate = this.value();

    if (endDate) {
        endDate = new Date(endDate);
        endDate.setDate(endDate.getDate() - 1);
        startPicker.max(endDate);
    }
}

function ResetRadioCheck(name) {
    if ($("input[name=" + name + "]").length > 0) {
        $("input[name=" + name + "]").not(":first").prop("checked", false)
        $("input[name=" + name + "]:first").prop("checked", true);
    }
}

//
//    에러 코드를 나타내는 숫자입니다.
//    (1)권한 없음(permission denied),
//    (2) 위치확인 불가(position unavailable),
//    (3) 시간초과(timeout) 중에 하나의 값이 됩니다.
//
function getLocation() {
    sessionStorage.getLocation = true;
    if (navigator.geolocation) { // GPS를 지원하면
        navigator.geolocation.getCurrentPosition(function (position) {
            sessionStorage.locationX = position.coords.longitude
            sessionStorage.locationY = position.coords.latitude

        }, function (error) {
            console.error(error);
            switch (error.code) {
                case 1:
                    $.Alert("위치를 가져오는 권한이 없습니다.")
                    break;
                default:
                    $.Alert("위치를 찾을 수 없습니다. code : " + error.code)
                    break;
            }
            console.log(error);
        }, {
            enableHighAccuracy: false,
            maximumAge: 0,
            timeout: Infinity
        });
    } else {
        $.Alert('GPS를 지원하지 않습니다');
    }
}

$.fn.AddActive = function () {
    $(this).addClass("active");
};

$.fn.RemoveActive = function () {
    $(this).removeClass("active");
};

$.fn.extend({
    // 검색조건 및 기타 체크박스 자동화 스크립트
    checkboxFunction: function () {
        var ckb = $(this).find("input[type='checkbox']");

        ckb.filter(":first-child").each(function () {
            var name = $(this).prop('name');

            ckb.filter("[name=" + name + "]:not(:first)").on("click", function () {
                var h = ckb.filter("[name=" + name + "]:first");
                var d = ckb.filter("[name=" + name + "]:not(:first)");
                var d_ok = ckb.filter("[name=" + name + "]:not(:first):checked");

                if (d.length == d_ok.length) {
                    h.prop("checked", true);
                    d.prop("checked", false);
                }
                else if (d_ok.length == 0) {
                    h.prop("checked", true);
                }
                else if (d_ok.length > 0 && h.is(":checked"))
                    h.prop("checked", false);
            });

            ckb.filter("[name=" + name + "]:first").on("click", function () {
                var h = ckb.filter("[name=" + name + "]:first");
                var d = ckb.filter("[name=" + name + "]:not(:first)");
                var d_ok = ckb.filter("[name=" + name + "]:not(:first):checked");

                if (d_ok.length == 0) h.prop("checked", true);

                d_ok.prop("checked", false);
            });
        });

    },

    // 그리드 체크박스 자동화 스크립트
    // 전체체크 체크박스 필수 클래스 : header-checkbox
    // 각 행의 체크박스 필수 클래스 : row-checkbox
    // 해당 클래스는 퍼블리셔가 제작 해 줄때 있던 클래스임 
    // ( 혹시 변경이 되면 타 클래스로 수정해야됨. )
    gridCheckbox: function () {

        var $grid = $(this);

        $grid.on('click', '.row-checkbox', function () {
            var ischecked = $(this).is(':checked');

            if (!ischecked && $(".header-checkbox").is(':checked')) {
                $(".header-checkbox").prop("checked", "");
            }

            if ($grid.find('.row-checkbox').length == $grid.find('.row-checkbox:checked').length && !$(".header-checkbox").is(':checked')) {
                $(".header-checkbox").prop("checked", "checked");
            }
        });

        $grid.on('click', '.header-checkbox', function () {
            var ischecked = $(this).is(':checked');

            if (ischecked) {
                $grid.find('.row-checkbox').not(':checked').prop('checked', 'checked');
            } else {
                $grid.find('.row-checkbox:checked').prop('checked', '');
            }
        });
    }
});


function PasswordValidateFnc(options) {

    options = options || {
        txt1ID: "",
        txt2ID: ""
    };

}


// fileType은 배열로 원하는 형식을 같이 넣어서 사용가능.
// Custom, All, Image, Doc, Video, Zip, Pdf -> Custom 을 선택할 경우, customFileType 배열에 .jpg 형식으로 원하는 확장자를 넣어줘야함.(소문자)
function hbUploadFunction(options) {

    // 옵션
    options = $.extend({
        idName: null,
        limitNum: 5,
        limitFileSize: 10,
        fileType: ["All"],
        thisName: "",
        customFileType: []
    }, options || {});

    var obj =
    {
        options: options,
        uploaderNum: 1,

        init: function (name) {
            options.Name = name;
        },

        addUploader: function () {

            var guideMsg = $("#" + options.idName);

            var div = $("<div class=\"hbm-file-upload mt5\">");
            var p = $("<p class=\"files\">").append("<span />");
            var label = $("<label for=\"file" + obj.uploaderNum + "\">");
            var txt = "첨부파일";
            var file = $("<input type=\"file\" onchange=\"" + obj.options.thisName + ".change(this)\" name value id=\"file" + obj.uploaderNum + "\">");
            var del = $("<label class=\"deleteBtn\" style=\"display:none;\" onclick=\"" + obj.options.thisName + ".destroy(this)\"><img class=\"deleteBtn\" src=\"/Content/Images/remove_new.png\"></label>");

            div.append(p.append(del)).append(label.append(txt).append(file));
            guideMsg.before(div);   // 새로운 업로더는 가이드 문구 위에 들어간다.

            obj.uploaderNum++;

        },

        change: function (fis) {
            console.log($(fis));
            var str = fis.value;

            if (str == "") return;

            var filename = fis.value.substring(str.lastIndexOf("\\") + 1);

            if (!this.validate(str, $(fis)[0].files[0])) {
                $(fis).val("");
            } else {
                $(fis).parent().siblings("p.files").find("span").text(filename);
                $(fis).parent("label").hide();
                $(fis).parent().siblings("p.files").find("label.deleteBtn").show();

                if ($(".hbm-file-upload").length < obj.options.limitNum) {
                    obj.addUploader();
                }
            }
        },

        destroy: function (fis) {
            $(fis).closest("div.hbm-file-upload").remove();

            if ($(".hbm-file-upload input[type=file]").filter(function () { return this.value; }).length == obj.options.limitNum - 1) {
                obj.addUploader();
            }
        },

        validate: function (path, file) {

            var filterExt = [];

            if (options.fileType.indexOf("Custom") > -1) {
                filterExt = options.customFileType;
            }
            else if (options.fileType.indexOf("All") > -1) {
                filterExt.push(".jpg", ".jpeg", ".gif", ".png", ".zip", ".doc", ".docx", ".hwp", ".pdf", ".xlsx", ".xls", ".ppt", ".pptx");
            } else {
                if (options.fileType.indexOf("Image") > -1) {
                    filterExt.push(".jpg", ".jpeg", ".gif", ".png");
                }
                if (options.fileType.indexOf("Doc") > -1) {
                    filterExt.push(".doc", ".docx", ".hwp", ".pdf", ".xlsx", ".xls", ".ppt", ".pptx");
                }
                if (options.fileType.indexOf("Video") > -1) {
                    filterExt.push(".mp4", ".avi", ".mpeg", ".mkv", ".mov");
                }
                if (options.fileType.indexOf("Zip") > -1) {
                    filterExt.push(".zip");
                }
                if (options.fileType.indexOf("Doc") == -1 && options.fileType.indexOf("Pdf") > -1) {
                    filterExt.push(".pdf");     // Doc가 있으면 이미 추가 되있음.
                }
            }

            var ext = path.substring(path.lastIndexOf('.')).toLowerCase();

            if (filterExt.indexOf(ext) == -1) {
                $.Alert("업로드 할 수 없는 파일 형식 입니다.");
                return false;
            }

            if (file.size / 1024 / 1024 > options.limitFileSize) {
                $.Alert("첨부파일 용량은 " + options.limitFileSize + "Mb 를 넘을 수 없습니다.");
                return false;
            }
            console.log(file.name);
            console.log($(".hbm-file-upload input[type=file]").filter(function () { return this.value; }).filter(function () { return this.files[0].name == file.name; }));
            if ($(".hbm-file-upload input[type=file]").filter(function () { return this.value; }).filter(function () { return this.files[0].name == file.name; }).length > 1) {
                $.Alert("동일한 파일명이 존재합니다.");
                return false;
            }

            return true;
        }
    }

    return obj;
}

// 메인에 좌측 캐쉬/발송가능 SMS 갱신 Function
function hbCashPartialReload() {
    $.ajax({
        url: "/Main/CashPanel",
        type: 'POST',
        async: false,
        cache: false,
        success: function (result) {
            $('.cash-sms').remove();
            $('#main_separator').after(result);
        }
    });
}
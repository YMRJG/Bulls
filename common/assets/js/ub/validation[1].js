$(document).ready(function () {
    ko.extenders.required = function (target, msg) {
        target.hasError = ko.observable();
        target.validationMessage = ko.observable();

        function validate(newValue) {
            target.hasError(newValue ? false : true);
            target.validationMessage(newValue ? "" : msg || "해당 빈칸을 입력해 주세요.");
        }

        validate(target());
        target.subscribe(validate);

        return target;
    };
});

/*
* 이메일 주소 체크
* parameter : txtEmail (String)
*/
function checkEmail(txtEmail) {
    var filter = /^([a-zA-Z0-9_\.\-])+\@(([a-zA-Z0-9\-])+\.)+([a-zA-Z0-9]{2,4})+$/;
    if (!filter.test(txtEmail)) {
        return false;
    }
    return true;
}

/*
* 비밀번호 확인
*/
function fnCheckPassWord(ObjUserID, ObjUserPassWord) {
    var vObj = ObjUserPassWord;

    if (vObj.length < 8) {
        $.Alert("비밀번호는 최소 8자 이상으로 입력해야 합니다.");
        return false;
    }

    for (var i = 0; i < vObj.length; i++) {
        if (vObj.charAt(i) == " ") {
            $.Alert("허용되지 않는 문자(공백)를 입력 하셨습니다.");
            return false;
        }
    }

    //특수문자 모두 입력가능하도록 변경
    //영문 + 특수문자 + 숫자 정규식
    var check = /^(?=.*[a-zA-Z])(?=.*[^a-zA-Z0-9])(?=.*[0-9]).{8,100}$/;
    if (!check.test(vObj)) {
        $.Alert("비밀번호는 영문, 숫자, 특수문자를 혼합하여야 합니다.");
        return false;
    }

    var cnt = 0, cnt2 = 1, cnt3 = 1;
    var temp = "";
    for (i = 0; i < vObj.length; i++) {
        temp_vObj1 = vObj.charAt(i);
        next_vObj = (parseInt(temp_vObj1.charCodeAt(0))) + 1;
        temp_p = vObj.charAt(i + 1);
        temp_vObj2 = (parseInt(temp_p.charCodeAt(0)));
        if (temp_vObj2 == next_vObj) {
            cnt2 = cnt2 + 1;
        } else {
            cnt2 = 1;
        }

        if (temp_vObj1 == temp_p) {
            cnt3 = cnt3 + 1;
        } else {
            cnt3 = 1;
        }

        if (cnt2 > 3) break;
        if (cnt3 > 3) break;
    }

    if (cnt2 > 3) {
        $.Alert("비밀번호는 연속된 문자나 순차적인 숫자를 4개이상 사용해서는 안됩니다.");
        return false;
    }

    if (cnt3 > 3) {
        $.Alert("비밀번호는 반복된(연속된) 문자/숫자를 4개이상 사용해서는 안됩니다.");
        return false;
    }

    if (ObjUserID.indexOf(ObjUserPassWord) > -1) {
        $.Alert("비밀번호에 아이디를 사용할 수 없습니다.");
        return false;
    }

    return true;
}

/**
* "yyyy-MM-dd" 형태의 날짜 형식 체크
* parameter time: "String
* 리턴형식은 true, false
*/
function isValidDate(date) {
    var matches = /^(\d{4})[-\/](\d{2})[-\/](\d{2})$/.exec(date);
    if (matches == null) return false;
    var y = matches[1];
    var m = matches[2] - 1;
    var d = matches[3];
    var composedDate = new Date(y, m, d);
    if (composedDate.getDate() == d * 1 && composedDate.getMonth() == m * 1 && composedDate.getFullYear() == y * 1)
        return true;
    else
        return false;
}

/**
* "yymmdd-성별" 형태의 날짜 형식 체크(ex. 820723-1)
* parameter time: "String
* 리턴형식은 true, false
*/
function CheckRegNum(RegNumberValue) {
    if (RegNumberValue.length == 8) {
        var regular = new RegExp("\\d{6}[-]\\d{1}");

        if (regular.test(RegNumberValue) == false) {
            return false;
        }

        var Year;
        var Sex = RegNumberValue.substring(7, 8);

        if (Sex == 3 || Sex == 4 || Sex == 7 || Sex == 8) {
            Year = "20" + RegNumberValue.substring(0, 6);
        }
        else if (Sex == 1 || Sex == 2 || Sex == 5 || Sex == 6) {
            Year = "19" + RegNumberValue.substring(0, 6);
        }
        else {
            return false;
        }

        var FullYear = Year.substring(0, 4) + "-" + Year.substring(4, 6) + "-" + Year.substring(6, 8)

        if (isValidDate(FullYear)) {
            return true;
        }
        else {
            return false;
        }
    }
    else {
        return false;
    }
    return true;
}

function fnCheckMobileNumber(number) {
    var rgEx = /[01](0|1|6|7|8|9)[-](\d{4}|\d{3})[-]\d{4}$/g;
    var rgEx2 = /^\d{11}$/;
    if (!rgEx.test(number) && !rgEx2.test(number)) {
        $.Alert("휴대폰 번호를 정확하게 입력해주세요.");
        return false;
    }
    return true;
}

function fnCheckMobileNumber_noMessage(number) {
    var rgEx = /[01](0|1|6|7|8|9)[-](\d{4}|\d{3})[-]\d{4}$/g;
    var rgEx2 = /^\d{11}$/;
    if (!rgEx.test(number) && !rgEx2.test(number)) {
        return false;
    }
    return true;
}

function fnCheckMobileNumber_noHyphen(number) {
    var rgEx = /^((01[1|6|7|8|9])[1-9]+[0-9]{6,7})|(010[1-9][0-9]{6,7})$/;

    console.log(number);

    if (!rgEx.test(number)) {
        return false;
    }
    return true;
}

function fnCheckPhoneNumber(number) {
    var regExp4 = /[0](2|51|52|53|54|55|31|32|33|61|62|63|64|41|42|43|50|70|80)[-](\d{4}|\d{3})[-]\d{4}$/g;
    if (!regExp4.test(number)) {
        $.Alert("전화번호를 정확하게 입력해 주세요!");
        return false;
    }
    return true;
}

function fnCheckPhoneNumber_noMessage(number) {
    var regExp4 = /[0](2|51|52|53|54|55|31|32|33|61|62|63|64|41|42|43|50|70|80)[-](\d{4}|\d{3})[-]\d{4}$/g;
    if (!regExp4.test(number)) {
        //alert("전화번호를 정확하게 입력해 주세요!");
        return false;
    }
    return true;
}

function fnCheckPhoneNumber_noHyphen(number) {
    var rgEx = /[0](2|51|52|53|54|55|31|32|33|61|62|63|64|41|42|43|50|70|80)+[0-9]{7,8}$/g;

    console.log(number);

    if (!rgEx.test(number)) {
        return false;
    }
    return true;
}


function fnCheckFaxNumber(number) {
    var regExp4 = /[0](2|51|52|53|54|55|31|32|33|61|62|63|64|41|42|43|50|70|80)[-](\d{4}|\d{3})[-]\d{4}$/g;
    if (!regExp4.test(number)) {
        $.Alert("팩스번호를 정확하게 입력해 주세요!");
        return false;
    }
    return true;
}

function fnCheckIDFormat(data) {
    var rgEx = /^[a-zA-Z0-9]{5,}$/;
    if (!rgEx.test(data)) {
        return false;
    }

    return true;
}

// 전화번호, 팩스번호 등 연락처 숫자와 '-' Check
function isContractNumberKey(evt) {
    var charCode = (evt.which) ? evt.which : event.keyCode;
    if (charCode != 46 && charCode > 31 && charCode != 45
            && (charCode < 48 || charCode > 57))
        return false;

    return true;
}

// 입력 검사 처리 
// selector : id, class 등 (현재 일반 input 만 가능)
// displayCallback: 화면 출력 처리 없으면 alert
function hbInputValidator(selector, displayCallback) {
    displayCallback = displayCallback || alert;

    var dummyFunc = function () {
        return true;
    }

    var $input = $(selector),
        value = $input.val(),
        required = $input.attr("required") != undefined,
        validateType = $input.data("validateType"),
        validateMessage = "올바른 형식이 아닙니다"
        validateFunc = dummyFunc;

    switch (validateType) {
        case "name":
            requiredMessage = "이름을 입력해주세요";
            break;

        case "email":
            requiredMessage = "이메일 주소를 입력해주세요";
            validateFunc = checkEmail;
            validateMessage = "올바른 이메일 주소를 입력해주세요";
            break;

        case "birth":
            requiredMessage = "생년월일을 입력해주세요";
            validateFunc = CheckRegNum;
            validateMessage = "810101-1 형식으로 입력해주세요";
            break;

        case "mobile":
            requiredMessage = "휴대폰번호를 입력해주세요";
            validateFunc = fnCheckMobileNumber;
            validateMessage = "";   // 체크 함수에서 alert 있음
            //validateMessage = "휴대폰 번호를 정확하게 입력해주세요!"
            break;

        case "phone":
            requiredMessage = "전화 번호를 입력해주세요";
            validateFunc = fnCheckPhoneNumber;
            validateMessage = "";    // 체크 함수에서 alert 있음
            //validateMessage = "올바른 전화 번호를 입력해주세요."
            break;

        default:
            var message = $input.data("requiredMessage");
            requiredMessage = message != "" ? message : $input.attr("name") + "은 필수 입니다";
            validateFunc = dummyFunc;
            break;

    }

    // required 가 있고 값이 빈경우 
    if (required && value == "") {
        displayCallback(requiredMessage);
        $input.focus();
        return false;
    }

    // validate 실패
    if (!validateFunc(value)) {
        if (validateMessage) {
            displayCallback(validateMessage);
        }
        $input.focus();
        return false;
    }

    return true;
}

function fnCheckLicenseNumber(data) {
    var rgEx = /^\d{3}[-]\d{2}[-]\d{5}$/;
    var rgEx2 = /^\d{10}$/;
    if (!rgEx.test(data) && !rgEx2.test(data)) {
        return false;
    }

    return true;
}

function fnCheckNumber(data) {
    var rgEx = /^[0-9]$/;
    if (!rgEx.test(data)) {
        return false;
    }

    return true;
}

// 숫자만 입력 가능 유효성 체크
function numKeyCheck(e) {
    var keyValue = e.keyCode;

    if (((keyValue >= 48) && (keyValue <= 57))) return true;
    else return false;
}

// 입력박스 length 제한 체크
function fnCutString(e, maxBytes) {
    var totalBytes = 0;
    var target = $(e).val();
    var strLen = 0;
    var newStr = '';

    for (i = 0; i < target.length; i++) {

        if (escape(target.charAt(i)).length > 4) {
            totalBytes += 2;    // 한글 2bytes
        }
        else {
            totalBytes += 1;    // 한글 제외한 나머지 1bytes
        }

        if (totalBytes <= maxBytes)
            strLen += 1;
    }

    if (totalBytes > maxBytes) {
        newStr = $(e).val().substr(target, strLen);
        $(e).val(newStr);
    }

    return;
}


function onlyNumber(event) {
    event = event || window.event;
    var keyID = (event.which) ? event.which : event.keyCode;
    if ((keyID >= 48 && keyID <= 57) || (keyID >= 96 && keyID <= 105) || keyID == 8 || keyID == 46 || keyID == 37 || keyID == 39)
        return;
    else
        return false;
}
function removeChar(event) {
    event = event || window.event;
    var keyID = (event.which) ? event.which : event.keyCode;
    if (keyID == 8 || keyID == 46 || keyID == 37 || keyID == 39)
        return;
    else
        event.target.value = event.target.value.replace(/[^0-9]/g, "");
}

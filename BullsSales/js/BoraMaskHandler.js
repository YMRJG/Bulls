function ValueController() {}

/* Regular Expression Pattern to take off the Mask*/
var date_exp = includeDateSeparator ? new RegExp("[^0-9" + DATE_SEPARATOR + "]", "ig") : new RegExp("[^0-9]", "ig");
ValueController.exclusivePattern = {
	float : /[^-0-9\.]/g,
	integer : /[^0-9]/g,
	//date : date_exp,
	date : /[^0-9]/g,
	registerNo : /[^0-9]/g,
	bizRegisterNo : /[^0-9]/g,
	zipNo : /[^0-9]/g
}
	
/* Regular Expression Pattern for none Mask Value*/
ValueController.validPattern = {
	float : /^[-+]?\d+(\.\d+)?$/,
	integer : /^[-+]?\d+$/,
	date : {
			yyyymmdd : /(((\d{4})(0[13578]|10|12)(0[1-9]|[12][0-9]|3[01]))|((\d{4})(0[469]|11)([0][1-9]|[12][0-9]|30))|((\d{4})(02)(0[1-9]|1[0-9]|2[0-8]))|(([02468][048]00)(02)(29))|(([13579][26]00)(02)(29))|(([0-9][0-9][0][48])(02)(29))|(([0-9][0-9][2468][048])(02)(29))|(([0-9][0-9][13579][26])(02)(29)))/,
			//yyyymmdd : new RegExp("(((\\d{4})" + DATE_SEPARATOR + "(0[13578]|10|12)" + DATE_SEPARATOR + "(0[1-9]|[12][0-9]|3[01]))|((\\d{4})" + DATE_SEPARATOR + "(0[469]|11)" + DATE_SEPARATOR + "([0][1-9]|[12][0-9]|30))|((\\d{4})" + DATE_SEPARATOR + "(02)" + DATE_SEPARATOR + "(0[1-9]|1[0-9]|2[0-8]))|(([02468][048]00)" + DATE_SEPARATOR + "(02)" + DATE_SEPARATOR + "(29))|(([13579][26]00)" + DATE_SEPARATOR + "(02)" + DATE_SEPARATOR + "(29))|(([0-9][0-9][0][48])" + DATE_SEPARATOR + "(02)" + DATE_SEPARATOR + "(29))|(([0-9][0-9][2468][048])" + DATE_SEPARATOR + "(02)" + DATE_SEPARATOR + "(29))|(([0-9][0-9][13579][26])" + DATE_SEPARATOR + "(02)" + DATE_SEPARATOR + "(29)))"),
			//yyyymm : new RegExp("([0-9]{4})" + DATE_SEPARATOR + "((0[1-9])|(1[0-2]))"),
			yyyymm : /([0-9]{4})((0[1-9])|(1[0-2]))/,
			yyyy : /[0-9]{4}/
		},
	registerNo : /(\d{6})-{0,1}(\d{7})/,
	bizRegisterNo : /(\d{3})-{0,1}(\d{2})-{0,1}(\d{5})/,
	zipNo : /(\d{3})-{0,1}(\d{3})/
}
ValueController.maskPattern = {
	float : null,
	integer : null,
	date : {
			yyyymmdd : new Array(new RegExp("([0-9]{4})" + DATE_SEPARATOR + "{0,1}([0-9]{2})" + DATE_SEPARATOR + "{0,1}([0-9]{2})"),"RegExp.$1 + DATE_SEPARATOR + RegExp.$2 + DATE_SEPARATOR + RegExp.$3"),
			yyyymm : new Array(new RegExp("([0-9]{4})" + DATE_SEPARATOR + "{0,1}([0-9]{2})"),"RegExp.$1 + DATE_SEPARATOR + RegExp.$2"),
			yyyy : new Array(new RegExp("([0-9]{4})"),"RegExp.$1")
		},
	registerNo : new Array(/(\d{6})-{0,1}(\d{7})/,"RegExp.$1 + \"-\" + RegExp.$2"),
	bizRegisterNo : new Array(/(\d{3})-{0,1}(\d{2})-{0,1}(\d{5})/,"RegExp.$1 + \"-\" + RegExp.$2 + \"-\" + RegExp.$3"),
	zipNo : new Array(/(\d{3})-{0,1}(\d{3})/,"RegExp.$1 + \"-\" + RegExp.$2")
}

ValueController.getNotFormattedValue = function(value, dataType) {
	if(dataType == "date") {
		var reg = this.exclusivePattern.date;
	} else if(dataType == "amount") {
		var reg = this.exclusivePattern.float;
	} else if(dataType == "number") {
		var reg = this.exclusivePattern.integer;
	} else if(dataType == "jumin") {
		var reg = this.exclusivePattern.registerNo;
	} else if(dataType == "biz_no") {
		var reg = this.exclusivePattern.bizRegisterNo;
	} else if(dataType == "zip_code") {
		var reg = this.exclusivePattern.zipNo;
	} else if(dataType == "textarea") {
		return value;
		
		var reg = /\x0d\x0a/ig;
		var replaceValue = value.replace(reg, "\\n");
		return replaceValue;			
		//return value;
	} else if(dataType == "htmleditor") {
		return value;
	} else {
		//2003-11-06 맨 앞의 space 못들어가게
		//return value;
		return BoraString.trim(value);
	}
	return value.replace(reg, "");
}
ValueController.getFormattedValue = function(value, dataType, additionalCondition) {
	if(dataType == "date") {
		var reg = null;
		if(additionalCondition == "yyyymmdd" || additionalCondition == "1") {
			reg = this.maskPattern.date.yyyymmdd;
		} else if(additionalCondition == "yyyymm" || additionalCondition == "2" ) {
			reg = this.maskPattern.date.yyyymm;
		} else {
			reg = this.maskPattern.date.yyyy;
		}
	} else if(dataType == "amount") {
		//return this.getFormattedValue(value, additionalCondition);
		return this.maskFloatValue(value, additionalCondition);
	} else if(dataType == "number") {
		return this.maskIntegerValue(value);
	} else if(dataType == "jumin") {
		var reg = this.maskPattern.registerNo;
	} else if(dataType == "biz_no") {
		var reg = this.maskPattern.bizRegisterNo;
	} else if(dataType == "zip_code") {
		var reg = this.maskPattern.zipNo;
	} else if(dataType == "textarea") {
		/*
		var reg = /\x0d\x0a/ig;
		var replaceValue = value.replace(reg, "\\n");
		return replaceValue;			
		*/
		return value;
	} else if(dataType == "htmleditor") {
		return value;
	} else {
		//2003-11-06 맨 앞의 space 못들어가게
		//return value;
		return BoraString.trim(value);
	}
	
	if(reg != null) {
		if(reg[0].test(value)) {
			return eval(reg[1]);
		} else return "";
	} else {
		return value;
	}
}
ValueController.getValueForPacket = function(value, dataType, additionalCondition) {
	var reg = null;
	if(dataType == "date") {
		if(includeDateSeparator) {
			return this.getFormattedValue(value, dataType, additionalCondition);
			//return value;
		} else {
			return this.getNotFormattedValue(value, dataType, additionalCondition);
		}
	} else if(dataType == "amount") {
		return this.getNotFormattedValue(value, dataType);
	} else if(dataType == "number") {
		return this.getNotFormattedValue(value, dataType);
	} else if(dataType == "jumin") {
		return value;
	} else if(dataType == "biz_no") {
		return value;
	} else if(dataType == "zip_code") {
		return value;
	} else if(dataType == "textarea") {
		
		return value;
		
		//reg = /\x0d\x0a/ig;
		//var replaceValue = value.replace(reg, "\\n");
		//return replaceValue;			
	} else if(dataType == "htmleditor") {
	} else {
		return value;
	}
}
ValueController.validateValue = function(value, dataType, additionalCondition) {
	if(dataType == "date") {
		var reg = null;
		if(additionalCondition == "yyyymmdd" || additionalCondition == "1") {
			reg = this.validPattern.date.yyyymmdd;
		} else if(additionalCondition == "yyyymm" || additionalCondition == "2") {
			reg = this.validPattern.date.yyyymm;
		} else {
			reg = this.validPattern.date.yyyy;
		}
		return reg.test(value) ? 1 : 3;
	} else if(dataType == "amount") {
		var reg = this.validPattern.float;
		return reg.test(value) ? 1 : 3;
	} else if(dataType == "number") {
		var reg = this.validPattern.integer;
		return reg.test(value) ? 1 : 3;
	} else if(dataType == "jumin") {
		var reg = this.validPattern.registerNo;
		return reg.test(value) ? 1 : 3;
	} else if(dataType == "biz_no") {
		var reg = this.validPattern.bizRegisterNo;
		return reg.test(value) ? 1 : 3;
	} else if(dataType == "zip_code") {
		var reg = this.validPattern.zipNo;
		return reg.test(value) ? 1 : 3;
	} else {
		return 1;
	}
}


ValueController.decimalPointProcess = function(inputValue, decimalInfo) { //inputValue는 꼭 float로 들어오게 하자
	var postDecimalPoint = decimalInfo[0];
	var processDiv = decimalInfo[1];
	if(inputValue == 0) {
		return (new Number(inputValue)).toFixed(eval(postDecimalPoint));
	} else if(processDiv == "1") {
		return (new Number(inputValue)).toFixed(eval(postDecimalPoint));
	} else if(processDiv == "2") {
		return ((new Number((1 / Math.pow(10, (eval(postDecimalPoint) + 2)) + inputValue) - (5 / Math.pow(10, (eval(postDecimalPoint) + 1))))).toFixed(eval(postDecimalPoint)));
	} else if(processDiv == "3") {
		return ((new Number((1 / Math.pow(10, (eval(postDecimalPoint) + 2)) + inputValue) + (5 / Math.pow(10, (eval(postDecimalPoint) + 1))))).toFixed(eval(postDecimalPoint)));
	} else {
		return (new Number(inputValue)).toFixed(eval(postDecimalPoint)); //0일경우에는 반올림을 한다.
	}
}
ValueController.maskFloatValue = function(inputValue, decimalInfo) {
	var type = typeof(inputValue);
	if(type == "undefined" || inputValue == "null" || inputValue == null || inputValue == "") {
		inputValue = 0;
		type = "number";
	}
	
	if(type == "number") {
		return this.addComma(this.decimalPointProcess(inputValue, decimalInfo));
	} else {
		return this.addComma(this.decimalPointProcess(parseFloat(inputValue.toString().replace(/,/g ,"")), decimalInfo));
	}
}

ValueController.maskIntegerValue = function(inputValue) {
	return inputValue;
}

ValueController.toMinus = function(value, flag, isZero) {
	if(isZero) return value;
	if(flag) {
		return "-" + value;
	} else {
		return value;
	}
}
ValueController.addComma = function(value) {
	var isMinus = eval(value) < 0;
	var isZero = eval(value) == 0;
	if(isMinus) {
		value = value.substring(1);
	}
	var vv = value.split(".");
	var naturePart = vv[0];
	var count = naturePart.length;
	var tempValue = "";
	if(count < 4) {
		return this.toMinus(value, isMinus, isZero);
	} else {
		for(i = 0 ; i < count ; i++) {
			tempValue = tempValue + naturePart.charAt(i);
			if((count - i) != 1 && (count - i) % 3 == 1) {
				tempValue = tempValue + ",";
			}
		}
	}
	if(vv.length > 1) {
		return this.toMinus(tempValue + "." + vv[1], isMinus, isZero);
	} else {
		return this.toMinus(tempValue, isMinus, isZero);
	}

}

/*
  @ 항상 yyyy, mm, dd 의 순서대로 들어와야 한다.[must yyyy,mm,dd]
*/
ValueController.validateDate = function(value) {
	if(value == null) return false;
	value = value.replace(/[^0-9]*/g, "");
	var year;
	var month = 0;
	var i_date = 1;
	if(value.length == 8) {
		year = eval(value.substring(0,4));
		month = eval(value.substring(4,6)) - 1;
		i_date = eval(value.substring(6,8));
	} else if(value.length == 6) {
		year = eval(value.substring(0,4));
		month = eval(value.substring(4,6)) - 1;
	} else if(value.length == 4) {
		year = eval(value);
	} else {
		return false;
	}
	var date = new Date();
	date.setYear(year);
	date.setMonth(month);
	date.setDate(i_date);	
	var flag = date.getFullYear() == year && date.getMonth() == month && date.getDate() == i_date;
	if(flag) {
		return date;
	} else {
		return false;
	}
}
ValueController.maskDateValue = function(value, dateType) {
   var date = this.validateDate(value);
   if(date) {
	   var month = date.getMonth() + 1;
	   var day = date.getDate();
	   if(dateType == "yyyymmdd") {
	   	return date.getFullYear() + DATE_SEPARATOR + (month >= 10 ? month : "0" + month) + DATE_SEPARATOR + (day >= 10 ? day : "0" + day);
	   } else if(dateType == "yyyymm") {
	   	return date.getFullYear() + DATE_SEPARATOR + (month >= 10 ? month : "0" + month);
	   } else {
		return date.getFullYear();
	   }
   } else {
   	return "";
   }
}

ValueController.dataTypeMapping = function(dataType) {
	if(dataType == "date") {
		return "date";
	} else if(dataType == "amount") {
		return "float";
	} else if(dataType == "number") {
		return "integer";
	} else if(dataType == "jumin") {
		return "registerNo";
	} else if(dataType == "biz_no") {
		return "bizRegisterNo";
	} else if(dataType == "zip_code") {
		return "zipNo";
	} else {
		return dataType;
	}
}
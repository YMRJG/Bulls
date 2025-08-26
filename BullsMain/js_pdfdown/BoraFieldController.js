function FieldController() {}

FieldController.isFormTagChanged = function(element) {
	var fieldChanged = false;
	var type = element.type;
	var dataType = FieldController.getColumnInfoAttr(element, "input_type");
	
	if(type == 'radio' ) {
		var radioList = document.all(element.name);
		for(var ii = 0 ; ii < radioList.length ; ii++) {
			fieldChanged = element.defaultChecked != element.checked;
			if(fieldChanged) break;
		}
	} else if(type == "checkbox") {
		fieldChanged = element.defaultChecked != element.checked;
	} else if(type == "hidden") {
		fieldChanged = element.defaultValue != element.value;
	//} else if(type == "button") {
	} 
	
	//else if(element.tagName == "IFRAME") {
	//	var dataType = FieldController.getColumnInfoAttr(element, "input_type");
	//	if(dataType == "newfileupload") {
	//		if(ScreenManager.getScreenInfo("toolbarMode")) {
	//			fieldChanged = element.attachNo != element.initValue;
	//		} else {
	//			return false;
	//		}
	//	}
	
	//}
	
	 else if(element.tagName == "TEXTAREA") {
		fieldChanged = element.defaultValue != ValueController.getNotFormattedValue(element.value,  "textarea");
	} else {
		if(dataType == "amount") {
			fieldChanged = ValueController.getNotFormattedValue(element.defaultValue, dataType) != ValueController.getNotFormattedValue(element.value, dataType);
		} else {
			fieldChanged = element.defaultValue != ValueController.getFormattedValue(element.value, dataType, this.getAdditionalCondition(element, dataType));
		}
	}
	return fieldChanged;
}

FieldController.isReadOnly = function(element) {
	return element.readOnly || element.disabled;
}

FieldController.getElementValue = function(fldObj) {
	
	if ( fldObj == null || fldValue == "undefine") return "";
	
	if (fldObj.tagName == "SPAN") return fldObj.outerText;
	
	
	//var fldValue = this.getNotFormattedValue(fldObj);
	
	var fldValue;
	var fldType = fldObj.type;
	
	//if ( fldType != "image" && (fldValue == null || fldValue == "")) return fldValue;
	
	switch ( fldType ) {
		case 'radio' :		
				//fldValue = FieldController.getRadioValue( fldObj.name );		
				break;
				
		case 'checkbox' :	
				fldValue = ( fldObj.checked == true )? "Y": "N";	
				break;
				
		case 'select-one' :	
				fldValue = fldObj.value;	
				break;
		
		case 'text' :	
				fldValue = fldObj.value;	
				break;
				
		case 'image' :  
				fldValue = fldObj.value;
				break;
				
		case 'imageupload' :  
				fldValue = fldObj.value;
				break;  
				
		case 'fileupload' :  
				fldValue = fldObj.value;
				break;  
				
		case 'newfileupload' :  
				fldValue = fldObj.attachNo;
				break;  
				
		default :
				//fldValue = this.getNotFormattedValue(fldObj);  	
				fldValue = "";
				break;
	}
	
	return fldValue;
}


FieldController.getFieldValue = function(fldObj) {
	
	//var fldValue = this.getNotFormattedValue(fldObj);
	
	if ( fldObj == null || fldValue == "undefine") {
		//alert("FieldController.getFieldValue -> No object");
		return;
	}
	
	
	if (fldObj.tagName == "SPAN") return fldObj.outerText;
	
	var fldValue = "";
	
	var fldType = fldObj.type;
	//if ( fldType != "image" && (fldValue == null || fldValue == "")) return fldValue;
	
	switch ( fldType ) {
		case 'radio' :		
				//fldValue = FieldController.getRadioValue( fldObj.name );		
				break;
				
		case 'checkbox' :	
				fldValue = ( fldObj.checked == true )? "Y": "N";	
				break;
				
		case 'select-one' :	
				fldValue = fldObj.value;	
				break;
		
		case 'text' :	
				fldValue = fldObj.value;	
				break;
				
		case 'image' :  
				fldValue = fldObj.value;
				break;
				
		case 'imageupload' :  
				fldValue = fldObj.value;
				break;  
				
		case 'fileupload' :  
				fldValue = fldObj.value;
				break;  
				
		case 'newfileupload' :  
				fldValue = fldObj.attachNo;
				break;  
				
		default :
				fldValue = this.getNotFormattedValue(fldObj);  	
				//fldValue = "";
				break;
	}
	
	return fldValue;
}


/*
	@ FieldController.setFieldValue
	@ fieldObj -- > 해당 field [ @ fieldObj --> field included ]
	@ defValue --> 설정하고자 하는 값 [ @ defValue --> value to setup ]
	@ mode --> mask 설정 여부(12345.11 --> false 12,345.11 --> true) [ @ mode --> mask setup yn(12345.11 --> false 12,345.11 --> true) ]
*/
FieldController.setFieldValue = function(fieldObj, defValue, mode) {

	if (fieldObj == null) {
		//alert("FieldController.setFieldValue -> No object");
		return;
	}
	
	if(defValue == null || typeof(defValue) == "undefined" || defValue == "null") {
		defValue = "";
	}
	
	if (fieldObj.tagName == "SPAN"){
		fieldObj.innerText;
		return;
	}
	
	var isRadio = (fieldObj.type == "radio") ? true : false;
	var isSelect = (fieldObj.type == "select-one") ? true : false;
	var isCheckbox = (fieldObj.type == "checkbox") ? true : false;
	var isFrame = (fieldObj.tagName == "IFRAME") ? true : false;
	var isTextArea = (fieldObj.tagName == "TEXTAREA") ? true : false;
	var isImage = (fieldObj.type == "image") ? true : false;
	var isFileUpload = (fieldObj.type == "fileupload") ? true : false;
	var isHidden = (fieldObj.type == "hidden") ? true : false;
	
	//var dataType = FieldController.getColumnInfoAttr(fieldObj, "input_type");
	
	var dataType = "text";
	
	var isButton = (fieldObj.type == "button")
	
	if ( mode == "create" || mode == "init" ) {
		if (isRadio) {
			objList = document.all(fieldObj.name);
			for (var i=0; i< objList.length; i++) {
				objList[i].defaultChecked = defValue == objList[i].value;
				objList[i].checked = objList[i].defaultChecked;
			}
		} 
		
		else if ( isCheckbox ) {
			if ( mode == "create") {
					if (fieldObj.name == "BORA_CONFIRM") {
						fieldObj.defaultChecked = (defValue == "Y") ? true : false;
						fieldObj.checked = fieldObj.defaultChecked;
					}
					else 
					{	
						fieldObj.defaultChecked = (defValue == "Y") ? true : false;
						fieldObj.checked = fieldObj.defaultChecked;
				
					}
				}
				else
				{	
					fieldObj.defaultChecked = (defValue == "Y") ? true : false;
					fieldObj.checked = fieldObj.defaultChecked;
			
				}
				
		} 
		
		else if ( isSelect ) {
				if ( mode == "create") {
					fieldObj.firstChild.selected = true;
					fieldObj.defaultSelected = true;
					fieldObj.value = "";
					
				}
				else
				{	
					fieldObj.defaultSelected = true;
				}
				
		} 
		
		else if(isFrame) {
			if(dataType == 'newfileupload') {
				//fieldObj.defaultValue = defValue;
				//fieldObj.initValue = defValue;
				//fieldObj.attachNo = defValue;
				fieldObj.initValue = defValue;
				fieldObj.attachNo = defValue;
			}
		} 
		/*
		else if(isImage) {
			var referencePath = this.getColumnInfoAttr(fieldObj, "referencePath");
			referencePath = referencePath.replace(/COMPANYID/, COMPANYID);
			fieldObj.src = referencePath + defValue;
			fieldObj.defaultValue = defValue;
			fieldObj.value = defValue;
		} 
		*/
		
		else if(isTextArea) {
			var reg = /\\n/ig;
			var replaceValue = defValue.replace(reg, "\x0d\x0a");
			fieldObj.defaultValue = defValue;
			fieldObj.value = replaceValue;
			/*
			fieldObj.defaultValue = defValue;
			fieldObj.value = defValue;
			*/
		} 
		/*
		else if(isHidden) {
			if(dataType == "htmleditor") {
				fieldObj.defaultValue = ValueController.getFormattedValue(defValue, dataType, this.getAdditionalCondition(fieldObj, dataType));
				fieldObj.value = fieldObj.defaultValue;
				fieldObj.previousSibling.value = fieldObj.defaultValue;
			}
		} 
		*/
		
		else if(isButton) {
			return;
		} 
		
		else {
		//	fieldObj.defaultValue = ValueController.getFormattedValue(defValue, dataType, this.getAdditionalCondition(fieldObj, dataType));
			fieldObj.defaultValue = defValue;
			fieldObj.value = fieldObj.defaultValue;
		}
	} 
	
	else if ( mode == "undo" ) {
		if (isRadio) {
			objList = document.all(fieldObj.name);
			for (var i=0; i< objList.length; i++) {
				objList[i].checked = objList[i].defaultChecked;
			}
		} else if ( isCheckbox ) {
			fieldObj.checked = fieldObj.defaultChecked;
		} else {
			fieldObj.value = fieldObj.defaultValue;
		}
	} 
	
	else if ( mode == "edit" ) {
		if (isRadio) {
			var objList = document.all(fieldObj.name);
			for (var i=0; i< objList.length; i++) {
				objList[i].checked = defValue == objList[i].value;
			}
		} else if ( isCheckbox ) {
			fieldObj.checked = defValue == "Y";
		} else if(isFrame) {
		} else if(isImage) {
			//fieldObj.value = defValue
		} else {
			fieldObj.value = defValue;
			/*
			fieldObj.value = ValueController.getFormattedValue(defValue, dataType, this.getAdditionalCondition(fieldObj, dataType));
			*/
			
		}
		//if(isDetailField(fieldObj)) SheetHandler.updateRowStatus(fieldObj.id.split(d_row_sep)[1]);
	}
}


FieldController.setDefaultValue = function(fieldObj) {

	if (fieldObj == null) {
		alert("FieldController.setDefaultValue -> No object");
		return;
	}
	
	var isRadio = (fieldObj.type == "radio") ? true : false;
	var isSelect = (fieldObj.type == "select-one") ? true : false;
	var isCheckbox = (fieldObj.type == "checkbox") ? true : false;
	var isFrame = (fieldObj.tagName == "IFRAME") ? true : false;
	var isTextArea = (fieldObj.tagName == "TEXTAREA") ? true : false;
	var isImage = (fieldObj.type == "image") ? true : false;
	var isFileUpload = (fieldObj.type == "fileupload") ? true : false;
	var isHidden = (fieldObj.type == "hidden") ? true : false;
	
	//var dataType = FieldController.getColumnInfoAttr(fieldObj, "input_type");
	
	var defValue = this.getFieldValue(fieldObj);
	
	var dataType = "text";
	
	var isButton = (fieldObj.type == "button")
	
	if (isRadio) {
		objList = document.all(fieldObj.name);
		for (var i=0; i< objList.length; i++) {
			objList[i].defaultChecked = defValue == objList[i].value;
			objList[i].checked = objList[i].defaultChecked;
		}
	} 
	
	else if ( isCheckbox ) {
		fieldObj.defaultChecked = (defValue == "Y") ? true : false;
		fieldObj.checked = fieldObj.defaultChecked;
	} 
	
	else if ( isSelect ) {
			fieldObj.defaultSelected = true;
	} 
	
	else if(isFrame) {
		if(dataType == 'newfileupload') {
			//fieldObj.defaultValue = defValue;
			//fieldObj.initValue = defValue;
			//fieldObj.attachNo = defValue;
			fieldObj.initValue = defValue;
			fieldObj.attachNo = defValue;
		}
	} 
	/*
	else if(isImage) {
		var referencePath = this.getColumnInfoAttr(fieldObj, "referencePath");
		referencePath = referencePath.replace(/COMPANYID/, COMPANYID);
		fieldObj.src = referencePath + defValue;
		fieldObj.defaultValue = defValue;
		fieldObj.value = defValue;
	} 
	*/
	
	else if(isTextArea) {
		var reg = /\\n/ig;
		var replaceValue = defValue.replace(reg, "\x0d\x0a");
		fieldObj.defaultValue = defValue;
		fieldObj.value = replaceValue;
		/*
		fieldObj.defaultValue = defValue;
		fieldObj.value = defValue;
		*/
	} 
	/*
	else if(isHidden) {
		if(dataType == "htmleditor") {
			fieldObj.defaultValue = ValueController.getFormattedValue(defValue, dataType, this.getAdditionalCondition(fieldObj, dataType));
			fieldObj.value = fieldObj.defaultValue;
			fieldObj.previousSibling.value = fieldObj.defaultValue;
		}
	} 
	*/
	
	else if(isButton) {
		return;
	} 
	
	else {
	//	fieldObj.defaultValue = ValueController.getFormattedValue(defValue, dataType, this.getAdditionalCondition(fieldObj, dataType));
		fieldObj.defaultValue = defValue;
		fieldObj.value = fieldObj.defaultValue;
	}

}


FieldController.setFieldReadOnly = function(fldObj, readOnly) {
	if(fldObj.type == "text" || fldObj.type == "password") {
		fldObj.readOnly = readOnly;
		reArrangeTabIndex(fldObj, readOnly);
	//	setBackgroundImgage(fldObj, readOnly);
	}
	else if(fldObj.tagName == "SPAN") {
		fldObj.readOnly= readOnly;
		reArrangeTabIndex(fldObj, readOnly);
	}
	else if(fldObj.tagName == "TEXTAREA") {
		/*
		if(readOnly) {
			fldObj.oldkeypress = fldObj.onkeypress;
			fldObj.onkeypress = mute;
		} else {
			if(fldObj.oldkeypress) {
				fldObj.onkeypress = fldObj.oldkeypress;
			}
		}
		*/
		fldObj.readOnly= readOnly;
		reArrangeTabIndex(fldObj, readOnly);
	} else if(fldObj.type == "radio") {
		var list = document.getElementsByName(fldObj.name);
		for(var jj = 0 ; list && jj < list.length ; jj++) {
			list[jj].disabled = readOnly;
			reArrangeTabIndex(list[jj], readOnly);
		}
	} else {
		fldObj.disabled = readOnly;
		reArrangeTabIndex(fldObj, readOnly);
	//	setBackgroundImgage(fldObj, readOnly);
	}
	
	/*
	if(readOnly) {
		if(fldObj.className == "Mbox_T") {
			fldObj.className = "Mbox_RT";
		} else if(fldObj.className == "Mbox_F") {
			fldObj.className = "Mbox_RF";
		} else if(fldObj.className == "Mbox_C") {
			fldObj.className = "Mbox_RC";
		} else if(fldObj.className == "Mbox_D") {
			fldObj.className = "Mbox_RD";
		} else if(fldObj.className == "Dbox_T") {
			fldObj.className = "Dbox_RT";
		} else if(fldObj.className == "Dbox_F") {
			fldObj.className = "Dbox_RF";
		} else if(fldObj.className == "Dbox_C") {
			fldObj.className = "Dbox_RC";
		} else if(fldObj.className == "Dbox_D") {
			fldObj.className = "Dbox_RD";
		}
	} else {
		if(fldObj.className == "Mbox_RT") {
			fldObj.className = "Mbox_T";
		} else if(fldObj.className == "Mbox_RF") {
			fldObj.className = "Mbox_F";
		} else if(fldObj.className == "Mbox_RC") {
			fldObj.className = "Mbox_C";
		} else if(fldObj.className == "Mbox_RD") {
			fldObj.className = "Mbox_D";
		} else if(fldObj.className == "Dbox_RT") {
			fldObj.className = "Dbox_T";
		} else if(fldObj.className == "Dbox_RF") {
			fldObj.className = "Dbox_F";
		} else if(fldObj.className == "Dbox_RC") {
			fldObj.className = "Dbox_C";
		} else if(fldObj.className == "Dbox_RD") {
			fldObj.className = "Dbox_D";
		}
	}
	*/
	
}  

FieldController.getColumnInfoAttr = function(srcObj, attrName) {
	var vv = "";
	if ( srcObj == null )
		return null;
	
	var attrValue = srcObj.getAttribute(attrName);
//alert(srcObj);
//alert(attrName);input_type
//alert(attrValue);null

	if (attrValue == null || attrValue.length == 0) {
//alert(attrName);
		attrValue = "S1_column_info_19";//document.getElementById(srcObj.meta_id).getAttribute(attrName);
		
		if ( attrValue == null || attrValue.length == 0 )
			return "";
		srcObj.setAttribute( attrName,  attrValue );
	}
	
	return attrValue;
//alert(attrValue);
}



FieldController.getRadioValue = function(radioName) {
	var checkedRadio = 0;
	var radioList = document.all(radioName);
	for ( var i=0; i< radioList.length; i++ ) {
		if (radioList[i].checked) {
			return radioList[i].value;
		}
	}
	return checkedRadio;
}

FieldController.getNotEditableTagValue = function(element, tagType, dataType) {
	if(tagType == "checkbox") {
		return element.checked ? "Y" : "N";
	} else if(tagType == "radio") {
		return this.getRadioValue(element.name);
	} else if(tagType == "select-one") {
		return element.value;
	} else if(tagType == "button") {
		if(!dataType) {
			dataType = this.getColumnInfoAttr(element, "input_type");
		}
		//if(dataType == "newfileupload") return element.attachNo;
	} else {
		if(!dataType) {
			dataType = this.getColumnInfoAttr(element, "input_type");
		}
		if(dataType == "newfileupload") {
			return element.attachNo;
		}
		return element.value;
	}
}

FieldController.getNotFormattedValue = function(element, dataType) {
	if(!dataType) {
		dataType = this.getColumnInfoAttr(element, "input_type");
	}
	
	//alert("FieldController.getNotFormattedValue " + dataType);
	
	if(isContentEditableTag(element.type)) {
		return ValueController.getNotFormattedValue(element.value, dataType);
	} else {
		return this.getNotEditableTagValue(element, element.type, dataType);
	}
}
FieldController.getFormattedValue = function(element, dataType) {
	if(!dataType) {
		dataType = this.getColumnInfoAttr(element, "input_type");
	}
	if(isContentEditableTag(element.type)) {
		return element.value;
	} else {
		return this.getNotEditableTagValue(element, element.type, dataType);
	}
}
FieldController.getValueForPacket = function(element, dataType) {
	if(!dataType) {
		dataType = this.getColumnInfoAttr(element, "input_type");
	}
	if(isContentEditableTag(element.type)) {
		var addCondition = this.getAdditionalCondition(element, dataType);
		return ValueController.getValueForPacket(element.value, dataType, addCondition);
		//return element.value;
	} else {
		return this.getNotEditableTagValue(element, element.type, dataType);
	}
}
function setBackgroundImgage(fldObj, flag) {
	if(flag) {
		if(fldObj.type == "text") {
			fldObj.style.backgroundImage = "";
		}
	} else {
		if(fldObj.type == "text" && FieldController.getColumnInfoAttr(fldObj, "validateType") != '0') {
			fldObj.style.backgroundImage = "url('./images/datadic/background1.gif')";
		}
	}
}
function reArrangeTabIndex(fldObj, flag) {
	
	if(flag) {
		fldObj.oldTabIndex = fldObj.tabIndex;
		fldObj.tabIndex = -1;
	} else {
		if(fldObj.oldTabIndex) fldObj.tabIndex = fldObj.oldTabIndex;
		
	}

	/*	
	if(fldObj.id.charAt(0) == 'm') {
		if(flag) {
			fldObj.tabIndex = -1;
		} else {
			fldObj.tabIndex = 1;
		}
	} else {
		if(flag) {
			fldObj.oldTabIndex = fldObj.tabIndex;
			fldObj.tabIndex = -1;
		} else {
			if(fldObj.oldTabIndex) fldObj.tabIndex = fldObj.oldTabIndex;
			
		}
	}
	*/
}

function isDetailField(element) {
	return BoraString.startWith(element.id, "d_");
}

function isSaveTag(element) {
	var tagName = element.tagName;
	return tagName == "INPUT" || tagName == "TEXTAREA" || tagName == "SELECT" || tagName == "IFRAME";
}
function isContentEditableTag(type) {
	//return type != null && type != "undefined" && (type == "text" || type == "textarea" || type == "hidden" || type == "password");
	return type != null && type != "undefined" && (type == "text" || type == "textarea" || type == "password");
}

FieldController.isReadOnly = function(element) {
	return element.readOnly || element.disabled;
}
FieldController.setFocus = function(element) {
	if(element.style.display != "none" && !this.isReadOnly(element)) element.focus();
}
FieldController.getAdditionalCondition = function(object, dataType) {
	if(dataType == "date") {
		return this.getColumnInfoAttr(object, "date_type");
	} else if(dataType == "amount") {
		return new Array(this.getColumnInfoAttr(object, "max_length").split(".")[1],this.getColumnInfoAttr(object, "progressDiv"));
	} else {
		return null;
	}
}
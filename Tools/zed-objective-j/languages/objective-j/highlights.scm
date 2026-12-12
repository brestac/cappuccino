; Objective-J highlights for Zed.
;
; The JavaScript part follows Zed's own JavaScript queries; the Objective-J
; part mirrors ObjectiveJ.xclangspec. When several patterns match the same
; node, the last one wins, so specific patterns come after general ones.

; ----------------------------------------------------------------------------
; JavaScript

; Variables
(identifier) @variable

(call_expression
  function: (member_expression
    object: (identifier) @type
    (#any-of? @type
      "Promise" "Array" "Object" "Map" "Set" "WeakMap" "WeakSet" "Date" "Error" "TypeError"
      "RangeError" "SyntaxError" "ReferenceError" "EvalError" "URIError" "RegExp" "Function"
      "Number" "String" "Boolean" "Symbol" "BigInt" "Proxy" "ArrayBuffer" "DataView")))

; Properties
(property_identifier) @property

(shorthand_property_identifier) @property

(shorthand_property_identifier_pattern) @property

(private_property_identifier) @property

; Function and method calls
(call_expression
  function: (identifier) @function)

(call_expression
  function: (member_expression
    property: [
      (property_identifier)
      (private_property_identifier)
    ] @function.method))

(new_expression
  constructor: (identifier) @type)

; Function and method definitions
(function_expression
  name: (identifier) @function)

(function_declaration
  name: (identifier) @function)

(generator_function_declaration
  name: (identifier) @function)

(method_definition
  name: [
    (property_identifier)
    (private_property_identifier)
  ] @function.method)

(method_definition
  name: (property_identifier) @constructor
  (#eq? @constructor "constructor"))

(pair
  key: [
    (property_identifier)
    (private_property_identifier)
  ] @function.method
  value: [
    (function_expression)
    (arrow_function)
  ])

(assignment_expression
  left: (member_expression
    property: [
      (property_identifier)
      (private_property_identifier)
    ] @function.method)
  right: [
    (function_expression)
    (arrow_function)
  ])

(variable_declarator
  name: (identifier) @function
  value: [
    (function_expression)
    (arrow_function)
  ])

(assignment_expression
  left: (identifier) @function
  right: [
    (function_expression)
    (arrow_function)
  ])

; Parameters
(formal_parameters
  [
    (identifier) @variable.parameter
    (assignment_pattern
      left: (identifier) @variable.parameter)
    (rest_pattern
      (identifier) @variable.parameter)
  ])

(catch_clause
  parameter: (identifier) @variable.parameter)

(arrow_function
  parameter: (identifier) @variable.parameter)

; Special identifiers
(class_declaration
  name: (identifier) @type)

(class
  name: (identifier) @type)

(class_heritage
  (identifier) @type)

([
  (identifier)
  (shorthand_property_identifier)
  (shorthand_property_identifier_pattern)
] @constant
  (#match? @constant "^_*[A-Z_][A-Z\\d_]*$"))

; Literals
(this) @variable.special

(super) @variable.special

[
  (null)
  (undefined)
] @constant.builtin

[
  (true)
  (false)
] @boolean

(comment) @comment

((comment) @comment.doc
  (#match? @comment.doc "^/\\*\\*[^/]"))

(hash_bang_line) @comment

[
  (string)
  (template_string)
] @string

(escape_sequence) @string.escape

(regex) @string.regex

(regex_flags) @keyword.operator.regex

(number) @number

; Tokens
(optional_chain) @punctuation.delimiter

[
  ";"
  "."
  ","
  ":"
] @punctuation.delimiter

[
  "-"
  "--"
  "-="
  "+"
  "++"
  "+="
  "*"
  "*="
  "**"
  "**="
  "/"
  "/="
  "%"
  "%="
  "<"
  "<="
  "<<"
  "<<="
  "="
  "=="
  "==="
  "!"
  "!="
  "!=="
  "=>"
  ">"
  ">="
  ">>"
  ">>="
  ">>>"
  ">>>="
  "~"
  "^"
  "&"
  "|"
  "^="
  "&="
  "|="
  "&&"
  "||"
  "??"
  "&&="
  "||="
  "??="
  "..."
] @operator

(regex
  "/" @string.regex)

[
  "("
  ")"
  "["
  "]"
  "{"
  "}"
] @punctuation.bracket

(ternary_expression
  [
    "?"
    ":"
  ] @operator)

[
  "as"
  "async"
  "debugger"
  "default"
  "delete"
  "extends"
  "get"
  "in"
  "instanceof"
  "new"
  "of"
  "set"
  "static"
  "target"
  "typeof"
  "using"
  "void"
  "with"
] @keyword

[
  "const"
  "let"
  "var"
  "function"
  "class"
] @keyword.declaration

[
  "export"
  "from"
  "import"
] @keyword.import

[
  "await"
  "break"
  "case"
  "catch"
  "continue"
  "do"
  "else"
  "finally"
  "for"
  "if"
  "return"
  "switch"
  "throw"
  "try"
  "while"
  "yield"
] @keyword.control

(switch_default
  "default" @keyword.control)

(template_substitution
  "${" @punctuation.special
  "}" @punctuation.special) @embedded

; ----------------------------------------------------------------------------
; Objective-J

; Directives and declarations
"@import" @keyword.import

[
  "@implementation"
  "@protocol"
  "@end"
  "@class"
  "@global"
  "@typedef"
] @keyword.declaration

[
  "@optional"
  "@required"
  "@accessors"
  "@action"
  "@selector"
  "@ref"
  "@deref"
] @keyword

(objj_ivar_modifier) @keyword

(objj_visibility_specifier) @keyword

(system_lib_string) @string

; Preprocessor
[
  (preproc_directive)
  (preproc_if_line)
  (preproc_else_line)
  (preproc_endif_line)
] @preproc

(preproc_primary
  (identifier) @preproc)

; Classes, categories and protocols
(objj_class_implementation
  name: (identifier) @type)

(objj_class_implementation
  superclass: (identifier) @type)

(objj_class_implementation
  category: (identifier) @type)

(objj_protocol_declaration
  name: (identifier) @type)

(objj_class_forward_declaration
  name: (identifier) @type)

(objj_typedef
  name: (identifier) @type)

(objj_protocol_reference_list
  (identifier) @type)

(objj_protocol_reference_list
  [
    "<"
    ">"
  ] @punctuation.bracket)

(objj_protocol_expression
  "@protocol" @keyword
  protocol: (identifier) @type)

; Types
(objj_type
  (identifier) @type)

(objj_protocol_type
  (identifier) @type)

((objj_type
  (identifier) @type.builtin)
  (#any-of? @type.builtin "BOOL" "SEL" "IMP" "Class" "byte" "float" "double"))

(objj_type
  "id" @type.builtin)

; IBAction is parsed as a type name; it marks an action like @action.
((objj_type
  (identifier) @keyword)
  (#eq? @keyword "IBAction"))

(objj_multi_word_type) @type.builtin

(objj_method_type
  "void" @type.builtin)

(objj_method_type
  "async" @keyword)

; Instance variables
(objj_field_definition
  name: (identifier) @property)

(objj_accessor_attribute
  .
  (identifier) @attribute)

(objj_accessor_name
  (identifier) @function.method)

(objj_accessor_name
  ":" @function.method)

; @accessors(property=name): property= names a property, getter= and setter=
; name methods.
(objj_accessor_attribute
  (identifier) @attribute
  (objj_accessor_name
    (identifier) @property)
  (#eq? @attribute "property"))

; Method definitions: - (void)setFrame:(CGRect)aFrame
(objj_method_definition
  method_type: _ @keyword.function)

(objj_method_declaration
  method_type: _ @keyword.function)

(objj_method_definition
  method_name: (objj_selector_identifier
    (identifier) @function.method))

(objj_method_declaration
  method_name: (objj_selector_identifier
    (identifier) @function.method))

(objj_method_parameter_part
  name_part: (objj_selector_identifier
    (identifier) @function.method))

(objj_method_parameter_part
  ":" @function.method)

(objj_method_parameter_part
  parameter_name: (identifier) @variable.parameter)

(objj_method_parameter_part
  "..." @punctuation.special)

; Message sends: [receiver keyword:argument]
(objj_message_selector
  (objj_selector_identifier
    (identifier) @function.method))

(objj_message_keyword_argument
  keyword: (objj_selector_identifier
    (identifier) @function.method))

(objj_message_keyword_argument
  ":" @function.method)

; @selector(keyword:keyword:)
(objj_selector_name
  (objj_selector_identifier
    (identifier) @function.method))

(objj_selector_name
  ":" @function.method)

; Foundation and AppKit classes, wherever they appear. Regenerate with
; objj Tools/zed-objective-j/scripts/update-classes.j
; BEGIN GENERATED CLASSES (scripts/update-classes.j, 439 classes)
((identifier) @type
  (#any-of? @type
    "CAAnimation"
    "CABasicAnimation"
    "CAKeyframeAnimation"
    "CALayer"
    "CAMediaTimingFunction"
    "CAPropertyAnimation"
    "CPAccordionView"
    "CPAccordionViewItem"
    "CPActionBinding"
    "CPAlert"
    "CPAnimation"
    "CPAnimationContext"
    "CPAppearance"
    "CPApplication"
    "CPArithmeticLayoutDimension"
    "CPArray"
    "CPArrayController"
    "CPAttributedString"
    "CPAutoresizingMaskLayoutConstraint"
    "CPBasePlatform"
    "CPBasePlatformString"
    "CPBezierPath"
    "CPBinder"
    "CPBox"
    "CPBrowser"
    "CPBundle"
    "CPButton"
    "CPButtonBar"
    "CPByteCountFormatter"
    "CPCache"
    "CPCharacterSet"
    "CPCheckBox"
    "CPCib"
    "CPCibBindingConnector"
    "CPCibConnector"
    "CPCibControlConnector"
    "CPCibHelpConnector"
    "CPCibOutletConnector"
    "CPCibRuntimeAttributesConnector"
    "CPClipView"
    "CPCoder"
    "CPCollectionView"
    "CPCollectionViewItem"
    "CPColor"
    "CPColorPanel"
    "CPColorPicker"
    "CPColorSpace"
    "CPColorWell"
    "CPColorWellValueBinder"
    "CPColorWheelColorPicker"
    "CPComboBox"
    "CPComparisonPredicate"
    "CPCompositeLayoutAxisAnchor"
    "CPCompositeLayoutDimension"
    "CPCompositeLayoutXAxisAnchor"
    "CPCompositeLayoutYAxisAnchor"
    "CPCompoundPredicate"
    "CPContentSizeLayoutConstraint"
    "CPControl"
    "CPController"
    "CPControllerSelectionProxy"
    "CPCookie"
    "CPCountedSet"
    "CPCursor"
    "CPDOMWindowLayer"
    "CPData"
    "CPDate"
    "CPDateFormatter"
    "CPDatePicker"
    "CPDecimalNumber"
    "CPDecimalNumberHandler"
    "CPDelayedPerform"
    "CPDictionary"
    "CPDisclosureButton"
    "CPDistanceLayoutDimension"
    "CPDocument"
    "CPDocumentController"
    "CPDoubleClickActionBinding"
    "CPDragServer"
    "CPDraggingInfo"
    "CPEnumerator"
    "CPError"
    "CPEvent"
    "CPException"
    "CPExpression"
    "CPFont"
    "CPFontDescriptor"
    "CPFontManager"
    "CPFontPanel"
    "CPFormatter"
    "CPFunctionOperation"
    "CPGradient"
    "CPGraphicsContext"
    "CPHTTPURLResponse"
    "CPImage"
    "CPImageView"
    "CPImageViewValueBinder"
    "CPIndexPath"
    "CPIndexSet"
    "CPInvocation"
    "CPInvocationOperation"
    "CPIsNilTransformer"
    "CPIsNotNilTransformer"
    "CPItemProvider"
    "CPJSONPConnection"
    "CPKeyBinding"
    "CPKeyedArchiver"
    "CPKeyedUnarchiver"
    "CPLayoutAnchor"
    "CPLayoutAxisAnchor"
    "CPLayoutConstraint"
    "CPLayoutConstraintEngine"
    "CPLayoutDimension"
    "CPLayoutManager"
    "CPLayoutPoint"
    "CPLayoutRect"
    "CPLayoutXAxisAnchor"
    "CPLayoutYAxisAnchor"
    "CPLevelIndicator"
    "CPLocale"
    "CPMapTable"
    "CPMarkdownParser"
    "CPMenu"
    "CPMenuItem"
    "CPMultipleValueAndBinding"
    "CPMultipleValueOrBinding"
    "CPMutableArray"
    "CPMutableAttributedString"
    "CPMutableDictionary"
    "CPMutableIndexSet"
    "CPMutableParagraphStyle"
    "CPMutableSet"
    "CPNegateBooleanTransformer"
    "CPNinePartImage"
    "CPNotification"
    "CPNotificationCenter"
    "CPNotificationQueue"
    "CPNull"
    "CPNumber"
    "CPNumberFormatter"
    "CPObject"
    "CPObjectController"
    "CPOpenPanel"
    "CPOperation"
    "CPOperationQueue"
    "CPOutlineView"
    "CPPanel"
    "CPParagraphStyle"
    "CPPasteboard"
    "CPPlatform"
    "CPPlatformPasteboard"
    "CPPlatformString"
    "CPPlatformWindow"
    "CPPopUpButton"
    "CPPopover"
    "CPPredicate"
    "CPPredicateEditor"
    "CPPredicateEditorRowTemplate"
    "CPPredicateEditorValueBinder"
    "CPPredicateScanner"
    "CPPredicateUtilities"
    "CPPredicate_BOOL"
    "CPProgress"
    "CPProgressIndicator"
    "CPPropertyListSerialization"
    "CPProxy"
    "CPRadio"
    "CPRadioGroup"
    "CPResponder"
    "CPRuleEditor"
    "CPRulerMarker"
    "CPRulerView"
    "CPRunLoop"
    "CPSavePanel"
    "CPScanner"
    "CPScreen"
    "CPScrollView"
    "CPScroller"
    "CPSearchField"
    "CPSecureTextField"
    "CPSegmentedControl"
    "CPSet"
    "CPShadow"
    "CPShadowView"
    "CPSimpleTypesetter"
    "CPSlider"
    "CPSliderColorPicker"
    "CPSortDescriptor"
    "CPSound"
    "CPSplitView"
    "CPStepper"
    "CPString"
    "CPTabView"
    "CPTabViewItem"
    "CPTableCellView"
    "CPTableColumn"
    "CPTableColumnValueBinder"
    "CPTableContentBinder"
    "CPTableHeaderView"
    "CPTableView"
    "CPText"
    "CPTextAttachment"
    "CPTextContainer"
    "CPTextField"
    "CPTextList"
    "CPTextStorage"
    "CPTextTab"
    "CPTextView"
    "CPTheme"
    "CPThemeBlend"
    "CPThreePartImage"
    "CPTimeZone"
    "CPTimer"
    "CPTitleWithPatternBinding"
    "CPTokenField"
    "CPToolbar"
    "CPToolbarItem"
    "CPTrackingArea"
    "CPTreeController"
    "CPTreeNode"
    "CPTypesetter"
    "CPURL"
    "CPURLConnection"
    "CPURLRequest"
    "CPURLResponse"
    "CPUnarchiveFromDataTransformer"
    "CPUndoManager"
    "CPUserDefaults"
    "CPUserDefaultsController"
    "CPUserDefaultsCookieStore"
    "CPUserDefaultsLocalStore"
    "CPUserDefaultsStore"
    "CPUserNotification"
    "CPUserNotificationCenter"
    "CPUserSessionManager"
    "CPValue"
    "CPValueTransformer"
    "CPValueWithPatternBinding"
    "CPView"
    "CPViewAnimation"
    "CPViewAnimator"
    "CPViewController"
    "CPVisualEffectView"
    "CPWebScriptObject"
    "CPWebView"
    "CPWindow"
    "CPWindowController"
    "CPWorkspace"
    "HandImageLayer"
    "HandLayer"
    "HoursLayer"
    "_AsynchronousConnectionOperation"
    "_CPAccordionItemView"
    "_CPAggregateExpression"
    "_CPAlertThemeView"
    "_CPAppBootstrapper"
    "_CPArrayControllerContentBinder"
    "_CPArrayEnumerator"
    "_CPAutocompleteMenu"
    "_CPAutocompleteWindow"
    "_CPBlockExpression"
    "_CPBorderlessBridgeWindowView"
    "_CPBorderlessWindowView"
    "_CPBrowserLeafView"
    "_CPBrowserResizeControl"
    "_CPBrowserScrollView"
    "_CPBrowserTableDelegate"
    "_CPBrowserTableView"
    "_CPCacheItem"
    "_CPCaret"
    "_CPCheckBoxValueBinder"
    "_CPCibClassSwapper"
    "_CPCibConnector"
    "_CPCibControlConnector"
    "_CPCibCustomObject"
    "_CPCibCustomResource"
    "_CPCibCustomView"
    "_CPCibKeyedUnarchiver"
    "_CPCibLoadDelegate"
    "_CPCibObjectData"
    "_CPCibOutletConnector"
    "_CPCibProxyObject"
    "_CPCibWindowTemplate"
    "_CPCollectionKVCOperator"
    "_CPCollectionViewContentBinder"
    "_CPCollectionViewDropIndicator"
    "_CPColorPanelPreview"
    "_CPColorPanelSwatches"
    "_CPColumnDragDrawingView"
    "_CPComboBoxContentBinder"
    "_CPComboBoxPopUpButton"
    "_CPConcreteMutableSet"
    "_CPConditionalExpression"
    "_CPConstantValueExpression"
    "_CPCornerView"
    "_CPDOMDataTransferPasteboard"
    "_CPDatePickerBox"
    "_CPDatePickerCalendar"
    "_CPDatePickerClock"
    "_CPDatePickerDayView"
    "_CPDatePickerDayViewTextField"
    "_CPDatePickerElementSeparator"
    "_CPDatePickerElementTextField"
    "_CPDatePickerElementView"
    "_CPDatePickerHeaderView"
    "_CPDatePickerMonthView"
    "_CPDatePickerTextField"
    "_CPDatePickerValueBinder"
    "_CPDictionaryValueEnumerator"
    "_CPDisplayServer"
    "_CPDocModalWindowView"
    "_CPDropOperationDrawingView"
    "_CPFontPanelPreviewView"
    "_CPFunctionExpression"
    "_CPHUDWindowView"
    "_CPImageAndTextView"
    "_CPJavaScriptArray"
    "_CPKVCArray"
    "_CPKVCSet"
    "_CPKVOCollectionOperatorObserver"
    "_CPKVOForwardingObserver"
    "_CPKVOModelDictionarySubclass"
    "_CPKVOModelSubclass"
    "_CPKVOProxy"
    "_CPKeyPathExpression"
    "_CPKeyValueCodingArray"
    "_CPKeyValueCodingSet"
    "_CPKeyedArchiverValue"
    "_CPLineFragment"
    "_CPLocalizableString"
    "_CPManagedProxy"
    "_CPMaterialIconImage"
    "_CPMenuBarWindow"
    "_CPMenuItemArrowView"
    "_CPMenuItemMenuBarView"
    "_CPMenuItemSeparatorView"
    "_CPMenuItemStandardView"
    "_CPMenuItemSubmenuIndicatorView"
    "_CPMenuItemView"
    "_CPMenuManager"
    "_CPMenuView"
    "_CPMenuWindow"
    "_CPModalWindowView"
    "_CPMultipleValueActionBinding"
    "_CPMultipleValueBooleanBinding"
    "_CPNativeInputManager"
    "_CPNonFirstResponderTableView"
    "_CPNotificationObserver"
    "_CPNotificationObserverOperation"
    "_CPNotificationRegistry"
    "_CPObjectAnimator"
    "_CPObservableArray"
    "_CPObservationProxy"
    "_CPOutlineViewContentBinder"
    "_CPOutlineViewSelectionIndexPathsBinder"
    "_CPPatternBinding"
    "_CPPlaceholderArray"
    "_CPPlaceholderSet"
    "_CPPopUpButtonContentBinder"
    "_CPPopUpButtonContentValuesBinder"
    "_CPPopUpButtonSelectedIndexBinder"
    "_CPPopUpButtonSelectedObjectBinder"
    "_CPPopUpButtonSelectedTagBinder"
    "_CPPopUpButtonSelectedValueBinder"
    "_CPPopUpButtonSelectionBinder"
    "_CPPopUpList"
    "_CPPopUpListDataSource"
    "_CPPopUpPanel"
    "_CPPopUpTableView"
    "_CPPopoverWindow"
    "_CPPopoverWindowView"
    "_CPPredicateEditorRowNode"
    "_CPPredicateEditorTree"
    "_CPProgressIndicatorBinder"
    "_CPRTFParser"
    "_CPRTFProducer"
    "_CPRadioGroupSelectedIndexBinder"
    "_CPRadioGroupSelectedTagBinder"
    "_CPRadioGroupSelectedValueBinder"
    "_CPRadioGroupSelectionBinder"
    "_CPRangeCharacterSet"
    "_CPReverseArrayEnumerator"
    "_CPRuleEditorCache"
    "_CPRuleEditorLocalizer"
    "_CPRuleEditorRowObject"
    "_CPRuleEditorViewSlice"
    "_CPRuleEditorViewSliceDropSeparator"
    "_CPRuleEditorViewSliceHolder"
    "_CPRuleEditorViewSliceRow"
    "_CPRuleEditorViewUnboundRowHolder"
    "_CPRunLoopPerform"
    "_CPSearchFieldPredicateBinder"
    "_CPSegmentItem"
    "_CPSegmentedControl"
    "_CPSegmentedControlBinder"
    "_CPSelectionBox"
    "_CPSelfExpression"
    "_CPSetExpression"
    "_CPShadowWindowView"
    "_CPStandardWindowView"
    "_CPStateMarker"
    "_CPStepperValueBinder"
    "_CPStringContentCharacterSet"
    "_CPSubqueryExpression"
    "_CPTabViewBox"
    "_CPTabViewContentBinder"
    "_CPTabViewSelectionBinder"
    "_CPTableColumnHeaderView"
    "_CPTableDrawView"
    "_CPTableTextAttachment"
    "_CPTemporaryAttributes"
    "_CPTextFieldPatternValueBinder"
    "_CPTextFieldValueBinder"
    "_CPTextViewValueBinder"
    "_CPTexturedWindowHeadView"
    "_CPThemeAttribute"
    "_CPThemeKeyedUnarchiver"
    "_CPTitleableWindowView"
    "_CPTokenFieldToken"
    "_CPTokenFieldTokenCloseButton"
    "_CPTokenFieldTokenDisclosureButton"
    "_CPToolTip"
    "_CPToolTipWindowView"
    "_CPToolbarFlexibleSpaceItem"
    "_CPToolbarItemView"
    "_CPToolbarSeparatorItem"
    "_CPToolbarShowColorsItem"
    "_CPToolbarSpaceItem"
    "_CPToolbarView"
    "_CPUndoGrouping"
    "_CPUndoManagerProxy"
    "_CPUserDefaultsControllerProxy"
    "_CPValueBinder"
    "_CPVariableExpression"
    "_CPWindowFrameAnimation"
    "_CPWindowFrameAnimationDelegate"
    "_CPWindowView"
    "_RTFAttribute"
    "__CPColorWheel"))
; END GENERATED CLASSES

; A capitalized receiver, optionally prefixed with "_", is a class:
; [CPString string], [_CPCornerView new]
(objj_message_expression
  receiver: (identifier) @type
  (#match? @type "^_?[A-Z]"))

; Literals
(objj_string_literal) @string

(objj_string_literal
  "@" @string)

(objj_dictionary_literal
  "@" @punctuation.bracket)

(objj_array_literal
  "@" @punctuation.bracket)

((identifier) @variable.special
  (#any-of? @variable.special "self" "_cmd"))

((identifier) @boolean
  (#any-of? @boolean "YES" "NO"))

((identifier) @constant.builtin
  (#any-of? @constant.builtin "nil" "Nil" "NULL"))

; @implementation CPView : CPResponder
(objj_class_implementation
  "@implementation" @context
  name: (_) @name
  ":"? @context
  superclass: (_)? @context
  "("? @context
  category: (_)? @name
  ")"? @context) @item

(objj_protocol_declaration
  "@protocol" @context
  name: (_) @name) @item

; - initWithFrame:style:
(objj_method_definition
  method_type: _ @context
  [
    method_name: (_) @name
    (objj_method_parameter_part
      name_part: (_)? @name
      ":" @name)
  ]+) @item

(objj_method_declaration
  method_type: _ @context
  [
    method_name: (_) @name
    (objj_method_parameter_part
      name_part: (_)? @name
      ":" @name)
  ]+) @item

; #pragma mark - Section
((preproc_directive) @name @item
  (#match? @name "^#[ \t]*pragma[ \t]+mark"))

(function_declaration
  "async"? @context
  "function" @context
  name: (_) @name
  parameters: (formal_parameters
    "(" @context
    ")" @context)) @item

(generator_function_declaration
  "async"? @context
  "function" @context
  "*" @context
  name: (_) @name
  parameters: (formal_parameters
    "(" @context
    ")" @context)) @item

(program
  (variable_declaration
    "var" @context
    (variable_declarator
      name: (identifier) @name) @item))

(program
  (lexical_declaration
    [
      "let"
      "const"
    ] @context
    (variable_declarator
      name: (identifier) @name) @item))

(class_declaration
  "class" @context
  name: (_) @name) @item

(method_definition
  [
    "get"
    "set"
    "async"
    "*"
    "static"
  ]* @context
  name: (_) @name
  parameters: (formal_parameters
    "(" @context
    ")" @context)) @item

(comment) @annotation

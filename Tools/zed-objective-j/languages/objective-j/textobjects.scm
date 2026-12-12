(comment)+ @comment.around

(objj_method_definition
  body: (_
    "{"
    (_)* @function.inside
    "}")) @function.around

(function_declaration
  body: (_
    "{"
    (_)* @function.inside
    "}")) @function.around

(method_definition
  body: (_
    "{"
    (_)* @function.inside
    "}")) @function.around

(function_expression
  body: (_
    "{"
    (_)* @function.inside
    "}")) @function.around

(objj_class_implementation) @class.around

(objj_protocol_declaration) @class.around

(class_declaration
  body: (_
    "{"
    [
      (_)
      ";"?
    ]* @class.inside
    "}")) @class.around

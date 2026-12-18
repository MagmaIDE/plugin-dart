# Pure-Janet JetBrains-style language intelligence for dart.

(def- dart-keywords ["abstract" "as" "assert" "async" "await" "break" "case" "catch" "class" "const" "continue" "default" "do" "dynamic" "else" "enum" "extends" "extension" "factory" "false" "final" "finally" "for" "if" "implements" "import" "in" "interface" "is" "late" "library" "mixin" "new" "null" "on" "override" "part" "required" "return" "sealed" "set" "static" "super" "switch" "this" "throw" "true" "try" "typedef" "var" "void" "while" "with" "yield"])
(def- dart-stdlib ["print" "Future" "Stream" "List" "Map" "Set" "String" "int" "double" "bool" "Widget" "StatelessWidget" "StatefulWidget"])
(def- dart-symbol-rules [["class " "class"] ["mixin " "interface"] ["enum " "enum"] ["typedef " "class"]])
(def- dart-import-prefixes ["import " "part "])

(lang-intel/define "dart"
  {:keywords dart-keywords
    :completions (janet-intel/context-completions "dart" dart-stdlib)
    :formatter (fn [text &] (janet-format/brace text {:indent 2}))
    :analyze (fn [buf path text]
               (janet-intel/analyze-text "dart" buf path text dart-symbol-rules dart-import-prefixes))
    :hover (janet-intel/hover-with-ast "dart")
    :inspections [(janet-intel/todo-inspection "dart")
                  (janet-intel/trailing-ws-inspection "dart")]
    :intentions [(janet-intel/flip-eq-intention "dart")
                 (janet-intel/doc-comment-intention "dart" "///")]})

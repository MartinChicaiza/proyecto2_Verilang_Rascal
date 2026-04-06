module Syntax

layout Layout = WhitespaceAndComment* !>> [\ \t\n\r];
lexical WhitespaceAndComment = [\ \t\n\r];

start syntax Program = program: Module mod;

syntax Module = \module: "defmodule" Id name Import* imports Definition* defs "end";

syntax Import = \import: "using" Id name;

syntax Definition 
    = spaceDef: SpaceDef
    | operatorDef: OperatorDef
    | ruleDef: RuleDef
    | varDecl: VarDecl
    | expressionDef: ExpressionDef
    ;

syntax SpaceDef 
    = spaceDefWithParent: "defspace" Id name "\<" Id parent "end"
    | spaceDefNoParent: "defspace" Id name "end"
    ;

syntax OperatorDef 
    = operatorDefWithAttrs: "defoperator" Id name ":" Type tp "-\>" Type ret AttributeList attrs "end"
    | operatorDefNoAttrs: "defoperator" Id name ":" Type tp "-\>" Type ret "end"
    ;

syntax RuleDef = ruleDef: "defrule" OperatorApp lhs "-\>" OperatorApp rhs "end";

syntax VarDecl = varDecl: "defvar" {VarItem ","}+ vars "end";

syntax VarItem = varItem: Id name ":" Id tp;

syntax ExpressionDef 
    = expressionDefWithAttrs: "defexpression" Expression expr AttributeList attrs "end"
    | expressionDefNoAttrs: "defexpression" Expression expr "end"
    ;

syntax Type 
    = typeSimple: Id name
    | typeArrow: Id name "-\>" Type ret
    ;

syntax OperatorApp = operatorApp: "(" Id name Expression* args ")";

syntax Expression 
    = quantExpr: Quantifier q Expression expr
    | binaryExpr: BinaryExpr b
    ;

syntax Quantifier 
    = quantifierForall: "forall" Id var "in" Id set "."
    | quantifierExists: "exists" Id var "in" Id set "."
    ;

syntax BinaryExpr = binaryExpr: SimpleExpr first {BinOp SimpleExpr}* rest;

syntax SimpleExpr 
    = operatorApp: OperatorApp app
    | identifier: Id name
    | intLit: IntLiteral n
    | floatLit: FloatLiteral f
    | parenExpr: "(" Expression expr ")"
    ;

syntax BinOp 
    = \and: "and" | \or: "or" | \neg: "neg"
    | eq: "=" | imp: "=\>" | arrow: "-\>" | \in: "in"
    | lt: "\<" | gt: "\>" | lte: "\<=" | gte: "\>=" | neq: "\<\>"
    | add: "+" | sub: "-" | mul: "*" | div: "/" | pow: "**" | \mod: "%"
    ;

syntax AttributeList = attributeList: "[" Attribute+ attrs "]";

syntax Attribute 
    = attrSimple: Id name
    | attrKeyVal: Id key ":" Id val
    ;

lexical IntLiteral = [0-9]+;
lexical FloatLiteral = [0-9]+ "." [0-9]+;
lexical Id = [a-z][a-z0-9\-]* !>> [a-z0-9\-];

keyword Reserved = "defmodule" | "using" | "defspace" | "defrule" | "defoperator" 
                 | "defexpression" | "defvar" | "forall" | "exists" | "end"
                 | "and" | "or" | "neg" | "in";
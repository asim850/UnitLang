import java_cup.runtime.Symbol;

%%
%class Myclass
%cup
%column
%line


ch = [A-Za-z]
digit = [0-9]
id = ({ch}|_)(({digit})|{ch}|_)*
floatno = ({digit})*(\.)({digit})+
exp = ({digit})*(\.)?({digit})+(e|E)[+-]?({digit})+
no = (({digit})+|{floatno}|{exp})

%%


"length"       { System.out.println("Keyword: length"); return new Symbol(sym.LENGTH); }
"mass"         { System.out.println("Keyword: mass"); return new Symbol(sym.MASS); }
"time"         { System.out.println("Keyword: time"); return new Symbol(sym.TIME); }
"temperature"  { System.out.println("Keyword: temperature"); return new Symbol(sym.TEMPERATURE); }
"speed"        { System.out.println("Keyword: speed"); return new Symbol(sym.SPEED); }
"acceleration" { System.out.println("Keyword: acceleration"); return new Symbol(sym.ACCELERATION); }
"force"        { System.out.println("Keyword: force"); return new Symbol(sym.FORCE); }
"energy"       { System.out.println("Keyword: energy"); return new Symbol(sym.ENERGY); }
"pressure"     { System.out.println("Keyword: pressure"); return new Symbol(sym.PRESSURE); }
"power"        { System.out.println("Keyword: power"); return new Symbol(sym.POWER); }
"area"      { System.out.println("Keyword: area"); return new Symbol(sym.AREA); }
"volume"    { System.out.println("Keyword: volume"); return new Symbol(sym.VOLUME); }
"speed"     { System.out.println("Keyword: speed"); return new Symbol(sym.SPEED); }
"acceleration" { System.out.println("Keyword: acceleration"); return new Symbol(sym.ACCELERATION); }
"force"     { System.out.println("Keyword: force"); return new Symbol(sym.FORCE); }
"function"     { System.out.println("Keyword: function"); return new Symbol(sym.FUNCTION); }
"return"       { System.out.println("Keyword: return"); return new Symbol(sym.RETURN); }
"input"        { System.out.println("Keyword: input"); return new Symbol(sym.INPUT); }
"show"         { System.out.println("Keyword: show"); return new Symbol(sym.SHOW); }
"in"           { System.out.println("Keyword: in"); return new Symbol(sym.IN); }
"convert"      { System.out.println("Keyword: convert"); return new Symbol(sym.CONVERT); }
"to"           { System.out.println("Keyword: to"); return new Symbol(sym.TO); }
"if"           { System.out.println("Keyword: if"); return new Symbol(sym.IF); }
"else"         { System.out.println("Keyword: else"); return new Symbol(sym.ELSE); }
"const"        { System.out.println("Keyword: const"); return new Symbol(sym.CONST); }

"km" | "m" | "cm" | "mm" | "kg" | "g" | "s" | "ms" | "min" | "h" | "C" | "K" | "F" | "km2" | "m2" | "cm2" | "km3" | "m3" | "cm3" | "km/h" | "m/s" | "m/s2" | "N" | "kg*m/s2" | "kg/m3" | "J" | "Pa" | "W" { 
    System.out.println("Unit: " + yytext()); 
    return new Symbol(sym.UNIT, yytext()); 
}

"+"       { System.out.println("Operator: +"); return new Symbol(sym.PLUS); }
"-"       { System.out.println("Operator: -"); return new Symbol(sym.MINUS); }
"*"       { System.out.println("Operator: *"); return new Symbol(sym.MUL); }
"/"       { System.out.println("Operator: /"); return new Symbol(sym.DIV); }
"%"       { System.out.println("Operator: %"); return new Symbol(sym.MOD); }
"^"       { System.out.println("Operator: ^"); return new Symbol(sym.POW); }

"++"      { System.out.println("Operator: ++"); return new Symbol(sym.INCR); }
"--"      { System.out.println("Operator: --"); return new Symbol(sym.DECR); }


">"       { System.out.println("Operator: >"); return new Symbol(sym.GT); }
"<"       { System.out.println("Operator: <"); return new Symbol(sym.LT); }
">="      { System.out.println("Operator: >="); return new Symbol(sym.GTEQ); }
"<="      { System.out.println("Operator: <="); return new Symbol(sym.LTEQ); }
"=="      { System.out.println("Operator: =="); return new Symbol(sym.EQEQ); }
"!="      { System.out.println("Operator: !="); return new Symbol(sym.NOTEQ); }

"&&"      { System.out.println("Operator: &&"); return new Symbol(sym.AND); }
"||"      { System.out.println("Operator: ||"); return new Symbol(sym.OR); }
"!"       { System.out.println("Operator: !"); return new Symbol(sym.NOT); }


"="       { System.out.println("Operator: ="); return new Symbol(sym.ASSIGN); }
"+="      { System.out.println("Operator: +="); return new Symbol(sym.PLUSEQ); }
"-="      { System.out.println("Operator: -="); return new Symbol(sym.MINUSEQ); }
"*="      { System.out.println("Operator: *="); return new Symbol(sym.MULEQ); }
"/="      { System.out.println("Operator: /="); return new Symbol(sym.DIVEQ); }
"%="      { System.out.println("Operator: %="); return new Symbol(sym.MODEQ); }
"^="      { System.out.println("Operator: ^="); return new Symbol(sym.POWEQ); }


"?"       { System.out.println("Operator: ?"); return new Symbol(sym.QUESTION); }
":"       { System.out.println("Operator: :"); return new Symbol(sym.COLON); }


"("       { System.out.println("Bracket: ("); return new Symbol(sym.LPAREN); }
")"       { System.out.println("Bracket: )"); return new Symbol(sym.RPAREN); }
"{"       { System.out.println("Bracket: {"); return new Symbol(sym.LBRACE); }
"}"       { System.out.println("Bracket: }"); return new Symbol(sym.RBRACE); }
";"       { System.out.println("Delimiter: ;"); return new Symbol(sym.SEMICOLON); }
","       { System.out.println("Delimiter: ,"); return new Symbol(sym.COMMA); }


{id} { 
    System.out.println("Identifier: " + yytext()); 
    return new Symbol(sym.ID, yytext()); 
}
{no} { 
    System.out.println("Number: " + yytext()); 
    return new Symbol(sym.NO, yytext()); 
}


"//".*       { /* Ignore single-line comments */ }
[ \t\r\n\f]+ { /* Ignore whitespace */ }


.         { System.out.println("Lexical Error: Unrecognized character '" + yytext() + "'"); }
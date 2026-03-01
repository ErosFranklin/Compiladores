lexer grammar ExprLexer;

AND : 'and' ;
OR  : 'or' ;
NOT : 'not' ;

EQ : '=' ;
COMMA : ',' ;
SEMI : ';' ;

LPAREN : '(' ;
RPAREN : ')' ;
LCURLY : '{' ;
RCURLY : '}' ;

MAIOR_IGUAL: '>=';
MENOR_IGUAL: '<=';
IGUAL: '==';
DIFERENTE: '!=';

MAIOR: '>';
MENOR: '<';

INT : [0-9]+ ;
ID  : [a-zA-Z_] [a-zA-Z_0-9]* ;
WS  : [ \t\r\n]+ -> skip ;
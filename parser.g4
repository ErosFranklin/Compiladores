grammar Atividade_Compiladores;

parse : expr EOF ;

//Coloquei em uma ordem de precendencia pois haviam uns exemplos que estava aceitando mesmo sendo incorretos

// OR
expr
    : expr OR andExpr   #ouExpr
    | andExpr           #paraAnd
    ;

// AND
andExpr
    : andExpr AND boolAtom   #eExpr
    | boolAtom               #paraBool
    ;

// booleanos
boolAtom
    : relExpr                #comparacaoBooleana
    | LPAREN expr RPAREN     #expressaoEntreParenteses
    ;

// relacionais (somente numeros)
relExpr
    : numAtom op=(MAIOR | MAIOR_IGUAL | MENOR | MENOR_IGUAL | IGUAL | DIFERENTE) numAtom
    ;

// numeros
numAtom
    : INT                    #numero
    | LPAREN numAtom RPAREN  #numeroEntreParenteses
    ;
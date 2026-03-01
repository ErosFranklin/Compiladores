A gramática foi organizada em níveis para garantir a precedência correta entre os operadores.

Os operadores relacionais (>, <, ==, etc.) possuem maior precedência e são avaliados primeiro, pois geram valores booleanos. Em seguida vem o operador AND, que tem precedência maior que o OR, e por último o OR, que é avaliado por último.

Essa separação foi feita criando regras diferentes para:

expressões lógicas (expr e andExpr)

comparações (relExpr)

valores numéricos (numAtom)

Assim, operadores lógicos só podem atuar sobre resultados booleanos e não diretamente sobre números.

A recursão à esquerda nas regras de AND e OR define a associatividade à esquerda, permitindo interpretar corretamente expressões encadeadas.

O uso de parênteses permite alterar a ordem de avaliação quando necessário.
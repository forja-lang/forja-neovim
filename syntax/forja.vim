if exists("b:current_syntax")
  finish
endif

syn clear

syn keyword ForjaKeyword importar variable var constante const mut si sino o mientras para repetir romper continuar funcion fun retornar clase constructor nuevo prestado tipo coincidir caso externo externa hilo canal enviar recibir unir rasgo implementa donde seleccionar tiempo otro cuando requiere asegura siempre resultado anterior este asincrona esperar BD
syn keyword ForjaBoolean verdadero falso nulo
syn keyword ForjaType Entero Decimal Texto Booleano Nulo Exacto Arreglo Mapa Resultado Opcion Funcion CanalEmisor CanalReceptor Tarea Ok Error Alguno Ninguno
syn keyword ForjaBuiltin escribir leer asegurar longitud aleatorio redondear potencia raiz maximo minimo concatenar insertar eliminar contiene claves valores a_caracter a_texto a_entero a_decimal es_entero es_texto es_decimal es_booleano es_lista es_mapa es_nulo es_arreglo tiempo_actual abrir_archivo leer_archivo escribir_archivo crear_directorio existe_archivo

syn match ForjaNumber "\<\d\+\(\.\d\+\)\?\>"
syn match ForjaFunction "\<[a-zA-Z_][a-zA-Z0-9_]*\>\ze\s*("
syn match ForjaOperator "->\|=>\|==\|!=\|>=\|<=\|&&\|||\|+=\|-=\|*=\|/=\|%=\|++\|--\|[+\-*/%=<>!&|:]"
syn match ForjaPunctuation "[{}\[\]();,.;?@]"

syn region ForjaString start=+"+ skip=+\\\"+ end=+"+
syn region ForjaString start=+'+ skip=+\\'+ end=+'+
syn match ForjaComment "//.*$" contains=@Spell
syn match ForjaComment "#.*$" contains=@Spell
syn region ForjaComment start="/\*" end="\*/"

hi def link ForjaKeyword Keyword
hi def link ForjaBoolean Boolean
hi def link ForjaType Type
hi def link ForjaBuiltin Function
hi def link ForjaNumber Number
hi def link ForjaFunction Function
hi def link ForjaOperator Operator
hi def link ForjaPunctuation Delimiter
hi def link ForjaString String
hi def link ForjaComment Comment

let b:current_syntax = "forja"

# Aula 05 - Operador Ternário em Tcl
# ----------------------------------
# Em Tcl, não existe um operador ternário nativo como em C, Python ou Java.
# Mas podemos simular o comportamento usando o comando [expr].
#
# Sintaxe geral:
# set variavel [expr {condicao ? valor_se_verdadeiro : valor_se_falso}]
#
# Isso funciona de forma parecida com:
# if {condicao} {
#     set variavel valor_se_verdadeiro
# } else {
#     set variavel valor_se_falso
# }

# Exemplo prático:
set idade 20

# Se idade >= 18, a variável 'status' recebe "Maior de Idade"
# Caso contrário, recebe "Menor de Idade"
set status [expr {$idade >= 18 ? "Maior de Idade" : "Menor de Idade"}]

puts "Idade: $idade"
puts "Status: $status"

# Outro exemplo usando números
set numero 7
set resultado [expr {$numero % 2 == 0 ? "Par" : "Ímpar"}]

puts "O número $numero é $resultado"

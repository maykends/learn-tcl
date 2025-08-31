# Aula 06 - Operadores Lógicos em Tcl
# ====================================
# && (E lógico), || (OU lógico) e ! (NÃO lógico)

# Criando variáveis para teste
set a 10
set b 5

# Operador AND (&&)
# Só retorna verdadeiro (1) se as duas condições forem verdadeiras
set resultado1 [expr {($a > 5) && ($b < 10)}]
puts "AND (a > 5 E b < 10): $resultado1"

# Operador OR (||)
# Retorna verdadeiro (1) se pelo menos uma condição for verdadeira
set resultado2 [expr {($a == 10) || ($b == 20)}]
puts "OR (a == 10 OU b == 20): $resultado2"

# Operador NOT (!)
# Inverte o valor lógico
set resultado3 [expr {!($a == 10)}]
puts "NOT (NÃO a == 10): $resultado3"

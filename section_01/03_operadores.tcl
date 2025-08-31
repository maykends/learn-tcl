
# ==============================================
# SCRIPT TCL: OPERAÇÕES MATEMÁTICAS BÁSICAS
# ==============================================

# Definindo as variáveis
set a 10
set b 3

# ---- Operações Aritméticas ----
set soma      [expr {$a + $b}]  ;# Adição
set subtracao [expr {$a - $b}]  ;# Subtração
set multiplic [expr {$a * $b}]  ;# Multiplicação
set divisao   [expr {$a / $b}]  ;# Divisão (inteira se ambos são inteiros)
set resto     [expr {$a % $b}]  ;# Resto da divisão
set potencia  [expr {$a ** $b}] ;# Potência (a elevado a b)

# ---- Operações Relacionais ----
set maior     [expr {$a > $b}]
set menor     [expr {$a < $b}]
set igual     [expr {$a == $b}]

# ---- Operações Lógicas ----
set e_logico  [expr {$a && $b}] ;# AND lógico
set ou_logico [expr {$a || $b}] ;# OR lógico
set nao_a     [expr {!$a}]      ;# NOT lógico (inverte o valor de a)

# ===== Saída dos Resultados =====
puts "Variáveis: a = $a, b = $b\n"

puts "---- ARITMÉTICOS ----"
puts "Soma: $a + $b = $soma"
puts "Subtração: $a - $b = $subtracao"
puts "Multiplicação: $a * $b = $multiplic"
puts "Divisão: $a / $b = $divisao"
puts "Resto: $a % $b = $resto"
puts "Potência: $a ** $b = $potencia\n"

puts "---- RELACIONAIS ----"
puts "$a > $b? $maior"
puts "$a < $b? $menor"
puts "$a == $b? $igual\n"

puts "---- LÓGICOS ----"
puts "$a AND $b? $e_logico"
puts "$a OR $b? $ou_logico"
puts "NOT $a? $nao_a"
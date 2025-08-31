
# Exemplo de boas práticas de criação de variáveis em Tcl

# --- Variáveis válidas ---
set nome_usuario "Mayke"       ;# string
set idade 30                   ;# inteiro
set altura 1.75                ;# float
set frutas [list "maçã" "banana" "laranja"] ;# lista
set ativo 1                    ;# booleano (1 = verdadeiro, 0 = falso)

# --- Imprimindo valores ---
puts "Nome: $nome_usuario"
puts "Idade: $idade"
puts "Altura: $altura"
puts "Frutas: $frutas"
puts "Está ativo? $ativo"

# --- Operações matemáticas ---
set soma [expr $idade + 10]
puts "Idade + 10 = $soma"

# --- Acessando elementos da lista ---
puts "Segunda fruta: [lindex $frutas 1]"

# --- Erros comuns (evitar) ---
# set 2idade 20      ;# ERRADO: não pode começar com número
# set nome-usuario "Mayke" ;# ERRADO: não pode usar hífen
# set puts 10        ;# ERRADO: sobrescreve comando Tcl

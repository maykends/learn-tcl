
# O que são Procedures no Tcl?
# - Uma procedure é como uma "função" em Python, C ou Java.
# - Serve para organizar código em blocos reutilizáveis.
# - Em Tcl, usamos o comando proc para criar uma procedure.

proc nome_da_procedure {argumentos} {
    # Bloco de comandos { ... }
    return valor
}

# - nome_da_procedure → o nome da sua função.
# - {argumentos} → lista de variáveis de entrada. Pode ser vazio.
# - O bloco entre { ... } → código que será executado.
# - return → retorna um valor (opcional).


# Exemplo 1: Procedure simples sem argumentos

# Criando uma procedure que apenas imprime uma mensagem
proc saudacao {} {
    puts "Olá, seja bem-vindo ao Tcl!"
}

# Chamando a procedure
saudacao

# Exemplo 2: Procedure com argumentos

# Procedure que recebe um nome como argumento
proc apresentar {nome} {
    puts "Prazer em conhecer você, $nome!"
}

# Chamando a procedure

apresentar "Melzak"
apresentar "Henrique"
apresentar "Mayke"


# Exemplo 3: Procedure que retorna valores

# Procedure que soma dois números
proc soma {a b} {
    set resultado [expr {$a + $b}]
    return $resultado
}

# Chamando a procedure e capturando retorno
set total [soma 10 20]
puts "A soma é: $total"

# Exemplo 4: Argumentos opcionais (com valor padrão)

# Procedure com argumento opcional
proc boasVindas {{nome "Visitante"}} {
    puts "Bem-vindo, $nome!"
}

boasVindas "Mayke"
boasVindas



# Boas práticas com proc:

# - Nomeie procedures com verbos ou ações (calcularMedia, mostrarMensagem).
# - Use return apenas quando precisar devolver um valor.
# - Evite procedures muito longas (melhor quebrar em partes menores).
# Em Tcl, não existem arrays multidimensionais nativos 
# (ex: matrix[2][3]). No entanto, podemos simular esse comportamento usando 
# arrays associativos com chaves compostas.

# A ideia é usar chaves que representam múltiplas dimensões, 
# geralmente separadas por vírgulas ou outros delimitadores:

# set array_name(dim1,dim2,dim3) value

# 1. Matriz 2D (2 dimensões)
# Criando uma matriz 3x3
set matriz(0,0) 1
set matriz(0,1) 2
set matriz(0,2) 3
set matriz(1,0) 4
set matriz(1,1) 5
set matriz(1,2) 6
set matriz(2,0) 7
set matriz(2,1) 8
set matriz(2,2) 9

# Acessando um elemento
puts $matriz(1,2)  ;# Saída: 6 (linha 1, coluna 2)

# 2. Array 3D (3 dimensões)

# Sistema de coordenadas x, y, z
set space(1,2,3) "Ponto A"
set space(4,5,6) "Ponto B"

puts $space(1,2,3)  ;# Saída: Ponto A


# Iterando sobre Arrays Multidimensionais
# Método 1: Usando array names com filtro

# Encontrar todas as chaves que começam com "1,"
foreach key [array names matriz "1,*"] {
    puts "Chave: $key, Valor: $matriz($key)"
}

# Saída:
# Chave: 1,0, Valor: 4
# Chave: 1,1, Valor: 5
# Chave: 1,2, Valor: 6

# Método 2: Loops aninhados

# Para uma matriz 3x3
for {set i 0} {$i < 3} {incr i} {
    for {set j 0} {$j < 3} {incr j} {
        puts "matriz($i,$j) = $matriz($i,$j)"
    }
}

# Técnicas Avançadas
# 1. Usando listas como chaves

# Criando chave com lista
set key [list 1 2 3]
set space($key) "Valor especial"

# Acessando
puts $space([list 1 2 3])  ;# Saída: Valor especial

# 2. Função para acessar elementos

proc get_element {array_name args} {
    return [set ${array_name}($args)]
}

get_element matriz 1 2  ;# Retorna 6


# Vantagens e Desvantagens
# ✅ Vantagens:
# - Flexibilidade total no número de dimensões
# - Chaves podem ser de qualquer tipo (números, strings, etc.)
# - Fácil implementação

# ❌ Desvantagens:
# - Não há verificação de limites automática
# - Performance ligeiramente inferior a arrays nativos
# - Sintaxe mais verbosa


# Alternativa: Listas de Listas: Para casos onde você precisa de estrutura mais rígida:

# Matriz 2x2 usando listas
set matriz {
    {1 2}
    {3 4}
}

# Acessando elemento [1][0]
puts [lindex $matriz 1 0]  ;# Saída: 3

# Use delimitadores consistentes. Vírgula é comum, mas você pode usar outros:

set matrix(1-2-3) "valor"  ;# Com hífen
set matrix(1.2.3) "valor"  ;# Com ponto




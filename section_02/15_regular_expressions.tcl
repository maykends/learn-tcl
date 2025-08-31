#!/usr/bin/tclsh

# =============================================
# SCRIPT RESUMO: EXPRESSÕES REGULARES EM TCL
# =============================================

puts "=== EXPRESSÕES REGULARES EM TCL ===\n"

# ---------------------------------------------------------------------
# 1. COMANDO BÁSICO: regexp
# ---------------------------------------------------------------------
# Sintaxe: regexp <padrão> <string> ?variáveis...?
# Retorna 1 se encontrar, 0 se não encontrar

set texto "Olá123Mundo"

# Verifica se há dígitos na string
if {[regexp {\d+} $texto]} {
    puts "1. ✅ Encontrou números no texto: $texto"
} else {
    puts "1. ❌ Não encontrou números"
}

# ---------------------------------------------------------------------
# 2. CAPTURANDO PARTES DO TEXTO
# ---------------------------------------------------------------------
set email "maria@empresa.com.br"

# Grupos de captura: (\w+) captura usuário, (@\w+\.\w+) captura domínio
regexp {(\w+)@(\w+\.\w+)} $email usuario dominio
puts "2. 📧 Email: $email"
puts "   👤 Usuário: $usuario"
puts "   🌐 Domínio: $dominio\n"

# ---------------------------------------------------------------------
# 3. PADRÕES BÁSICOS (METACARACTERES)
# ---------------------------------------------------------------------
puts "3. 🎯 Padrões básicos em ação:"

# \d - Dígitos
regexp {\d+} "ABC123" numero
puts "   \\d - Dígitos encontrados: $numero"

# \w - Caracteres de palavra  
regexp {\w+} "!hello_world!" palavra
puts "   \\w - Palavra encontrada: $palavra"

# . - Qualquer caractere (exceto newline)
regexp {a.c} "abc aec axc" match
puts "   .  - Match com qualquer caractere: $match"

# [] - Classe de caracteres
regexp {[aeiou]{2}} "hello world" vogais
puts "   [] - Duas vogais seguidas: $vogais"

# [^] - Classe negada
regexp {[^0-9]+} "123abc456" nao_numeros
puts "   [^] - Não-números: $nao_numeros\n"

# ---------------------------------------------------------------------
# 4. QUANTIFICADORES
# ---------------------------------------------------------------------
puts "4. 🔢 Quantificadores:"

# * - Zero ou mais
regexp {a*b} "aaab" match1
puts "   *  - Zero ou mais 'a': $match1"

# + - Um ou mais  
regexp {a+b} "aaab" match2
puts "   +  - Um ou mais 'a': $match2"

# ? - Zero ou um
regexp {a?b} "ab" match3
puts "   ?  - Zero ou um 'a': $match3"

# {n} - Exatamente n
regexp {a{3}} "aaa" match4
puts "   {n} - Exatamente 3 'a': $match4"

# {n,m} - Entre n e m
regexp {a{2,4}} "aaaaa" match5
puts "   {n,m} - Entre 2-4 'a': $match5\n"

# ---------------------------------------------------------------------
# 5. ÂNCORAS: ^ e $
# ---------------------------------------------------------------------
puts "5. ⚓ Âncoras:"

# ^ - Início da string
set linha "Erro: sistema falhou"
if {[regexp {^Erro} $linha]} {
    puts "   ^  - Linha começa com 'Erro'"
}

# $ - Fim da string  
set arquivo "relatorio.pdf"
if {[regexp {\.pdf$} $arquivo]} {
    puts "   \$  - Arquivo termina com '.pdf'"
}
puts ""

# ---------------------------------------------------------------------
# 6. COMANDO regsub - SUBSTITUIÇÃO
# ---------------------------------------------------------------------
# Sintaxe: regsub <padrão> <string> <substituição> <variável_resultado>

set preco "R$ 99,99"
regsub {,} $preco "." preco_formatado
puts "6. 🔄 Substituição com regsub:"
puts "   Original: $preco"
puts "   Formatado: $preco_formatado\n"

# ---------------------------------------------------------------------
# 7. OPÇÕES DO COMANDO regexp
# ---------------------------------------------------------------------
set texto "CASA casa Casa"

# -nocase: Ignora maiúsculas/minúsculas
set count [regexp -all -nocase {casa} $texto]
puts "7. ⚙️  Opções:"
puts "   -nocase: Encontrou $count ocorrências de 'casa'"

# -all: Todas as ocorrências
set matches [regexp -all -inline {[A-Za-z]+} $texto]
puts "   -all: Todas as palavras: $matches\n"

# ---------------------------------------------------------------------
# 8. EXEMPLOS PRÁTICOS
# ---------------------------------------------------------------------
puts "8. 🛠️  Exemplos práticos:"

# Validar telefone
proc validar_telefone {tel} {
    return [regexp {^\(\d{2}\) \d{4,5}-\d{4}$} $tel]
}

# Validar email  
proc validar_email {email} {
    return [regexp {^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$} $email]
}

# Testando as funções
puts "   📞 (11) 9999-8888: [validar_telefone {(11) 9999-8888}]"
puts "   📧 usuario@email.com: [validar_email {usuario@email.com}]"

# ---------------------------------------------------------------------
# 9. DICAS IMPORTANTES
# ---------------------------------------------------------------------
puts "\n9. 💡 Dicas importantes:"
puts "   • Use {} em vez de \"\" para padrões regex"
puts "   • Escape caracteres especiais com \\"
puts "   • Use ( ) para grupos de captura"  
puts "   • Prefira (?: ) para grupos não-capturantes"
puts "   • Teste sempre seus padrões com diferentes inputs"

# ---------------------------------------------------------------------
# 10. EXEMPLO COMPLETO: PROCESSAR LOG
# ---------------------------------------------------------------------
set log_line "ERROR 2024-01-15 14:30:25 - Database connection failed"

if {[regexp {(\w+) (\d{4}-\d{2}-\d{2}) (\d{2}:\d{2}:\d{2}) - (.*)} $log_line -> nivel data hora mensagem]} {
    puts "\n10. 📊 Processamento de log:"
    puts "   Nível: $nivel"
    puts "   Data: $data" 
    puts "   Hora: $hora"
    puts "   Mensagem: $mensagem"
}

puts "\n=== FIM DO RESUMO ==="
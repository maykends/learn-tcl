

# for {inicialização} {condição} {incremento} {
#     # corpo do loop
# }

for {set i 1} {$i < 11} {incr i} {
    puts "$i² = [expr {pow($i, 2)}]"
}

# Partes do for:
# {set i 1} → Começa com i = 1 (só roda uma vez)
# {$i < 11} → Enquanto i for menor que 11 (verifica toda vez)
# {incr i} → Aumenta i em 1 (depois de cada repetição)
# {puts...} → Código que se repete (o que você quer fazer várias vezes)
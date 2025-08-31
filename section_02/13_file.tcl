#!/usr/bin/env tclsh
# Script: ev_analysis.tcl
# Objetivo: Analisar dados de veículos elétricos a partir do CSV fornecido

# Nome do arquivo CSV
set filename "Electric_Vehicle_Population_Data.csv"

# Arrays principais
array set vehicles {}
array set stateCount {}
array set makeCount {}

set maxRange -1
set bestModel ""

# Abrir arquivo CSV
set fp [open $filename r]
# Ler cabeçalho
set header [gets $fp]
set columns [split $header ","]

# Mapear índices das colunas importantes
set vinIndex   [lsearch -exact $columns "VIN (1-10)"]
set stateIndex [lsearch -exact $columns "State"]
set makeIndex  [lsearch -exact $columns "Make"]
set modelIndex [lsearch -exact $columns "Model"]
set rangeIndex [lsearch -exact $columns "Electric Range"]

# Contador total de veículos
set total 0

# Ler linhas do CSV
while {[gets $fp line] >= 0} {
    # Ignorar linhas vazias
    if {[string trim $line] eq ""} continue

    # Quebrar por vírgula
    set fields [split $line ","]

    # Extrair campos
    set vin   [lindex $fields $vinIndex]
    set state [lindex $fields $stateIndex]
    set make  [lindex $fields $makeIndex]
    set model [lindex $fields $modelIndex]
    set range [lindex $fields $rangeIndex]

    # Salvar no array vehicles usando VIN como chave
    set vehicles($vin) [list $state $make $model $range]

    # Contar por estado e marca
    incr stateCount($state)
    incr makeCount($make)

    # Verificar autonomia máxima
    if {$range ne "" && [string is integer -strict $range]} {
        if {$range > $maxRange} {
            set maxRange $range
            set bestModel "$make $model ($state)"
        }
    }

    incr total
}
close $fp

# ---- Calcular percentuais ----
proc calcDistribution {counts total} {
    set result {}
    foreach key [array names counts] {
        set percent [expr {100.0 * $counts($key) / $total}]
        lappend result [list $key $percent]
    }
    # Ordenar do maior para o menor
    set result [lsort -real -decreasing -index 1 $result]
    return $result
}

set stateDist [calcDistribution stateCount $total]
set makeDist  [calcDistribution makeCount $total]

# ---- Gravar arquivos ----
set fp [open "state.txt" w]
foreach item $stateDist {
    puts $fp "[lindex $item 0] - [format %.2f [lindex $item 1]]%"
}
close $fp

set fp [open "make.txt" w]
foreach item $makeDist {
    puts $fp "[lindex $item 0] - [format %.2f [lindex $item 1]]%"
}
close $fp

# ---- Mostrar modelo com maior autonomia ----
puts "Modelo com maior autonomia elétrica: $bestModel com $maxRange milhas."
puts "Resultados salvos em state.txt e make.txt"



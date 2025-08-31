set rand [expr rand()]

if {$rand < 0.33} {
    set semaphore "red"
} elseif {$rand < 0.66} {
    set semaphore "yellow"
} else {
    set semaphore "green"
}
puts "Semaphore is $semaphore"
#Random number for the distance
#
set distance [expr rand()*100]
puts "Distance = $distance m"
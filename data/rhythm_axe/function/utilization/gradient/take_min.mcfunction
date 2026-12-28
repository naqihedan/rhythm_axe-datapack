#arg:min_index
$data modify storage rhythm_axe:gradient ordered append from storage rhythm_axe:gradient pending[$(min_index)]
$data modify storage rhythm_axe:gradient sorted append from storage rhythm_axe:gradient colors[$(min_index)]
$data remove storage rhythm_axe:gradient pending[$(min_index)]
$data remove storage rhythm_axe:gradient colors[$(min_index)]

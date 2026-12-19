#arg:key
$execute unless data storage rhythm_axe:rating_tmp results."$(key)" run return 0
$execute if data storage rhythm_axe:rating_tmp results."$(key)".reason run return run function rhythm_axe:rating/reason with storage rhythm_axe:rating_tmp results."$(key)"
$function rhythm_axe:rating/tab with storage rhythm_axe:rating players."$(key)"
$function rhythm_axe:rating/report with storage rhythm_axe:rating_tmp results."$(key)"

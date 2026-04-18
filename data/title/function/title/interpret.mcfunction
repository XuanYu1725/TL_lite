execute unless entity 0-0-1-2-3 run summon text_display 0.0 0.0 0.0 {UUID:uuid("0-0-1-2-3")}

# text_component nether_ninjas:io should be writen in the format of {"text":"...","color":"...","bold":true/false,...}
execute as 0-0-1-2-3 run function title:title/_conv_text

execute unless data storage nether_ninjas:io step run data modify storage nether_ninjas:io step set value 1

data modify storage nether_ninjas:io series set value []
data modify storage nether_ninjas:io series append from storage nether_ninjas:io text_final
function title:title/_generate_series

data remove storage nether_ninjas:io step
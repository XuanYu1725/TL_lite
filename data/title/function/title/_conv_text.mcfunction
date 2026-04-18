data modify entity @s text set from storage nether_ninjas:io text_component
data modify storage nether_ninjas:io text_interpret set from entity @s text

data modify storage nether_ninjas:io text_final set from storage nether_ninjas:io text_interpret.extra
data modify storage nether_ninjas:io text_final insert 0 from storage nether_ninjas:io text_interpret
data remove storage nether_ninjas:io text_final[].extra
data remove storage nether_ninjas:io text_final[].hover_event
data remove storage nether_ninjas:io text_final[].click_event
data remove storage nether_ninjas:io text_final[].insertion
data remove storage nether_ninjas:io text_final[].interpret
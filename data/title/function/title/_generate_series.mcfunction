# remove last character
data modify storage nether_ninjas:io text_final[-1].text set string storage nether_ninjas:io text_final[-1].text 0 -1

# remove empty text
data modify storage nether_ninjas:io temp_nul set from storage nether_ninjas:io text_final[-1].text
execute if data storage nether_ninjas:io {temp_nul:""} run data remove storage nether_ninjas:io text_final[-1]

# append
data modify storage nether_ninjas:io series append from storage nether_ninjas:io text_final

# end condition
execute if data storage nether_ninjas:io text_final[0] run function title:title/_generate_series
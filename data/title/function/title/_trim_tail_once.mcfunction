execute if data storage nether_ninjas:io text_final[0] unless data storage nether_ninjas:io text_final[-1].text run data remove storage nether_ninjas:io text_final[-1]

execute if data storage nether_ninjas:io text_final[0] if data storage nether_ninjas:io text_final[-1].text run data modify storage nether_ninjas:io text_final[-1].text set string storage nether_ninjas:io text_final[-1].text 0 -1

data modify storage nether_ninjas:io temp_nul set value "__not_empty__"
execute if data storage nether_ninjas:io text_final[0] if data storage nether_ninjas:io text_final[-1].text run data modify storage nether_ninjas:io temp_nul set from storage nether_ninjas:io text_final[-1].text
execute if data storage nether_ninjas:io {temp_nul:""} run data remove storage nether_ninjas:io text_final[-1]

scoreboard players remove #TitleRemain titile.timer_temp 1

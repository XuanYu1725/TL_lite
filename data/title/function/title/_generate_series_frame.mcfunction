scoreboard players operation #TitleRemain title.timer_temp = #TitleStep title.timer_temp

execute if score #TitleRemain title.timer_temp matches 1.. if data storage nether_ninjas:io text_final[0] run function title:title/_trim_tail_step

execute if data storage nether_ninjas:io text_final[0] run data modify storage nether_ninjas:io series append from storage nether_ninjas:io text_final
execute if data storage nether_ninjas:io text_final[0] run function title:title/_generate_series

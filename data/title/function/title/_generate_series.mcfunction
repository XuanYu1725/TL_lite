execute store result score #TitleStep title.timer_temp run data get storage nether_ninjas:io step 1
execute if score #TitleStep title.timer_temp matches ..0 run scoreboard players set #TitleStep title.timer_temp 1

execute if data storage nether_ninjas:io text_final[0] run function title:title/_generate_series_frame
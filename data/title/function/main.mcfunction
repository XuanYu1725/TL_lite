scoreboard objectives add title.timer dummy
scoreboard objectives add title.timer_temp dummy
scoreboard objectives add title.remove_timer dummy

execute as @e[tag=dialog_title] run function title:title/main with entity @s data
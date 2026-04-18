scoreboard objectives add titile.timer dummy
scoreboard objectives add titile.timer_temp dummy
scoreboard objectives add titile.remove_timer dummy

execute as @e[tag=dialog_title] run function title:title/main with entity @s data
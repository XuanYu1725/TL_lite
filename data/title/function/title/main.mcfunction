scoreboard players add @s[tag=!dialog_finished] titile.timer 1
scoreboard players add @s[tag=dialog_finished] titile.remove_timer 1
execute store result score pause_tick titile.timer_temp run data get entity @s data.pause_tick 1.0
scoreboard players operation @s titile.timer_temp = @s titile.timer
scoreboard players operation @s titile.timer_temp %= pause_tick titile.timer_temp

execute if score @s[tag=!dialog_finished] titile.timer_temp matches 0 run function title:title/next_title with entity @s data
$execute if score @s[tag=dialog_finished] titile.remove_timer matches $(clear_tick).. run kill @s
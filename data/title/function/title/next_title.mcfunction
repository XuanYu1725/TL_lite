data modify entity @s text set from entity @s data.series[-1]
data remove entity @s data.series[-1]
execute unless data entity @s data.series[0] run tag @s add dialog_finished

$execute at @s run playsound $(sound) master @a ~ ~ ~ 1 $(pitch)
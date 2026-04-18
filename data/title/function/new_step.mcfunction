$data modify storage nether_ninjas:io text_component set value $(text_component)
$data modify storage nether_ninjas:io step set value $(step)

function title:title/interpret

$summon text_display ~ ~ ~ {data:{pause_tick:$(pause_tick), clear_tick:$(clear_tick), sound:$(sound), pitch:$(pitch)},alignment:"center",billboard:"center", see_through:1b, line_width:120,Tags:["dialog_title",$(tag),"temp1"]}
data modify entity @n[type=text_display,tag=temp1] data.series set from storage nether_ninjas:io series
tag @n[type=text_display,tag=temp1] remove temp1

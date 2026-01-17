title @a times 20 80 20
title @a title {"text":"☠ Magma Infusion ☠","color":"dark_red","bold":true}
title @a actionbar {"text":"Version: 1.21.8 • By: Elpollo097","color":"gray","italic":true}
execute as @a at @s run playsound minecraft:entity.blaze.shoot master @a ~ ~ ~ 1 0.8
execute as @a at @s run particle minecraft:lava ~ ~1 ~ 0.5 0.5 0.5 0 10 force
execute as @a at @s run particle minecraft:flame ~ ~1 ~ 0.5 0.5 0.5 0.1 20 force
title @a times 20 100 20

gamerule send_command_feedback false
gamerule command_block_output false 

scoreboard objectives add magma dummy
scoreboard objectives add magma_comer dummy
scoreboard objectives add check dummy
scoreboard players add check check 0
scoreboard objectives add magma.max dummy
execute if score check check matches ..0 run scoreboard players add Max magma.max 200
execute if score check check matches ..0 run scoreboard players add check check 1

tellraw @a ["",{"text":"☠ ","color":"dark_red","bold":true},{"text":"Magma Block Consumed ","color":"gold","bold":true},{"score":{"name":"magma","objective":"magma_comer"},"color":"yellow","bold":true},{"text":" Items!","color":"gold","bold":true},{"text":" ☠","color":"dark_red","bold":true}]
tellraw @a ["\n",{"text":"🔧 Edit Time 🔧","color":"aqua","bold":true},"\n",{"text":"[Time set]","color":"green","click_event":{"action":"run_command","command":"function suelo:settime"}}]
advancement grant @a until suelo:magma/root
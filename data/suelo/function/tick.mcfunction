# Detectar cuando un item esta sobre un bloqeu de magma
execute as @e[type=minecraft:item,nbt={OnGround:1b}] at @s if block ~ ~-1 ~ minecraft:magma_block run scoreboard players remove @s magma 1
execute as @e[type=minecraft:item,nbt={OnGround:1b}] at @s if block ~ ~-1 ~ minecraft:magma_block run execute store result storage bomba:tick x int 1 run scoreboard players get @s magma

execute store result storage bomba:tick m int 1 run scoreboard players get Max magma.max

function suelo:setnumber with storage bomba:tick

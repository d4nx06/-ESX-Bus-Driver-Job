# 🚌 ESX / ox_core Bus Driver Job

**Bus Driver Job:** Drive a city bus along preset routes, stop at marked stations, let passengers board, earn money per stop, and return the vehicle to the depot after completing your shift.

## 📘 Description
This script adds a complete public transport job to your FiveM server. Players start at the bus depot, interact with an NPC, select a route, and automatically receive a bus. Each route contains multiple stops marked on the map. At every stop, the bus freezes for a short time and opens its doors to simulate passengers boarding. Drivers earn money per stop and must return the bus to the depot at the end of the route, where a delete marker appears to finish the job.  
The system includes GPS routing, stop markers, automatic vehicle spawning, localization, and ox_lib‑based UI.

## ✨ Features
- NPC interaction at the depot  
- Route selection via ox_lib  
- Automatic bus spawning  
- GPS route to each stop  
- Stop markers  
- Freeze + door animation  
- Payment per stop  
- GPS route back to depot  
- Bus delete marker  
- Multi‑language support (JSON)

## 📦 Requirements
- ox_lib  
- ox_target  
- ESX or ox_core  
- (optional) ox_inventory  
- locals/de-DE.json & locals/us-EN.json  
- client.lua, server.lua, config.lua, fxmanifest.lua

## 🧩 How It Works
1. Player talks to depot NPC  
2. Selects a route  
3. Bus spawns automatically  
4. GPS guides to each stop  
5. Bus freezes + doors open  
6. Player earns money  
7. After last stop → GPS back to depot  
8. Delete marker appears  
9. Bus is removed → job finished

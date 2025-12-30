ESX = exports['es_extended']:getSharedObject()

CreateThread(function()
    while not ESX.IsPlayerLoaded() do
        Wait(100)
    end
end)

CreateThread(function()
    while true do
        local data = ESX.GetPlayerData()

        SendNUIMessage({
            action = "player",
            cash = data.money,
            bank = data.accounts[3].money,
            job = data.job.label
        })

        Wait(1500)
    end
end)

CreateThread(function()
    while true do
        local ped = PlayerPedId()

        SendNUIMessage({
            action = "status",
            health = GetEntityHealth(ped) - 100,
            armor = GetPedArmour(ped),
            stamina = 100 - GetPlayerSprintStaminaRemaining(PlayerId())
        })

        Wait(500)
    end
end)

CreateThread(function()
    while true do
        TriggerEvent('esx_status:getStatus', 'hunger', function(hunger)
            TriggerEvent('esx_status:getStatus', 'thirst', function(thirst)
                SendNUIMessage({
                    action = "needs",
                    hunger = hunger.getPercent(),
                    thirst = thirst.getPercent()
                })
            end)
        end)
        Wait(1500)
    end
end)

CreateThread(function()
    while true do
        local ped = PlayerPedId()
        local veh = GetVehiclePedIsIn(ped, false)

        if veh ~= 0 then
            SendNUIMessage({
                action = "vehicle",
                show = true,
                speed = math.floor(GetEntitySpeed(veh) * 3.6),
                fuel = math.floor(GetVehicleFuelLevel(veh))
            })
        else
            SendNUIMessage({
                action = "vehicle",
                show = false
            })
        end

        Wait(200)
    end
end)

local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Rodux = require(ReplicatedStorage.Packages.Rodux)
local Sift = require(ReplicatedStorage.Packages.Sift)
local Knit = require(ReplicatedStorage.Packages.Knit)

local GameData = require(ReplicatedStorage.GameData)

local Array, Dictionary = Sift.Array, Sift.Dictionary


local function rootReducer(state,action)
    state = state or {}
    
    return state
end

return {
    new = function(initialState, middlewares)
        local reducer = function(state,action)
            if action.type == "SET_DATA" then
                local data = action.payload
            elseif action.type == "RESET_DATA" then
                return rootReducer(nil,{})
            end
            return rootReducer(state,action)
        end
        return Rodux.Store.new(reducer,initialState, middlewares)
    end,
    __template = rootReducer(nil,{})
}
--!strict
local panel = require("ui/deploys")
local T = {}

local function facts(): any
    return {
        repository = {base_branch = "master", deploy_command = true},
        deploy = {last_passed = "1234567890", held = false, fails_in_row = 2},
        undeployed = {{ticket = "r1#01", title = "Правка"}},
        deploys = {},
    }
end

local function checkBlocked(f: any)
    local actions = panel.on_ship(f, {})
    assert(#actions == 1 and actions[1].kind == "notice")
    local found = false
    for _, item in panel.view(f) do
        assert(item.kind ~= "button")
        if item.markdown == actions[1].text then found = true end
    end
    assert(found)
end

function T.test_ready()
    local f = facts()
    local plan = panel.view(f)
    assert(plan[2].markdown == "Последняя успешная выкладка в CM — 12345678")
    assert(plan[3].markdown == "Неудачных попыток подряд — 2")
    assert(plan[5].markdown == "r1#01 — Правка")
    local button = plan[6]
    assert(button.kind == "button" and button.id == "ship" and button.confirm == true)
    assert(button.label == "Выложить master")
    local actions = panel.on_ship(f, {})
    assert(#actions == 1 and actions[1].kind == "deploy")
end

function T.test_empty()
    local f = facts()
    f.undeployed = {}
    f.deploy.last_passed = ""
    f.deploy.fails_in_row = 0
    checkBlocked(f)
    local plan = panel.view(f)
    assert(plan[2].markdown == "Успешных выкладок в CM пока нет.")
    assert(plan[3].markdown == "Неудачных попыток подряд — 0")
end

function T.test_settings()
    local f = facts()
    f.repository.deploy_command = false
    checkBlocked(f)
    f.repository.deploy_command = true
    f.deploy.held = true
    checkBlocked(f)
end

function T.test_busy()
    for _, state in {"waiting", "running"} do
        local f = facts()
        f.deploys = {
            {id = 2, state = "cancelled", commit = ""},
            {id = 1, state = state, commit = ""},
        }
        checkBlocked(f)
    end
end

function T.test_history_and_ticket_limit()
    local f = facts()
    f.undeployed = table.create(30, f.undeployed[1])
    f.deploys = {
        {id = 6, state = "nothing_to_release", commit = "", version = "v2", reason = "Уже опубликовано"},
        {id = 5, state = "rolled_back", commit = "abcdef123", tickets = 4},
        {id = 4, state = "held", commit = ""},
        {id = 3, state = "cancelled", commit = ""},
        {id = 2, state = "passed", commit = ""},
        {id = 1, state = "passed", commit = ""},
    }
    local plan = panel.view(f)
    assert(plan[4].markdown == "**Ждут выкладки (первые 30)**")
    assert(plan[35].kind == "button")
    assert(#plan == 41)
    assert(plan[37].markdown == "№6 · Нет изменений · v2 · Уже опубликовано")
    assert(plan[38].markdown == "№5 · Откат · abcdef12 · задач 4")
    assert(plan[41].markdown == "№2 · Успешно")
end

return T

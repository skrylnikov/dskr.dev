--!strict
local M = {}
local labels: {[string]: string} = {
    waiting = "В очереди", running = "В процессе", passed = "Успешно",
    rolled_back = "Откат", held = "Приостановлена", cancelled = "Отменена",
    nothing_to_release = "Нет изменений",
}

local function blocked(f: any): string?
    if #f.undeployed == 0 then return "Нет задач в ожидании выкладки." end
    if not f.repository.deploy_command then return "Команда выкладки не подтверждена в CM." end
    if f.deploy.held then return "Выкладки приостановлены." end
    for _, d in f.deploys do
        if d.state == "waiting" then return "Выкладка уже в очереди." end
        if d.state == "running" then return "Выкладка уже идёт." end
    end
    return nil
end

local function summary(d: any): string
    local text = `№{d.id} · {labels[d.state] or d.state}`
    if d.commit ~= "" then
        text ..= ` · {string.sub(d.commit, 1, 8)} · задач {d.tickets}`
    end
    if d.state == "nothing_to_release" then
        if d.version ~= "" then text ..= ` · {d.version}` end
        if d.reason ~= "" then text ..= ` · {d.reason}` end
    end
    return text
end

function M.view(f: any): {any}
    local plan: {any} = {}
    local function line(s: string)
        table.insert(plan, {kind = "text", markdown = s})
    end
    local branch = f.repository.base_branch
    table.insert(plan, {kind = "title", text = `Выкладки · {branch}`})
    local sha = f.deploy.last_passed
    line(if sha == "" then "Успешных выкладок в CM пока нет." else `Последняя успешная выкладка в CM — {string.sub(sha, 1, 8)}`)
    line(`Неудачных попыток подряд — {f.deploy.fails_in_row}`)

    local n = #f.undeployed
    if n > 0 then
        line(if n == 30 then "**Ждут выкладки (первые 30)**" else `**Ждут выкладки ({n})**`)
        for _, t in f.undeployed do line(`{t.ticket} — {t.title}`) end
    end
    local reason = blocked(f)
    if reason then
        line(reason)
    else
        table.insert(plan, {kind = "button", id = "ship", label = `Выложить {branch}`, confirm = true})
    end

    if #f.deploys > 0 then line("**Последние выкладки CM**") end
    for i = 1, math.min(5, #f.deploys) do line(summary(f.deploys[i])) end
    return plan
end

function M.on_ship(f: any, form: any): {any}
    local reason = blocked(f)
    if reason then return {{kind = "notice", text = reason}} end
    return {{kind = "deploy"}}
end

return M

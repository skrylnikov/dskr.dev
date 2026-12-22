Выкладки dskr.dev

Write the panel `.cm/luau/ui/deploys.luau` of the Repository dskr.dev (a Project panel: it gets the facts of every Repository of the Project).

Goal: Show the last successful CM deploy, pending Tickets, consecutive failures and the five latest deploys in Russian. Offer a confirmed Deploy button only when Tickets are pending, the command is confirmed, deploys are enabled and no deploy is queued or running.

Why the Foreman proposes it: On 20 Dec the person asked why Orbital was missing after merge and requested a push. On 22 Dec they asked about Ticket status, deploy configuration and deployment three times. CM currently shows four pending Tickets, one rollback and one queued deploy.

How:
1. Read `cm luau guide` first: the facts a panel gets, its plan elements, the actions and the sandbox.
2. Put the logic in functions of the module and test them in `.cm/luau/ui/deploys_test.luau` (`test_*` functions on hand-made facts).
3. Before you finish, run `cm luau check 1 ui/deploys.luau` in your working folder: the Merge train's check and the panel's `view` on the live facts. Fix every problem it names.
4. Change nothing outside `.cm/luau/`.

Criteria: `cm luau check 1 ui/deploys.luau` says `ok`; the panel shows the goal on the live facts; every button has its `on_<id>` handler.

A draft from the Foreman, checked on the live facts; start from it and change what the goal needs:

```luau
--!strict
local M = {}
local labels: {[string]: string} = {
    waiting = "В очереди", running = "В процессе", passed = "Успешно",
    rolled_back = "Откат", held = "Приостановлена", cancelled = "Отменена",
    nothing_to_release = "Нет изменений",
}

local function blocked(f: any): string?
    if not f.repository.deploy_command then return "Команда выкладки не подтверждена в CM." end
    if f.deploy.held then return "Выкладки приостановлены." end
    for _, d in f.deploys do
        if d.state == "waiting" or d.state == "running" then return "Выкладка уже запрошена." end
    end
    return nil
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
    if f.deploy.fails_in_row > 0 then line(`Неудачных попыток подряд — {f.deploy.fails_in_row}`) end
    local n = #f.undeployed
    line(if n == 0 then "Нет задач в ожидании выкладки." elseif n == 30 then "**Ждут выкладки (первые 30)**" else `**Ждут выкладки ({n})**`)
    for _, t in f.undeployed do line(`{t.ticket} — {t.title}`) end
    local reason = blocked(f)
    if reason then
        line(reason)
    elseif n > 0 then
        table.insert(plan, {kind = "button", id = "ship", label = `Выложить {branch}`, confirm = true})
    end
    if #f.deploys > 0 then line("**Последние выкладки CM**") end
    for _, d in f.deploys do
        local detail = if d.state == "nothing_to_release" then ` {d.version} {d.reason}` else ""
        local summary = if d.commit == "" then "" else ` · {string.sub(d.commit, 1, 8)} · задач {d.tickets}`
        line(`№{d.id} · {labels[d.state] or d.state}{summary}{detail}`)
    end
    return plan
end

function M.on_ship(f: any, form: any): {any}
    local reason = blocked(f)
    if reason then return {{kind = "notice", text = reason}} end
    if #f.undeployed == 0 then return {{kind = "notice", text = "Нет задач в ожидании выкладки."}} end
    return {{kind = "deploy"}}
end

return M
```
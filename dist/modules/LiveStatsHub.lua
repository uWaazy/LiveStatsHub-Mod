-- LiveStatsHub.lua — Loader leve do PES 2021 Live Stats Hub v1.0.0
-- 100% universal e agnostico a patch.
-- Sem pcall/xpcall/require/dofile (compativel com Sider 7 LuaJIT).

local m = { version = "1.0.0" }

local dll = nil
local started = false
local hooked = false
local hook_cooldown = 0
local frame_tick = 0
local last_in_match = -1

local cur_home_tid = 0
local cur_away_tid = 0
local boo_enabled = true
local boo_path = nil
local active_boo_snd = nil
local vol_buf = nil
local info_buf = nil
local last_boo_label = ""

if ffi and not ffi._ush_cdef_v4 then
    ffi.cdef[[
        int  ush_start(const char* base_dir);
        int  ush_ensure_hook(void);
        void ush_set_in_match(int in_match);
        void ush_toggle(void);
        int  ush_poll_ex_boo(unsigned int home_tid, unsigned int away_tid, float* out_vol, char* out_info, int info_sz);
        int  ush_get_update_banner(char* out_buf, int buf_sz);
        int  ush_trigger_update(void);
        void ush_stop(void);
    ]]
    ffi._ush_cdef_v4 = true
end

local function stop_boo_audio()
    if active_boo_snd then
        if active_boo_snd.fade_to then
            active_boo_snd:fade_to(0, 0.35)
        elseif active_boo_snd.finish then
            active_boo_snd:finish()
        end
        active_boo_snd = nil
    end
end

local function resolve_boo_audio(sider_dir)
    local candidates = {
        (sider_dir or "") .. "modules\\LiveStatsHub\\boo.mp3",
        (sider_dir or "") .. "modules\\UniversalStatsHub\\boo.mp3",
        (sider_dir or "") .. "modules\\ExPlayerBoo\\boo.mp3",
    }
    for i = 1, #candidates do
        local f = io.open(candidates[i], "rb")
        if f then
            f:close()
            return candidates[i]
        end
    end
    return nil
end

local function load_dll(sider_dir)
    if not ffi then
        log("[LiveStatsHub] ERRO: ffi indisponivel (habilite luajit.ext.enabled = 1 no sider.ini).")
        return false
    end
    local base_dir = (sider_dir or "") .. "modules\\LiveStatsHub\\"
    local dll_path = base_dir .. "LiveStatsHub.dll"
    local f = io.open(dll_path, "rb")
    if not f then
        log("[LiveStatsHub] ERRO: DLL nao encontrada em " .. dll_path)
        return false
    end
    f:close()
    dll = ffi.load(dll_path)
    if not dll then
        log("[LiveStatsHub] ERRO: falha ao carregar " .. dll_path)
        return false
    end
    vol_buf = ffi.new("float[1]")
    info_buf = ffi.new("char[256]")
    boo_path = resolve_boo_audio(sider_dir)

    local ok = dll.ush_start(base_dir)
    started = (ok ~= 0)
    if started then
        dll.ush_set_in_match(0)
        last_in_match = 0
    end
    log("[LiveStatsHub] DLL v" .. m.version .. " carregada (F7/L3+R3 Hub | F8 Idioma | F11 Vaia Lei do Ex | audio=" .. (boo_path or "ausente") .. ").")
    return started
end

function m.set_teams(ctx, home, away)
    cur_home_tid = home or 0
    cur_away_tid = away or 0
    last_boo_label = ""
    stop_boo_audio()
end

function m.context_reset(ctx)
    cur_home_tid = 0
    cur_away_tid = 0
    last_boo_label = ""
    stop_boo_audio()
    if dll and started then
        dll.ush_set_in_match(0)
        last_in_match = 0
    end
end

function m.key_down(ctx, vkey)
    if vkey == 0x55 then
        if dll and started and dll.ush_trigger_update then
            dll.ush_trigger_update()
        end
    elseif vkey == 0x7A then
        boo_enabled = not boo_enabled
        if not boo_enabled then
            stop_boo_audio()
        end
        log("[LiveStatsHub] Vaia dinamica (Lei do Ex): " .. (boo_enabled and "ATIVADA" or "DESATIVADA"))
    end
end

function m.display_frame(ctx)
    if not dll or not started then return end
    if not hooked then
        hook_cooldown = hook_cooldown + 1
        if hook_cooldown >= 30 then
            if dll.ush_ensure_hook() ~= 0 then
                hooked = true
                log("[LiveStatsHub] D3D11 hook conectado no render thread.")
            else
                hook_cooldown = 0
            end
        end
        return
    end

    frame_tick = frame_tick + 1

    if frame_tick % 20 == 0 then
        local in_m = 0
        if match and match.stats then
            local st = match.stats()
            if st and st.period and st.period > 0 then
                in_m = 1
            end
        end
        if in_m ~= last_in_match then
            last_in_match = in_m
            dll.ush_set_in_match(in_m)
            if in_m == 0 then
                stop_boo_audio()
            end
        end
    end

    if last_in_match == 1 and boo_enabled and boo_path and audio and audio.new and cur_home_tid > 0 and cur_away_tid > 0 then
        if frame_tick % 6 == 0 then
            local ev = dll.ush_poll_ex_boo(cur_home_tid, cur_away_tid, vol_buf, info_buf, 256)
            if ev == 1 then
                stop_boo_audio()
                local snd = audio.new(boo_path)
                if snd then
                    local vol = vol_buf[0]
                    if vol < 0.15 then vol = 0.15 end
                    if vol > 0.98 then vol = 0.98 end
                    if snd.set_volume then snd:set_volume(vol) end
                    if snd.play then snd:play() end
                    active_boo_snd = snd
                end
                last_boo_label = ffi.string(info_buf)
                if last_boo_label ~= "" then
                    log("[LiveStatsHub] Lei do Ex: " .. last_boo_label)
                end
            elseif ev == -1 then
                stop_boo_audio()
            end
        end
    end
end

function m.overlay_on(ctx)
    local boo_st = boo_enabled and "ON" or "OFF"
    local base = "Live Stats Hub v" .. m.version .. " | [F7]/[L3+R3] Hub | [F8] Lang | [F11] Ex-Club Boo: " .. boo_st
    if dll and started and info_buf and dll.ush_get_update_banner then
        if dll.ush_get_update_banner(info_buf, 256) == 1 then
            local msg = ffi.string(info_buf)
            if msg ~= "" then
                return base .. "\n>>> " .. msg .. " <<<"
            end
        end
    end
    return base
end

function m.init(ctx)
    load_dll(ctx.sider_dir)
    ctx.register("set_teams", m.set_teams)
    ctx.register("context_reset", m.context_reset)
    ctx.register("key_down", m.key_down)
    ctx.register("display_frame", m.display_frame)
    ctx.register("overlay_on", m.overlay_on)
end

return m

local M = {}

-- 文本编辑器
M.editor = "nvim"
-- 命令行工具
M.terminal = "kitty"
-- 浏览器
M.browser = "microsoft-edge-stable"
-- 图形文件管理器
M.guiFileManager = "luciole"
-- 命令行文件管理器
M.tuiFileManager = M.terminal .. " -T yazi yazi "
-- 应用程序运行菜单
M.applicationLaucher = "noctalia msg panel-toggle launcher"
-- 剪贴板选择菜单
M.clipboard = "noctalia msg panel-toggle clipboard"
-- emoji 选择菜单
M.emojiPicker = "noctalia msg panel-toggle launcher /emo "
-- 屏幕显示系统状态
M.osdVolumeDown = "noctalia msg volume-down 5"
M.osdVolumeUp = "noctalia msg volume-up 5"
M.osdVolumeMute = "noctalia msg volume-mute"
M.osdMicVolumeDown = "noctalia msg mic-volume-down 5"
M.osdMicVolumeUp = "noctalia msg mic-volume-up 5"
M.osdMicMute = "noctalia msg mic-mute"
M.osdMediaPrevious = "noctalia msg media previous"
M.osdMediaNext = "noctalia msg media next"
M.osdMediaToggle = "noctalia msg media toggle"

-- 修改光标处缩放比例
M.zoom = function(value)
	local zoomValue = hl.get_config("cursor:zoom_factor")
	if (zoomValue + value) >= 5 then
		hl.config({ cursor = { zoom_factor = 5 } })
	elseif (zoomValue + value) <= 1 then
		hl.config({ cursor = { zoom_factor = 1 } })
	else
		hl.config({ cursor = { zoom_factor = zoomValue + value } })
	end
end

-- 工作区分组
M.workspaceGroup = function(value)
	local groupSize = 10
	local currentWorkspace = hl.get_active_workspace().id
	return math.floor((currentWorkspace - 1) / groupSize) * groupSize + value
end

-- 关闭所有工作区窗口(不包括任务栏应用)
M.clossAllWindows = function()
	local allWindows = hl.get_windows()
	for _, win in ipairs(allWindows) do
		hl.dispatch(hl.dsp.focus({ window = win }))
		hl.dispatch(hl.dsp.window.close())
	end
end

return M

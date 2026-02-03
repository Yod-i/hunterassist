local sampev = require('lib.samp.events')
	
function main()
  while not isSampAvailable() do wait(0) end

	sampAddChatMessage("{98FB98}[Hunter Assistant] {ffffff}Скрипт активирован. Авторы {98FB98}Garfusha {ffffff}and {98FB98}Savva_Bones", -1)
  wait(-1)
end

function sampev.onShowTextDraw(id, info)
  if info.flags == 16 and info.style == 4 and info.lineWidth == 12 and info.lineHeight == 15 then -- проверяем тот ли текстрад
    lua_thread.create(function() wait(333) sampSendClickTextdraw(id) end)
  end
end
## Buttons
button-cancel = Cancelar
button-retry = Tentar de novo
button-back = Voltar
button-continue = Continuar
button-quit = Sair

## Server Orders
notification-custom-rules = Este mapa contém regras personalizadas. A experiência de jogo pode mudar.
notification-two-humans-required = Este servidor exige pelo menos dois jogadores humanos para começar uma partida.
notification-unknown-server-command = Comando de servidor desconhecido: { $command }.
notification-admin-start-game = Só o anfitrião pode iniciar a partida.
notification-no-start-until-required-slots-full = Não é possível iniciar a partida enquanto os espaços obrigatórios não estiverem preenchidos.
notification-no-start-without-players = A partida não pode começar sem jogadores.
notification-insufficient-enabled-spawn-points = Não é possível iniciar a partida enquanto mais pontos de partida não forem ativados.
notification-malformed-command = Comando { $command } malformado.
notification-state-unchanged-ready = Não é possível mudar o estado quando marcado como pronto.
notification-invalid-faction-selected = Facção selecionada inválida: { $faction }.
notification-state-unchanged-game-started = O estado não pode mudar depois que a partida começou ({ $command }).
notification-requires-host = Só o anfitrião pode fazer isso.
notification-invalid-bot-slot = Não é possível adicionar bots a um espaço com outro cliente.
notification-invalid-bot-type = Tipo de bot inválido.
notification-admin-change-map = Só o anfitrião pode trocar o mapa.
notification-player-disconnected = { $player } desconectou.
notification-team-player-disconnected = { $player } (Time { $team }) desconectou.
notification-observer-disconnected = { $player } (Espectador) desconectou.
notification-unknown-map = Mapa não encontrado no servidor.
notification-searching-map = Procurando o mapa no Resource Center...
notification-admin-change-configuration = Só o anfitrião pode mudar a configuração.
notification-changed-map = { $player } trocou o mapa para { $map }.
notification-hidden-map-has-been-previewed = Este mapa gerado foi pré-visualizado pelo administrador durante a criação.
notification-you-were-kicked = Você foi expulso do servidor.
notification-admin-kicked = { $admin } expulsou { $player } do servidor.
notification-kicked = { $player } foi expulso do servidor.
notification-temp-ban = { $admin } baniu { $player } temporariamente do servidor.
notification-admin-transfer-admin = Só administradores podem passar o cargo de administrador para outro jogador.
notification-admin-move-spectators = Só o anfitrião pode mover jogadores para espectadores.
notification-empty-slot = Ninguém nesse espaço.
notification-move-spectators = { $admin } moveu { $player } para espectadores.
notification-nick-changed = { $player } agora se chama { $name }.
notification-player-dropped = Um jogador foi desconectado por tempo esgotado.
notification-connection-problems = { $player } está com problemas de conexão.
notification-timeout-dropped = { $player } foi desconectado por tempo esgotado.
notification-timeout-dropped-in =
    { $timeout ->
        [one] { $player } será desconectado em { $timeout } segundo.
       *[other] { $player } será desconectado em { $timeout } segundos.
    }
notification-error-game-started = A partida já começou.
notification-requires-password = O servidor exige senha.
notification-incorrect-password = Senha incorreta.
notification-incompatible-mod = O servidor está rodando um mod incompatível.
notification-incompatible-version = O servidor está rodando uma versão incompatível.
notification-incompatible-protocol = O servidor está rodando um protocolo incompatível.
notification-you-were-banned = Você foi banido do servidor.
notification-you-were-temp-banned = Você foi banido temporariamente do servidor.
notification-game-full = A partida está cheia.
notification-new-admin = { $player } agora é o administrador.
notification-invalid-configuration-command = Comando de configuração inválido.
notification-admin-option = Só o anfitrião pode definir essa opção.
notification-error-number-teams = Não foi possível interpretar o número de times: { $raw }.
notification-admin-kick = Só o anfitrião pode expulsar jogadores.
notification-kick-self = O anfitrião não pode se expulsar.
notification-kick-none = Ninguém nesse espaço.
notification-no-kick-game-started = Depois que a partida começa, só espectadores e jogadores derrotados podem ser expulsos.
notification-admin-clear-spawn = Só administradores podem limpar pontos de partida.
notification-spawn-occupied = Você não pode ocupar o mesmo ponto de partida que outro jogador.
notification-spawn-locked = O ponto de partida está reservado para outro espaço de jogador.
notification-admin-lobby-info = Só o anfitrião pode definir as informações do lobby.
notification-invalid-lobby-info = Informações de lobby inválidas enviadas.
notification-player-color-terrain = A cor foi ajustada para ficar menos parecida com o terreno.
notification-player-color-player = A cor foi ajustada para ficar menos parecida com a de outro jogador.
notification-invalid-player-color = Não foi possível determinar uma cor de jogador válida. Uma cor aleatória foi escolhida.
notification-invalid-error-code = Falha ao interpretar a mensagem de erro.
notification-master-server-connected = Comunicação com o servidor mestre estabelecida.
notification-master-server-error = Falha na comunicação com o servidor mestre.
notification-game-offline = A partida não foi anunciada online.
notification-no-port-forward = A porta do servidor não está acessível pela internet.
notification-blacklisted-server-name = O nome do servidor contém uma palavra na lista de bloqueio.
notification-requires-authentication = O servidor exige que os jogadores tenham conta no fórum do OpenRA.
notification-no-permission-to-join = Você não tem permissão para entrar neste servidor.
notification-slot-closed = Seu espaço foi fechado pelo anfitrião.

## ServerOrders, UnitOrders
notification-joined = { $player } entrou na partida.
notification-lobby-disconnected = { $player } saiu.

## UnitOrders
notification-game-has-started = A partida começou.
notification-game-paused = A partida foi pausada por { $player }.
notification-game-unpaused = A partida foi retomada por { $player }.

## Server
notification-game-started = Partida iniciada.

## PlayerMessageTracker
notification-chat-temp-disabled =
    { $remaining ->
        [one] O chat está desativado. Tente de novo em { $remaining } segundo.
       *[other] O chat está desativado. Tente de novo em { $remaining } segundos.
    }

## VoteKickTracker
notification-unable-to-start-a-vote = Não foi possível iniciar uma votação.
notification-insufficient-votes-to-kick = Votos insuficientes para expulsar { $kickee }.
notification-kick-already-voted = Você já votou.
notification-vote-kick-started = { $kicker } iniciou uma votação para expulsar { $kickee }.
notification-vote-kick-in-progress = { $percentage }% dos jogadores votaram para expulsar { $kickee }.
notification-vote-kick-ended = A votação para expulsar { $kickee } falhou.

## ActorEditLogic
label-duplicate-actor-id = ID de ator duplicado
label-actor-id = Digite um ID de ator
label-actor-owner = Dono

## ActorSelectorLogic
label-actor-type = Tipo: { $actorType }

## CommonSelectorLogic
options-common-selector =
    .search-results = Resultados da busca
    .all = Todos
    .multiple = Múltiplos
    .none = Nenhum

## SaveMapLogic
label-unpacked-map = descompactado

dialog-save-map-failed =
    .title = Falha ao salvar o mapa
    .prompt = Veja debug.log para detalhes.
    .confirm = OK

dialog-overwrite-map-failed =
    .title = Aviso
    .prompt = Ao salvar você vai sobrescrever
    um mapa já existente.
    .confirm = Salvar

dialog-overwrite-map-outside-edit =
    .title = Aviso
    .prompt = O mapa foi editado fora do editor.
    Ao salvar você pode sobrescrever o progresso.
    .confirm = Salvar

notification-save-current-map = Mapa atual salvo.

## GameInfoLogic
menu-game-info =
    .objectives = Objetivos
    .briefing = Instruções
    .options = Opções
    .debug = Trapaças
    .chat = Chat

## GameInfoObjectivesLogic, GameInfoStatsLogic
label-mission-in-progress = Em andamento
label-mission-accomplished = Concluído
label-mission-failed = Falhou

## GameInfoStatsLogic
label-mute-player = Silenciar este jogador
label-unmute-player = Reativar o som deste jogador
button-kick-player = Expulsar este jogador
button-vote-kick-player = Votar para expulsar este jogador

dialog-kick =
    .title = Expulsar { $player }?
    .prompt = Este jogador não poderá voltar à partida.
    .confirm = Expulsar

dialog-vote-kick =
    .title = Votar para expulsar { $player }?
    .prompt = Este jogador não poderá voltar à partida.
    .prompt-break-bots =
    { $bots ->
        [one] Expulsar o administrador da partida também expulsa 1 bot.
       *[other] Expulsar o administrador da partida também expulsa { $bots } bots.
    }
    .vote-start = Iniciar votação
    .vote-for = A favor
    .vote-against = Contra
    .vote-cancel = Abster-se

notification-vote-kick-disabled = A votação para expulsar está desativada neste servidor.

## GameTimerLogic
label-paused = Pausado
label-max-speed = Velocidade máxima
label-replay-speed = Velocidade { $percentage }%
label-replay-complete = { $percentage }% concluído

## LobbyLogic, InGameChatLogic
label-chat-disabled = Chat desativado
label-chat-availability =
    { $seconds ->
        [one] Chat disponível em { $seconds } segundo...
       *[other] Chat disponível em { $seconds } segundos...
    }

## LobbyLogic, ServerListLogic
label-bot-player = Jogador IA

## LobbyLogic
notification-lobby-option = { $name }: { $value }.
notification-lobby-option-changed = { $name } mudou para { $value }.
notification-map-bots-disabled = Os bots foram desativados neste mapa.

## IngameMenuLogic
menu-ingame =
    .leave = Sair
    .abort = Abortar missão
    .restart = Reiniciar
    .surrender = Render-se
    .load-game = Carregar jogo
    .save-game = Salvar jogo
    .music = Música
    .settings = Configurações
    .return-to-map = Voltar ao mapa
    .resume = Retomar
    .save-map = Salvar mapa
    .exit-map = Sair do editor de mapas

dialog-leave-mission =
    .title = Sair da missão
    .prompt = Sair desta partida e voltar ao menu?
    .confirm = Sair
    .cancel = Ficar

dialog-restart-mission =
    .title = Reiniciar
    .prompt = Tem certeza de que quer reiniciar?
    .confirm = Reiniciar
    .cancel = Ficar

dialog-surrender =
    .title = Render-se
    .prompt = Tem certeza de que quer se render?
    .confirm = Render-se
    .cancel = Ficar

dialog-error-max-player =
    .title = Erro: limite de jogadores excedido
    .prompt = Há jogadores demais definidos ({ $players }/{ $max }).
    .confirm = Voltar

dialog-exit-map-editor =
    .title = Sair do editor de mapas
    .prompt-unsaved = Sair e perder todas as alterações não salvas?
    .prompt-deleted = O mapa pode ter sido apagado fora do editor
    .confirm-anyway = Sair mesmo assim
    .confirm = Sair

dialog-play-map-warning =
    .title = Aviso
    .prompt = O mapa pode ter sido apagado ou conter
    erros que impedem o carregamento.
    .cancel = Ok

dialog-exit-to-map-editor =
    .title = Sair da missão
    .prompt = Sair desta partida e voltar ao editor?
    .confirm = Voltar ao editor
    .cancel = Ficar

## IngamePowerBarLogic
## IngamePowerCounterLogic
label-power-usage = Uso de energia: { $usage }/{ $capacity }
label-infinite-power = Infinita

## IngameSiloBarLogic
## IngameCashCounterLogic
label-silo-usage = Uso de silos: { $usage }/{ $capacity }

## ObserverShroudSelectorLogic
options-shroud-selector =
    .all-players = Todos os jogadores
    .disable-shroud = Desligar névoa
    .other = Outro

## ObserverStatsLogic
options-observer-stats =
    .none = Informação: nenhuma
    .basic = Básica
    .economy = Economia
    .production = Produção
    .support-powers = Poderes de suporte
    .combat = Combate
    .army = Exército
    .earnings-graph = Ganhos (gráfico)
    .army-graph = Exército (gráfico)

## WorldTooltipLogic
label-unrevealed-terrain = Terreno não revelado

## KickClientLogic
dialog-kick-client =
    .prompt = Expulsar { $player }?

## KickSpectatorsLogic
dialog-kick-spectators =
    .prompt =
    { $count ->
        [one] Tem certeza de que quer expulsar um espectador?
       *[other] Tem certeza de que quer expulsar { $count } espectadores?
    }

## LobbyLogic
options-slot-admin =
    .add-bots = Adicionar
    .remove-bots = Remover
    .configure-bots = Configurar bots
    .teams-count = { $count } times
    .humans-vs-bots = Humanos vs Bots
    .free-for-all = Todos contra todos
    .configure-teams = Configurar times

## LobbyLogic, InGameChatLogic
button-general-chat = Todos
button-team-chat = Time

## LobbyOptionsLogic, MissionBrowserLogic
label-not-available = Indisponível

## LobbyUtils
options-lobby-slot =
    .slot = Espaço
    .open = Aberto
    .closed = Fechado
    .bots = Bots
    .bots-disabled = Bots desativados

## MapPreviewLogic
label-connecting = Conectando...
label-downloading-map = Baixando { $size } kB
label-downloading-map-progress = Baixando { $size } kB ({ $progress }%)
button-retry-install = Tentar instalar de novo
button-retry-search = Tentar buscar de novo
## also MapChooserLogic
label-created-by = Criado por { $author }

## SpawnSelectorTooltipLogic
label-disabled-spawn = Ponto de partida { $spawn } desativado
label-available-spawn = Ponto de partida { $spawn } disponível
label-spawn-name = Ponto de partida { $spawn }
label-team-spawn = Time { $team }  Ponto de partida { $spawn }

## DisplaySettingsLogic
options-camera =
    .close = Perto
    .medium = Médio
    .far = Longe
    .furthest = Muito longe

options-display-mode =
    .windowed = Janela
    .legacy-fullscreen = Tela cheia (legado)
    .fullscreen = Tela cheia

label-video-display-index = Monitor { $number }

options-status-bars =
    .standard = Padrão
    .show-on-damage = Mostrar ao sofrer dano
    .always-show = Mostrar sempre

options-target-lines =
    .automatic = Automático
    .manual = Manual
    .disabled = Desativado

checkbox-frame-limiter = Ativar limitador de quadros ({ $fps } FPS)

## HotkeysSettingsLogic
label-original-notice = O padrão é "{ $key }"
label-duplicate-notice = Já usado para "{ $key }" no contexto { $context }
hotkey-context-any = Qualquer

## GameplaySettingsLogic
auto-save-interval =
    .disabled = Desativado
    .options =
        { $seconds ->
            [one] 1 segundo
           *[other] { $seconds } segundos
        }
    .minute-options =
        { $minutes ->
            [one] 1 minuto
           *[other] { $minutes } minutos
        }

auto-save-max-file-number = { $saves } salvamentos

## InputSettingsLogic
options-mouse-scroll-type =
    .disabled = Desativado
    .standard = Padrão
    .inverted = Invertido
    .joystick = Joystick

## InputSettingsLogic, IntroductionPromptLogic
options-control-scheme =
    .classic = Clássico
    .modern = Moderno
    .otherrts = Outro RTS

## SettingsLogic
dialog-settings-save =
    .title = Reinício necessário
    .prompt = Algumas mudanças só serão aplicadas depois
    que a partida for reiniciada.
    .cancel = Continuar

dialog-settings-restart =
    .title = Reiniciar agora?
    .prompt = Algumas mudanças só serão aplicadas depois
    que a partida for reiniciada. Reiniciar agora?
    .confirm = Reiniciar agora
    .cancel = Reiniciar depois

dialog-settings-reset =
    .title = Redefinir { $panel }
    .prompt = Tem certeza de que quer redefinir
    todas as configurações deste painel?
    .confirm = Redefinir
    .cancel = Cancelar

## AssetBrowserLogic
label-all-packages = Todos os pacotes
label-length-in-seconds = { $length } s

## ConnectionLogic
label-connecting-to-endpoint = Conectando a { $endpoint }...
label-could-not-connect-to-target = Não foi possível conectar a { $target }
label-unknown-error = Erro desconhecido
label-password-required = Senha necessária
label-connection-failed = Falha na conexão
notification-mod-switch-failed = Falha ao trocar de mod.

## GameSaveBrowserLogic
dialog-rename-save =
    .title = Renomear salvamento
    .prompt = Digite um novo nome de arquivo:
    .confirm = Renomear

dialog-delete-save =
    .title = Apagar o salvamento selecionado?
    .prompt = Apagar '{ $save }'.
    .confirm = Apagar

dialog-delete-all-saves =
    .title = Apagar todos os salvamentos?
    .prompt =
    { $count ->
        [one] Apagar { $count } salvamento.
       *[other] Apagar { $count } salvamentos.
    }
    .confirm = Apagar tudo

notification-save-deletion-failed = Falha ao apagar o arquivo de salvamento '{ $savePath }'. Veja os logs para detalhes.

dialog-overwrite-save =
    .title = Sobrescrever o jogo salvo?
    .prompt = Sobrescrever { $file }?
    .confirm = Sobrescrever

## MainMenuLogic
label-loading-news = Carregando notícias
label-news-retrieval-failed = Falha ao buscar notícias: { $message }
label-news-parsing-failed = Falha ao interpretar notícias: { $message }
label-author-datetime = por { $author } em { $datetime }

## MapChooserLogic
label-all-maps = Todos os mapas
label-no-matches = Nenhum resultado
label-player-count =
    { $players ->
        [one] { $players } jogador
       *[other] { $players } jogadores
    }
label-map-size-huge = Enorme
label-map-size-large = Grande
label-map-size-medium = Médio
label-map-size-small = Pequeno
label-map-searching-count =
    { $count ->
        [one] Procurando { $count } mapa no Resource Center do OpenRA...
       *[other] Procurando { $count } mapas no Resource Center do OpenRA...
    }
label-map-unavailable-count =
    { $count ->
        [one] { $count } mapa não foi encontrado no Resource Center do OpenRA
       *[other] { $count } mapas não foram encontrados no Resource Center do OpenRA
    }

notification-map-deletion-failed = Falha ao apagar o mapa '{ $map }'. Veja o arquivo debug.log para detalhes.

dialog-delete-map =
    .title = Apagar mapa
    .prompt = Apagar o mapa '{ $title }'?
    .confirm = Apagar

dialog-delete-all-maps =
    .title = Apagar mapas
    .prompt = Apagar todos os mapas desta página?
    .confirm = Apagar

options-order-maps =
    .player-count = Jogadores
    .title = Título
    .date = Data
    .size = Tamanho

button-mapchooser-system-maps-tab = Mapas oficiais
button-mapchooser-remote-maps-tab = Mapas do servidor
button-mapchooser-user-maps-tab = Mapas personalizados
button-mapchooser-generated-maps-tab = Gerar mapa

## MissionBrowserLogic
dialog-no-video =
    .title = Vídeo não instalado
    .prompt =
        Os vídeos do jogo podem ser instalados pelo
        menu "Gerenciar conteúdo".
    .cancel = Voltar

dialog-cant-play-video =
    .title = Não foi possível reproduzir o vídeo
    .prompt = Algo deu errado durante a reprodução do vídeo.
    .cancel = Voltar

## MusicPlayerLogic
label-sound-muted = O áudio foi silenciado nas configurações.
label-no-song-playing = Nenhuma música tocando

## MuteHotkeyLogic
label-audio-muted = Áudio silenciado.
label-audio-unmuted = Áudio reativado.

## PlayerProfileLogic
label-loading-player-profile = Carregando perfil do jogador...
label-loading-player-profile-failed = Falha ao carregar o perfil do jogador.

## ProductionTooltipLogic, EncyclopediaLogic
label-requires = Requer { $prerequisites }.

## ReplayBrowserLogic
label-duration = Duração: { $time }

options-replay-type =
    .singleplayer = Um jogador
    .multiplayer = Multijogador

options-winstate =
    .victory = Vitória
    .defeat = Derrota

options-save-type =
    .autosave = Salvamento automático
    .manual = Manual

options-replay-date =
    .today = Hoje
    .last-week = Últimos 7 dias
    .last-fortnight = Últimos 14 dias
    .last-month = Últimos 30 dias

options-replay-duration =
    .very-short = Menos de 5 min
    .short = Curto (10 min)
    .medium = Médio (30 min)
    .long = Longo (60+ min)

dialog-rename-replay =
    .title = Renomear replay
    .prompt = Digite um novo nome de arquivo:
    .confirm = Renomear

dialog-delete-replay =
    .title = Apagar o replay selecionado?
    .prompt = Apagar o replay { $replay }?
    .confirm = Apagar

dialog-delete-all-replays =
    .title = Apagar todos os replays selecionados?
    .prompt =
    { $count ->
        [one] Apagar { $count } replay.
       *[other] Apagar { $count } replays.
    }
    .confirm = Apagar tudo

notification-replay-deletion-failed = Falha ao apagar o arquivo de replay '{ $file }'. Veja o arquivo debug.log para detalhes.

## ReplayUtils
-incompatible-replay-recorded = Foi gravado com

dialog-incompatible-replay =
    .title = Replay incompatível
    .prompt = Não foi possível ler os metadados do replay.
    .confirm = OK
    .prompt-unknown-version = { -incompatible-replay-recorded } uma versão desconhecida.
    .prompt-unknown-mod = { -incompatible-replay-recorded } um mod desconhecido.
    .prompt-unavailable-mod = { -incompatible-replay-recorded } um mod indisponível: { $mod }.
    .prompt-incompatible-version = { -incompatible-replay-recorded } uma versão incompatível:
    { $version }.
    .prompt-unavailable-map = { -incompatible-replay-recorded } um mapa indisponível:
    { $map }.

# SelectUnitsByTypeHotkeyLogic
nothing-selected = Nada selecionado.

## SelectUnitsByTypeHotkeyLogic, SelectAllUnitsHotkeyLogic
selected-units-across-screen =
    { $units ->
        [one] Uma unidade selecionada na tela.
       *[other] { $units } unidades selecionadas na tela.
    }

selected-units-across-map =
    { $units ->
        [one] Uma unidade selecionada no mapa.
       *[other] { $units } unidades selecionadas no mapa.
    }

## ServerCreationLogic
label-internet-server-nat-A = Servidor na internet (UPnP/NAT-PMP
label-internet-server-nat-B-enabled = Ativado
label-internet-server-nat-B-not-supported = Não suportado
label-internet-server-nat-B-disabled = Desativado
label-internet-server-nat-C = ):

label-local-server = Servidor local:

dialog-server-creation-failed =
    .prompt = Não foi possível escutar na porta { $port }.
    .prompt-port-used = Verifique se a porta já está em uso.
    .prompt-error = O erro é: "{ $message }" ({ $code }).
    .title = Falha ao criar o servidor
    .cancel = Voltar

## ServerListLogic
label-players-online-count =
    { $players ->
        [one] { $players } jogador online
       *[other] { $players } jogadores online
    }

label-search-status-failed = Falha ao consultar a lista de servidores.
label-search-status-no-games = Nenhuma partida encontrada. Tente mudar os filtros.
label-no-server-selected = Nenhum servidor selecionado

label-map-status-searching = Procurando...
label-map-classification-unknown = Mapa desconhecido

label-players-count =
    { $players ->
        [0] Nenhum jogador
        [one] Um jogador
       *[other] { $players } jogadores
    }

label-bots-count =
    { $bots ->
        [0] Nenhum bot
        [one] Um bot
       *[other] { $bots } bots
    }

## ServerListLogic, ReplayBrowserLogic, ObserverShroudSelectorLogic
label-players = Jogadores

## ServerListLogic, GameInfoStatsLogic
label-spectators = Espectadores
label-spectators-count =
    { $spectators ->
        [0] Nenhum espectador
        [one] Um espectador
       *[other] { $spectators } espectadores
    }

## ServerlistLogic, GameInfoStatsLogic, ObserverShroudSelectorLogic, ReplayBrowserLogic
label-team-name = Time { $team }
label-no-team = Sem time

label-playing = Jogando
label-waiting = Aguardando

label-other-players-count =
    { $players ->
        [one] Outro jogador
       *[other] { $players } outros jogadores
    }

label-in-progress-for =
    { $minutes ->
        [0] Em andamento há menos de um minuto.
        [one] Em andamento há { $minutes } minuto.
       *[other] Em andamento há { $minutes } minutos.
    }

label-password-protected = Protegido por senha
label-waiting-for-players = Aguardando jogadores
label-server-shutting-down = Servidor desligando
label-unknown-server-state = Estado do servidor desconhecido

## Game
notification-saved-screenshot = Captura de tela salva em { $filename }

## ChatCommands
notification-invalid-command = { $name } não é um comando válido.

## DebugMenuLogic
tooltip-debug-command = Comando de trapaça: { $command }

## DebugVisualizationCommands
description-combat-geometry = alterna a sobreposição de geometria de combate.
description-render-geometry = alterna a sobreposição de geometria de renderização.
description-screen-map-overlay = alterna a sobreposição do mapa da tela.
description-depth-buffer = alterna a sobreposição do buffer de profundidade.
description-actor-tags-overlay = alterna a sobreposição de etiquetas de atores.

## DevCommands
notification-invalid-cash-amount = Valor de dinheiro inválido.
description-toggle-visibility = alterna a verificação de visibilidade e o minimapa.
description-give-cash = dá a quantia padrão ou a especificada de dinheiro.
description-give-cash-all = dá a quantia padrão ou a especificada de dinheiro a todos os jogadores e à IA.
description-instant-building = alterna a construção instantânea.
description-build-anywhere = alterna a possibilidade de construir em qualquer lugar.
description-unlimited-power = alterna energia infinita.
description-enable-tech = alterna a possibilidade de construir tudo.
description-fast-charge = alterna o carregamento quase instantâneo dos poderes de suporte.
description-dev-cheat-all = alterna todas as trapaças e dá algum dinheiro pela inconveniência.
description-dev-crash = derruba o jogo.
description-levelup-actor = adiciona um número de níveis aos atores selecionados.
description-player-experience = adiciona uma quantia de experiência ao jogador local.
description-power-outage = causa uma queda de energia de 5 segundos para o jogador local.
description-grow-resources = faz os recursos crescerem no mapa.
description-clear-shroud = revela o mapa inteiro.
description-reset-shroud = esconde o mapa inteiro.
description-heal-selected-actors = cura os atores selecionados.
description-kill-selected-actors = mata os atores selecionados.
description-dispose-selected-actors = descarta os atores selecionados.

## DevCommands, DebugVisualizationCommands, CustomTerrainDebugOverlay, ActorMapOverlay, CellTriggerOverlay, ExitsDebugOverlayManager, HierarchicalPathFinderOverlay, PathFinderOverlay, TerrainGeometryOverlay
notification-cheats-disabled = As trapaças estão desativadas.

## HelpCommands
notification-available-commands = Comandos disponíveis:
description-no-description = sem descrição disponível.
description-help-description = mostra informações úteis sobre vários comandos.

## PlayerCommands
description-pause-description = pausa ou retoma a partida.
description-surrender-description = se autodestrói e perde a partida.

## DeveloperMode, GainsExperience, PowerManager
notification-cheat-used = Trapaça usada: { $cheat } por { $player }{ $suffix }.

## DeveloperMode, DebugVisualizationCommands, CustomTerrainDebugOverlay, ActorMapOverlay, CellTriggerOverlay, ExitsDebugOverlayManager, HierarchicalPathFinderOverlay, PathFinderOverlay, TerrainGeometryOverlay
notification-cheat-enabled = Trapaça ativada: { $cheat } por { $player }.
notification-cheat-disabled = Trapaça desativada: { $cheat } por { $player }.

## CustomTerrainDebugOverlay
description-custom-terrain-debug-overlay = alterna a sobreposição de depuração de terreno customizado.

## CellTriggerOverlay
description-cell-triggers-overlay = alterna a sobreposição dos gatilhos de script.

## HierarchicalPathFinderOverlay
description-hpf-debug-overlay = alterna a sobreposição do localizador de caminhos hierárquico.

## PathFinderOverlay
description-path-debug-overlay = alterna a visualização da busca de caminhos.

## TerrainGeometryOverlay
description-terrain-geometry-overlay = alterna a sobreposição de geometria do terreno.

## ActorMapOverlay
description-actor-map-overlay = alterna a sobreposição do mapa de atores.

## MapOptions, MissionBrowserLogic
options-game-speed =
    .slowest = Mais lenta
    .slower = Lenta
    .normal = Normal
    .fast = Rápida
    .faster = Mais rápida
    .fastest = Máxima

## TimeLimitManager
options-time-limit =
    .no-limit = Sem limite
    .options =
        { $minutes ->
            [one] { $minutes } minuto
           *[other] { $minutes } minutos
        }

notification-time-limit-expired = O limite de tempo acabou.

## EditorActorBrush
notification-added-actor = Adicionado { $name } ({ $id })

## EditorCopyPasteBrush
notification-copied-tiles = { $tiles } terrenos copiados
notification-copied-actors = { $actors } atores copiados
notification-copied-tiles-actors = { $tiles } terrenos e { $actors } atores copiados

## EditorDefaultBrush
notification-selected-area = Área selecionada { $x },{ $y } ({ $width },{ $height })
notification-removed-area = Área removida { $x },{ $y } ({ $width },{ $height })
notification-selected-actor = Ator selecionado { $id }
notification-cleared-selection = Seleção limpa
notification-removed-actor = Removido { $name } ({ $id })
notification-removed-resource = Removido { $type }
notification-moved-actor = Movido { $id } de { $x1 },{ $y1 } para { $x2 },{ $y2 }

## EditorResourceBrush
notification-added-resource =
    { $count ->
       [one] Adicionada uma célula de { $type }
      *[other] Adicionadas { $count } células de { $type }
    }

## EditorTileBrush
notification-added-tile = Terreno { $id } adicionado
notification-filled-tile = Preenchido com o terreno { $id }

## EditorMarkerLayerBrush
notification-added-marker-tiles-markers =
    .red = vermelho
    .orange = laranja
    .yellow = amarelo
    .green = verde
    .cyan = ciano
    .blue = azul
    .purple = roxo
    .magenta = magenta
notification-added-marker-tiles =
    { $count ->
       [one] Adicionado marcador de terreno { $type }
      *[other] Adicionados { $count } marcadores de terreno { $type }
    }
notification-removed-marker-tiles =
    { $count ->
       [one] Marcador de terreno removido
      *[other] { $count } marcadores de terreno removidos
    }
notification-cleared-selected-marker-tiles =
    { $count ->
       [one] Marcador de terreno { $type } limpo
      *[other] { $count } marcadores de terreno { $type } limpos
    }
notification-cleared-all-marker-tiles = { $count } marcadores de terreno limpos

## EditorActionManager
notification-opened = Aberto

## MapOverlaysLogic
mirror-mode =
    .none = Nenhum
    .flip = Inverter
    .rotate = Rotacionar

## ActorEditLogic
notification-edited-actor = Editado { $name } ({ $id })
notification-edited-actor-id = Editado { $name } ({ $old-id }-> { $new-id })

## ConquestVictoryConditions, StrategicVictoryConditions
notification-player-is-victorious = { $player } venceu.
notification-player-is-defeated = { $player } foi derrotado.

## OrderManager
notification-desync-compare-logs = Fora de sincronia no quadro { $frame }.
    Compare o syncreport.log com o dos outros jogadores.

## WidgetUtils
label-win-state-won = Venceu
label-win-state-lost = Perdeu
label-client-state-disconnected = Ausente

## Player
enumerated-bot-name =
    { $name } { $number ->
       *[zero] {""}
        [other] { $number }
    }

## ModifiersExts
keycode-modifier =
    .alt = Alt
    .ctrl = Ctrl
    .meta = Meta
    .cmd = Cmd
    .shift = Shift
    .none = Nenhum

## KeycodeExts
keycode =
    .unknown = Indefinido
    .return = Enter
    .escape = Esc
    .backspace = Backspace
    .tab = Tab
    .space = Espaço
    .exclaim = !
    .quotedbl = "
    .hash = #
    .percent = %
    .dollar = $
    .ampersand = &
    .quote = '
    .leftparen = (
    .rightparen = )
    .asterisk = *
    .plus = +
    .comma = ,
    .minus = -
    .period = .
    .slash = /
    .number_0 = 0
    .number_1 = 1
    .number_2 = 2
    .number_3 = 3
    .number_4 = 4
    .number_5 = 5
    .number_6 = 6
    .number_7 = 7
    .number_8 = 8
    .number_9 = 9
    .colon = :
    .semicolon = ;
    .less = <
    .equals = =
    .greater = >
    .question = ?
    .at = @
    .leftbracket = [
    .backslash = \
    .rightbracket = ]
    .caret = ^
    .underscore = _
    .backquote = `
    .a = A
    .b = B
    .c = C
    .d = D
    .e = E
    .f = F
    .g = G
    .h = H
    .i = I
    .j = J
    .k = K
    .l = L
    .m = M
    .n = N
    .o = O
    .p = P
    .q = Q
    .r = R
    .s = S
    .t = T
    .u = U
    .v = V
    .w = W
    .x = X
    .y = Y
    .z = Z
    .capslock = CapsLock
    .f1 = F1
    .f2 = F2
    .f3 = F3
    .f4 = F4
    .f5 = F5
    .f6 = F6
    .f7 = F7
    .f8 = F8
    .f9 = F9
    .f10 = F10
    .f11 = F11
    .f12 = F12
    .printscreen = PrintScreen
    .scrolllock = ScrollLock
    .pause = Pause
    .insert = Insert
    .home = Home
    .pageup = PageUp
    .delete = Delete
    .end = End
    .pagedown = PageDown
    .right = Direita
    .left = Esquerda
    .down = Baixo
    .up = Cima
    .numlockclear = NumLock
    .kp_divide = Teclado /
    .kp_multiply = Teclado *
    .kp_minus = Teclado -
    .kp_plus = Teclado +
    .kp_enter = Teclado Enter
    .kp_1 = Teclado 1
    .kp_2 = Teclado 2
    .kp_3 = Teclado 3
    .kp_4 = Teclado 4
    .kp_5 = Teclado 5
    .kp_6 = Teclado 6
    .kp_7 = Teclado 7
    .kp_8 = Teclado 8
    .kp_9 = Teclado 9
    .kp_0 = Teclado 0
    .kp_period = Teclado .
    .application = Application
    .power = Power
    .kp_equals = Teclado =
    .f13 = F13
    .f14 = F14
    .f15 = F15
    .f16 = F16
    .f17 = F17
    .f18 = F18
    .f19 = F19
    .f20 = F20
    .f21 = F21
    .f22 = F22
    .f23 = F23
    .f24 = F24
    .execute = Execute
    .help = Help
    .menu = Menu
    .select = Select
    .stop = Stop
    .again = Again
    .undo = Undo
    .cut = Cut
    .copy = Copy
    .paste = Paste
    .find = Find
    .mute = Mute
    .volumeup = VolumeUp
    .volumedown = VolumeDown
    .kp_comma = Teclado ,
    .kp_equalsas400 = Teclado (AS400)
    .alterase = AltErase
    .sysreq = SysReq
    .cancel = Cancel
    .clear = Clear
    .prior = Prior
    .return2 = Return
    .separator = Separator
    .out = Out
    .oper = Oper
    .clearagain = Clear / Again
    .crsel = CrSel
    .exsel = ExSel
    .kp_00 = Teclado 00
    .kp_000 = Teclado 000
    .thousandsseparator = ThousandsSeparator
    .decimalseparator = DecimalSeparator
    .currencyunit = CurrencyUnit
    .currencysubunit = CurrencySubUnit
    .kp_leftparen = Teclado (
    .kp_rightparen = Teclado )
    .kp_leftbrace = Teclado {"{"}
    .kp_rightbrace = Teclado {"}"}
    .kp_tab = Teclado Tab
    .kp_backspace = Teclado Backspace
    .kp_a = Teclado A
    .kp_b = Teclado B
    .kp_c = Teclado C
    .kp_d = Teclado D
    .kp_e = Teclado E
    .kp_f = Teclado F
    .kp_xor = Teclado XOR
    .kp_power = Teclado ^
    .kp_percent = Teclado %
    .kp_less = Teclado <
    .kp_greater = Teclado >
    .kp_ampersand = Teclado &
    .kp_dblampersand = Teclado &&
    .kp_verticalbar = Teclado |
    .kp_dblverticalbar = Teclado ||
    .kp_colon = Teclado :
    .kp_hash = Teclado #
    .kp_space = Teclado Espaço
    .kp_at = Teclado @
    .kp_exclam = Teclado !
    .kp_memstore = Teclado MemStore
    .kp_memrecall = Teclado MemRecall
    .kp_memclear = Teclado MemClear
    .kp_memadd = Teclado MemAdd
    .kp_memsubtract = Teclado MemSubtract
    .kp_memmultiply = Teclado MemMultiply
    .kp_memdivide = Teclado MemDivide
    .kp_plusminus = Teclado +/-
    .kp_clear = Teclado Clear
    .kp_clearentry = Teclado ClearEntry
    .kp_binary = Teclado Binary
    .kp_octal = Teclado Octal
    .kp_decimal = Teclado Decimal
    .kp_hexadecimal = Teclado Hexadecimal
    .lctrl = Ctrl esquerdo
    .lshift = Shift esquerdo
    .lalt = Alt esquerdo
    .lgui = GUI esquerdo
    .rctrl = Ctrl direito
    .rshift = Shift direito
    .ralt = Alt direito
    .rgui = GUI direito
    .mode = ModeSwitch
    .audionext = AudioNext
    .audioprev = AudioPrev
    .audiostop = AudioStop
    .audioplay = AudioPlay
    .audiomute = AudioMute
    .mediaselect = MediaSelect
    .www = WWW
    .mail = Mail
    .calculator = Calculator
    .computer = Computer
    .ac_search = AC Search
    .ac_home = AC Home
    .ac_back = AC Back
    .ac_forward = AC Forward
    .ac_stop = AC Stop
    .ac_refresh = AC Refresh
    .ac_bookmarks = AC Bookmarks
    .brightnessdown = BrightnessDown
    .brightnessup = BrightnessUp
    .displayswitch = DisplaySwitch
    .kbdillumtoggle = KBDIllumToggle
    .kbdillumdown = KBDIllumDown
    .kbdillumup = KBDIllumUp
    .eject = Eject
    .sleep = Sleep
    .mouse4 = Mouse 4
    .mouse5 = Mouse 5

## MapGeneratorToolLogic
notification-map-generator-generated = Gerado usando { $name }

dialog-notification-map-generator-failed =
    .title = Falha ao gerar o mapa
    .prompt = Veja debug.log para detalhes.
    .cancel = Fechar

## EditorTilingPathBrush
notification-tiling-path-started = Caminho de preenchimento iniciado
notification-tiling-path-updated = Caminho de preenchimento atualizado
notification-tiling-path-reset = Caminho de preenchimento descartado
notification-tiling-path-painted = Caminho de preenchimento pintado

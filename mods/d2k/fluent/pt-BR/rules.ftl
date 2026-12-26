## player.yaml
options-tech-level =
    .low = Baixo
    .medium = Médio
    .no-powers = Sem superpoderes
    .unrestricted = Ilimitado

checkbox-automatic-concrete =
    .label = Concreto automático
    .description = Fundações de concreto são colocadas automaticamente sob as construções

notification-insufficient-funds = Fundos insuficientes.
notification-new-construction-options = Novas opções de construção.
notification-cannot-deploy-here = Não é possível desdobrar aqui.
notification-low-power = Energia baixa.
notification-base-under-attack = Base sob ataque.
notification-ally-under-attack = Nosso aliado está sob ataque.
notification-harvester-under-attack = Colheitadeira sob ataque.
notification-silos-needed = Silos necessários.
notification-no-room-for-new-unit = Sem espaço para nova unidade.
notification-cannot-build-here = Não é possível construir aqui.
notification-one-of-our-buildings-has-been-captured = Uma de nossas construções foi capturada.

## world.yaml
notification-game-saved = Jogo salvo.

dropdown-map-worms =
    .label = Vermes
    .description = Vermes percorrem o mapa, devorando forças despreparadas

options-starting-units =
    .mcv-only = Só VCM
    .light-support = Suporte leve
    .heavy-support = Suporte pesado
    .carryall = VCM + Carryall

resource-spice = Especiaria

faction-random =
    .name = Qualquer
    .description = Casa aleatória
    Uma casa aleatória é escolhida no início da partida

faction-atreides =
    .name = Atreides
    .description = Casa Atreides
    Os nobres Atreides, do mundo aquático de Caladan,
    contam com seus ornitópteros para garantir a superioridade aérea.
    Aliaram-se aos Fremen, os temíveis guerreiros nativos
    de Duna, que podem se mover sem serem detectados em batalha.

    Variações da facção:
        - Tanques de Combate equilibrados em velocidade e resistência

    Unidades especiais:
        - Granadeiro
        - Fremen
        - Tanque Sônico

    Superarma:
        - Ataque aéreo

faction-harkonnen =
    .name = Harkonnen
    .description = Casa Harkonnen
    Os malvados Harkonnen não vão parar diante de nada para controlar a especiaria.
    Contam com força bruta e armas atômicas para alcançar seus objetivos:
    riqueza e a destruição da Casa Atreides.

    Variações da facção:
        - Tanques de Combate mais resistentes, mas mais lentos

    Unidades especiais:
        - Sardaukar
        - Devastator

    Superarma:
        - Míssil Mão da Morte

faction-ordos =
    .name = Ordos
    .description = Casa Ordos
    Do mundo gelado de Sigma Draconis IV, os insidiosos Ordos são conhecidos por
    sua riqueza, ganância e traição. Muitas vezes recorrem a mercenários, sabotagem
    e tecnologias ixianas proibidas para levar vantagem.

    Variações da facção:
        - Os Trikes são substituídos pelos Raider Trikes
        - Tanques de Combate mais rápidos, mas menos resistentes

    Unidades especiais:
        - Raider Trike
        - Stealth Raider Trike
        - Saboteur
        - Deviator

faction-corrino =
    .name = Corrino

faction-mercenaries =
    .name = Mercenários

faction-smugglers =
    .name = Contrabandistas

faction-fremen =
    .name = Fremen

map-generator-d2k = Gerador de mapas
map-generator-clear = Terreno limpo

## defaults.yaml
notification-unit-lost = Unidade perdida.
notification-unit-promoted = Unidade promovida.
notification-enemy-building-captured = Construção inimiga capturada.
notification-primary-building-selected = Construção principal selecionada.

## aircraft.yaml
actor-carryall-reinforce =
    .name = Carryall
    .description =
    Nave grande e alada, presa ao planeta
    Leva e traz colheitadeiras automaticamente das/de campos de Especiaria.
    Leva veículos para as Plataformas de Reparo quando ordenado.

actor-carryall-encyclopedia =
    Transporta automaticamente as Colheitadeiras entre os campos de Especiaria e as Refinarias. Também pode pegar unidades e levá-las à Plataforma de Reparo quando ordenado.

    O Carryall é uma aeronave de transporte levemente blindada. É vulnerável a mísseis e só pode ser atingido por armas antiaéreas.

actor-frigate-name = Fragata

actor-ornithopter =
    .name = Ornitóptero
    .encyclopedia =
    A aeronave mais rápida de Duna, levemente blindada e capaz de soltar bombas de 500 lb. Muito eficaz contra infantaria e alvos levemente blindados, com a capacidade de danificar outros tipos de blindagem.

actor-ornithopter-husk-name = Ornitóptero
actor-carryall-husk-name = Carryall
actor-carryall-huskvtol-name = Carryall

## arrakis.yaml
notification-worm-attack = Ataque de verme.
notification-worm-sign = Sinal de verme.

actor-spicebloom-spawnpoint-name = Ponto de surgimento de Flor de Especiaria
actor-spicebloom-name = Flor de Especiaria
actor-sandworm-name = Verme da Areia
actor-sietch-name = Sietch Fremen

## defaults.yaml
meta-vehicle-generic-name = Unidade
meta-husk-generic-name = Unidade destruída
meta-aircrafthusk-generic-name = Unidade
meta-infantry-generic-name = Unidade
meta-plane-generic-name = Unidade
meta-building-generic-name = Estrutura

## husks.yaml
actor-mcv-husk-name = Veículo de Construção Móvel (destruído)
actor-harvester-husk-name = Colheitadeira de Especiaria (destruída)
actor-siege-tank-husk-name = Tanque de Cerco (destruído)
actor-missile-tank-husk-name = Tanque de Mísseis (destruído)
actor-sonic-tank-husk-name = Tanque Sônico (destruído)
actor-devastator-husk-name = Devastator (destruído)
actor-deviator-husk-name = Deviator (destruído)
meta-combat-tank-husk-name = Tanque de Combate (destruído)

## infantry.yaml
actor-light-inf =
    .name = Infantaria Leve
    .description =
    Infantaria de uso geral.
      Forte contra infantaria
      Fraca contra tanques e artilharia
    .encyclopedia =
    Soldados levemente blindados, equipados com fuzis de assalto de 9 mm. São eficazes contra infantaria e veículos levemente blindados.

    A Infantaria Leve é resistente a mísseis e armas de grande calibre, mas muito vulnerável a altos explosivos, fogo e armas leves.

    Resumo:

        - Raio de explosão: Pequeno
        - Visão: Muito pequena
        - Forte contra Infantaria Leve, Soldado, Tanque de Mísseis, Deviator
        - Fraca contra Tanque de Combate, Tanque de Cerco, Granadeiro, Trike, Tanque Sônico

actor-engineer =
    .name = Engenheiro
    .description =
    Infiltra-se e captura
    estruturas inimigas.
      Forte contra construções
      Fraco contra tudo
      Repara penhascos danificados
    .encyclopedia =
    Pode ser usado para capturar construções inimigas.

    Engenheiros são resistentes a armas antitanque, mas muito vulneráveis a altos explosivos, fogo e armas leves.

    O Engenheiro pode reativar uma carcaça destruída para um estado mal funcional. Isso permite enviar a carcaça à plataforma de reparo mais próxima para conserto total.

actor-trooper =
    .name = Soldado
    .description =
    Infantaria antitanque.
      Forte contra tanques
      Fraca contra infantaria e artilharia
    .encyclopedia =
    Armados com ogivas de mísseis teleguiados e perfurantes, os Soldados são muito eficazes contra veículos e construções, mas têm dificuldade contra infantaria.

    Soldados são resistentes a armas antitanque, mas muito vulneráveis a altos explosivos, fogo e armas de bala.

    Resumo:

        - Raio de explosão: Médio
        - Visão: Pequena
        - Forte contra Tanque de Combate, Tanque de Mísseis, Quad, Trike, Deviator, Construções, Defesas
        - Fraco contra Tanque de Cerco, Infantaria Leve, Granadeiro, Tanque Sônico

actor-thumper =
    .name = Batedor
    .description =
    Atrai vermes próximos quando desdobrado.
      Desarmado
    .encyclopedia =
    Desdobra um aparelho de batida barulhento que atrai Vermes da Areia para a área.

actor-fremen =
    .name = Fremen
    .description =
    Unidade de elite de infantaria com fuzis de assalto e foguetes.
      Forte contra infantaria e veículos
      Fraca contra artilharia
      Habilidade especial: Invisibilidade
    .encyclopedia =
    Os guerreiros nativos do deserto de Duna, armados com fuzis de assalto e foguetes de 10 mm. Seu poder de fogo é igualmente eficaz contra infantaria e veículos.

    Unidades Fremen são muito vulneráveis a altos explosivos e armas de bala.

    Resumo:

        - Raio de explosão: Médio
        - Visão: Pequena
        - Forte contra Quad, Trike, Tanque de Mísseis, Tanque de Combate, Devastator, Construções, Defesas
        - Fraco contra Tanque de Cerco, Infantaria Leve, Granadeiro, Tanque Sônico

actor-grenadier =
    .name = Granadeiro
    .description =
    Infantaria com granadas.
      Forte contra construções e infantaria
      Fraca contra veículos
    .encyclopedia =
    Uma unidade de artilharia de infantaria forte contra construções. Têm chance de explodir ao morrer, então não devem ser agrupados.

    Resumo:

        - Raio de explosão: Grande
        - Visão: Pequena
        - Forte contra Infantaria Leve, Trike, Tanque de Mísseis, Tanque de Combate, Construções, Defesas
        - Fraco contra Tanque de Cerco, Tanque de Combate, Tanque Sônico, Devastator

actor-sardaukar =
    .name = Sardaukar
    .description =
    Infantaria de assalto de elite dos Corrino.
      Forte contra infantaria e veículos
      Fraca contra artilharia
    .encyclopedia =
    Tropas pesadas e poderosas, equipadas com uma metralhadora eficaz contra infantaria e um lança-foguetes para alvos veículos. Quando esmagado, a unidade explode e danifica o veículo que está por cima.

    Resumo:

        - Raio de explosão: Grande
        - Visão: Pequena
        - Forte contra Trike, Quad, Tanque de Mísseis, Tanque de Combate, Construções, Defesas
        - Fraco contra Tanque de Cerco, Tanque Sônico, Granadeiro, Esmagamento por tanque

actor-mpsardaukar-description =
    Infantaria de assalto de elite dos Harkonnen.
      Forte contra infantaria e veículos
      Fraca contra artilharia

actor-saboteur =
    .name = Saboteur
    .description =
    Infantaria furtiva com explosivos.
    Fica invisível por tempo limitado.
      Forte contra construções, veículos
      Fraco contra tudo
      Habilidade especial: Destrói construções e veículos
    .encyclopedia =
    Uma unidade militar especializada da Casa Ordos, capaz de demolir construções e veículos inimigos ao entrar neles, mas morrendo na explosão resultante. Pode ativar a autodestruição e danificar unidades inimigas próximas.

    O Saboteur é resistente a armas antitanque, mas muito vulnerável a altos explosivos, fogo e armas de bala.

actor-nsfremen-description =
    Unidade de elite de infantaria com fuzis de assalto e foguetes.
      Forte contra infantaria e veículos
      Fraca contra artilharia

## misc.yaml
actor-crate-name = Caixote
actor-mpspawn-name = (ponto de partida multijogador)
actor-waypoint-name = (ponto de passagem para comportamento de script)
actor-camera-name = (revela a área para o dono)
actor-wormspawner-name = (local de surgimento de vermes)

actor-upgrade-conyard =
    .name = Melhoria do Estaleiro de Construção
    .description =
    Libera opções adicionais de construção:
    - Laje de Concreto Grande
    - Torre de Foguetes

actor-upgrade-barracks =
    .name = Melhoria do Quartel
    .description =
    Libera infantaria adicional:
    - Soldado
    - Engenheiro
    - Batedor

    Necessária para liberar infantaria específica de facção:
    - Atreides: Granadeiro
    - Harkonnen: Sardaukar

actor-upgrade-light =
    .name = Melhoria da Fábrica Leve
    .description =
    Libera unidades leves adicionais:
    - Quad de Mísseis

    Necessária para liberar uma unidade leve específica de facção:
    - Ordos: Stealth Raider Trike

actor-upgrade-heavy =
    .name = Melhoria da Fábrica Pesada
    .description =
    Libera opções adicionais de construção:
    - Centro de Pesquisa IX

    Libera unidades pesadas adicionais:
    - Tanque de Cerco
    - Tanque de Mísseis
    - VCM

actor-upgrade-hightech =
    .name = Melhoria da Fábrica de Alta Tecnologia
    .description =
    Libera a superarma Ataque Aéreo dos Atreides.

actor-deathhand =
    .name = Mão da Morte
    .encyclopedia =
    Armado com munições atômicas de fragmentação, detona acima do alvo, causando grande dano em uma área ampla.

## structures.yaml
notification-construction-complete = Construção concluída.
notification-unit-ready = Unidade pronta.
notification-repairing = Reparando.
notification-unit-repaired = Unidade reparada.
notification-select-target = Selecione o alvo.
notification-missile-launch-detected = Lançamento de míssil detectado.
notification-airstrike-ready = Ataque aéreo pronto.
notification-building-lost = Construção perdida.
notification-reinforcements-have-arrived = Reforços chegaram.
notification-death-hand-missile-prepping = Preparando o míssil Mão da Morte.
notification-death-hand-missile-ready = Míssil Mão da Morte pronto.
notification-fremen-ready = Fremen prontos.
notification-saboteur-ready = Saboteur pronto.

meta-concrete =
    .generic-name = Estrutura
    .description =
    Fornece uma fundação resistente que
    protege contra danos do terreno.

actor-concrete-a =
    .name = Laje de Concreto
    .encyclopedia =
    Construções que não estão sobre uma Laje de Concreto sofrem dano contínuo do ambiente hostil do deserto de Duna. Embora reparos sejam possíveis, colocar estruturas sobre concreto evita o desgaste contínuo.

    O concreto é vulnerável à maioria das armas e não pode ser reparado depois de danificado.

actor-concrete-b-name = Laje de Concreto Grande

actor-construction-yard =
    .name = Estaleiro de Construção
    .description = Produz estruturas.
    .encyclopedia =
    Servindo de fundação para qualquer base construída em Arrakis, o Estaleiro de Construção produz uma pequena quantidade de energia e permite construir novas estruturas. Proteja esta estrutura! Ela é essencial para o sucesso da sua base.

    Os estaleiros de construção são razoavelmente resistentes, mas vulneráveis a todas as armas em graus variados.

actor-wind-trap =
    .name = Armadilha de Vento
    .description =
    Fornece energia a outras
    estruturas.
    .encyclopedia =
    Produz energia e água para sua base. Grandes dutos acima do solo canalizam correntes de vento para o subsolo, até turbinas enormes que movem geradores e extratores de umidade.

    As Armadilhas de Vento são vulneráveis à maioria das armas.

actor-barracks =
    .name = Quartel
    .description = Treina infantaria.
    .encyclopedia =
    Necessário para produzir e treinar unidades de infantaria leve, pode ser melhorado para treinar infantaria avançada em missões posteriores.

    Os Quartéis são vulneráveis à maioria das armas.

actor-refinery =
    .name = Refinaria de Especiaria
    .description =
    As colheitadeiras descarregam Especiaria aqui
    para processamento.
    .encyclopedia =
    A base de toda a produção de Especiaria em Duna. As colheitadeiras transportam a Especiaria minerada até a Refinaria, onde ela é convertida em créditos. A Especiaria refinada é distribuída automaticamente para Silos e Refinarias para armazenamento. Cada refinaria pode armazenar Especiaria. Uma Colheitadeira de Especiaria é entregue por Carryall assim que uma Refinaria é construída.

    As Refinarias são vulneráveis à maioria das armas.

actor-silo =
    .name = Silo
    .description = Armazena o excesso de Especiaria colhida.
    .encyclopedia =
    Armazena a Especiaria minerada. Qualquer excedente das Refinarias é distribuído igualmente entre todos os Silos disponíveis. Se a capacidade de armazenamento for excedida, a Especiaria extra é perdida. Silos destruídos ou capturados redistribuem seu conteúdo, desde que haja espaço suficiente.

    O Silo de Especiaria é vulnerável à maioria das armas.

actor-light-factory =
    .name = Fábrica Leve
    .description = Produz veículos leves.
    .encyclopedia =
    Necessária para produzir veículos de combate pequenos e levemente blindados. Pode ser melhorada em missões posteriores para fabricar veículos leves mais avançados.

    A Fábrica Leve é vulnerável à maioria das armas.

actor-heavy-factory =
    .name = Fábrica Pesada
    .description = Produz veículos pesados.
    .encyclopedia =
    Permite a construção de veículos pesados como Colheitadeiras e Tanques de Combate. Com melhorias, libera veículos avançados, embora alguns exijam construções adicionais.

    A Fábrica Pesada é vulnerável à maioria das armas.

actor-outpost =
    .name = Posto Avançado
    .description =
    Fornece um mapa de radar do campo de batalha.
    Exige energia para funcionar.
    Detecta unidades furtivas.
    .encyclopedia =
    Assim que houver energia suficiente, o Posto Avançado de Radar é ativado, fornecendo um mapa de radar.

    O Posto Avançado de Radar é vulnerável à maioria das armas.

actor-starport =
    .name = Starport
    .description = Zona de pouso para reforços rápidos, por um preço.
    .encyclopedia =
    Libera o comércio intergaláctico com a Guilda de Mercadores CHOAM, onde veículos e unidades aéreas podem ser comprados a preços variados. Esta instalação é essencial para adquirir unidades da Guilda.

    Mesmo com blindagem pesada, o Starport é vulnerável à maioria das armas.

actor-wall =
    .name = Muro de Concreto
    .generic-name = Estrutura
    .description = Detém unidades e bloqueia o fogo inimigo.
    .encyclopedia =
    As barreiras defensivas mais eficazes de Duna, bloqueando o fogo de tanques e impedindo o movimento de unidades.

    Muros só podem ser danificados por armas explosivas, mísseis e obuses. Assim como as Lajes de Concreto, não podem ser reparados depois de danificados.

actor-medium-gun-turret =
    .name = Torre de Canhão
    .description =
    Estrutura defensiva. Detecta unidades furtivas.
      Forte contra veículos leves
      Média contra infantaria
      Fraca contra tanques e aeronaves
    .encyclopedia =
    Uma arma de alcance médio eficaz contra todos os tipos de veículo, especialmente os fortemente blindados. Atira automaticamente em qualquer unidade inimiga ao seu alcance e exige energia para funcionar.

    A Torre de Canhão é resistente a armas leves e explosivas, mas vulnerável a mísseis e explosivos pesados.

actor-large-gun-turret =
    .name = Torre de Foguetes
    .description =
    Estrutura defensiva. Detecta unidades furtivas.
    Exige energia para funcionar.
      Forte contra tanques, aeronaves, alvos em movimento
      Fraca contra infantaria
    .encyclopedia =
    Uma estrutura defensiva aprimorada, com alcance maior e cadência de tiro mais rápida que a Torre de Canhão. Seu sistema de mira avançado exige energia para funcionar.

    A Torre de Foguetes é resistente a armas de fogo e explosivas, mas vulnerável a mísseis e armas de grande calibre.

actor-repair-pad =
    .name = Plataforma de Reparo
    .description =
    Repara veículos.
    Permite construir VCMs.
    .encyclopedia =
    Repara unidades por uma fração do seu custo de produção.

    A Plataforma de Reparo é vulnerável à maioria das armas.

actor-high-tech-factory =
    .name = Fábrica de Alta Tecnologia
    .description = Libera tecnologia avançada.
    .airstrikepower-name = Ataque Aéreo
    .airstrikepower-description = Ornitópteros bombardeiam o alvo.
    .encyclopedia =
    Produz unidades aéreas e é necessária para construir Carryalls. A Casa Atreides pode melhorar esta instalação para construir Ornitópteros para ataques aéreos em missões posteriores.

    A Fábrica de Alta Tecnologia é vulnerável à maioria das armas.

actor-research-centre =
    .name = Centro de Pesquisa IX
    .description = Libera tanques avançados.
    .encyclopedia =
    Fornece melhorias tecnológicas para estruturas e veículos. Esta instalação é necessária para desenvolver armas especiais avançadas e protótipos.

    O Centro de Pesquisa IX é vulnerável à maioria das armas.

actor-palace =
    .name = Palácio
    .description = Libera infantaria e armas de elite.
    .encyclopedia =
    Serve como centro de comando depois de construído, oferecendo opções adicionais e armas especiais.

    Mesmo com blindagem pesada, o Palácio é vulnerável à maioria das armas.
    .nukepower-name = Mão da Morte
    .nukepower-description = Lança um míssil atômico em um local alvo.
    .produceactorpower-fremen-name = Recrutar Fremen
    .produceactorpower-fremen-description = Unidade de elite de infantaria com fuzis de assalto e foguetes.
      Forte contra infantaria e veículos
      Fraca contra artilharia
      Habilidade especial: Invisibilidade
    .produceactorpower-saboteur-name = Recrutar Saboteur
    .produceactorpower-saboteur-description = Infantaria furtiva com explosivos.
    Pode ser desdobrado para ficar invisível por tempo limitado.
      Forte contra construções
      Fraco contra tudo
      Habilidade especial: Destrói construções

## vehicles.yaml
actor-mcv =
    .name = Veículo de Construção Móvel
    .description =
    Desdobra-se em um Estaleiro de Construção.
      Desarmado
    .encyclopedia =
    Precisa ser levado até uma área onde possa ser desdobrado. Depois de encontrar uma superfície rochosa adequada, o VCM pode ser transformado em um Estaleiro de Construção.

    VCMs são resistentes a balas e explosivos leves. São vulneráveis a mísseis e armas de grande calibre.

actor-harvester =
    .name = Colheitadeira de Especiaria
    .description =
    Coleta Especiaria para processamento.
      Desarmada
    .encyclopedia =
    Resistente a balas e, em certa medida, a altos explosivos. Vulnerável a mísseis e armas de grande calibre.

    Uma Colheitadeira vem junto com uma Refinaria.

actor-trike =
    .name = Trike
    .description =
    Batedor rápido.
      Forte contra infantaria
      Fraco contra tanques
    .encyclopedia =
    Veículos de três rodas levemente blindados, armados com metralhadoras pesadas, eficazes contra infantaria e veículos levemente blindados.

    Trikes são vulneráveis à maioria das armas; armas de grande calibre são um pouco menos eficazes contra eles.

    Resumo:

        - Raio de explosão: Pequeno
        - Visão: Grande
        - Forte contra Infantaria Leve, Soldado, Tanque de Mísseis, Deviator
        - Fraco contra Tanque de Combate, Tanque de Cerco, Granadeiro, Sardaukar

    Dica: o Trike tem 0,5 de vantagem de alcance contra infantaria leve. Recue assim que a infantaria leve chegar perto.

actor-quad =
    .name = Quad de Mísseis
    .description =
    Batedor com mísseis.
      Forte contra veículos
      Fraco contra infantaria, tanques
    .encyclopedia =
    Superior ao Trike em blindagem e poder de fogo, o Quad é um veículo de quatro rodas que dispara foguetes perfurantes. É eficaz contra a maioria dos veículos.

    Quads são resistentes a balas e, em menor grau, a explosivos. São vulneráveis a mísseis e armas de grande calibre.

    Resumo:

        - Raio de explosão: Médio
        - Visão: Média
        - Forte contra Tanques de Cerco, Tanques Sônicos, Construções
        - Fraco contra Tanques de Combate, Soldados, Tanques de Mísseis

    Dica: o Quad tem grande imprecisão contra alvos em movimento. Chegue o mais perto possível do alvo para causar o dano máximo.

actor-siege-tank =
    .name = Tanque de Cerco
    .description =
    Artilharia de cerco.
      Forte contra infantaria e construções
      Fraco contra tanques
    .encyclopedia =
    Incrivelmente eficaz contra infantaria e veículos levemente blindados, mas tem dificuldade contra alvos fortemente blindados. Tem um longo alcance de tiro.

    Tanques de Cerco são resistentes a balas e, em certa medida, a explosivos. São vulneráveis a mísseis e armas de grande calibre.

    Grandes cargas de obuses explosivos são a razão da grande explosão após a destruição do veículo

    Resumo:

        - Raio de explosão: Grande
        - Visão: Grande
        - Forte contra qualquer infantaria, Trike, Deviator
        - Fraco contra Tanque de Combate, Quad, Tanque de Mísseis

    Dica: o Tanque de Cerco pode atirar além do seu alcance de visão.

actor-missile-tank =
    .name = Tanque de Mísseis
    .description =
    Artilharia de foguetes.
      Forte contra veículos, construções e aeronaves
      Fraco contra infantaria
    .encyclopedia =
    Derruba aeronaves e é eficaz contra a maioria dos alvos, exceto infantaria.

    Tanques de Mísseis são vulneráveis à maioria das armas; armas de grande calibre são um pouco menos eficazes.

    Resumo:

        - Raio de explosão: Médio
        - Visão: Grande
        - Forte contra Tanque de Combate, Devastator, Quad
        - Fraco contra qualquer tipo de infantaria, Trike, Stealth Raider

    Dica: o Tanque de Mísseis pode atirar além do seu alcance de visão.

actor-sonic-tank =
    .name = Tanque Sônico
    .description =
    Dispara ondas sônicas.
      Forte contra infantaria e veículos
      Fraco contra tanques, artilharia de foguetes
    .encyclopedia =
    Muito eficaz contra infantaria e veículos levemente blindados, mas mais fraco contra alvos blindados.

    Suas ondas sônicas danificam todas as unidades no caminho.

    Resistente a balas e pequenos explosivos, mas vulnerável a mísseis e armas de grande calibre.

    Resumo:

        - Raio de explosão: Muito grande
        - Visão: Média
        - Forte contra qualquer infantaria, Tanque de Cerco, Tanque de Mísseis, Deviator
        - Fraco contra Tanque de Combate, Quad, Devastator

    Dica: a força da onda sônica aumenta com a distância. Tente atirar no alcance máximo para causar o dano máximo.

actor-devastator =
    .name = Devastator
    .description =
    Tanque superpesado.
      Forte contra tanques
      Fraco contra artilharia de foguetes
    .encyclopedia =
    Como o tanque mais poderoso de Duna, o Devastator é lento, mas muito eficaz contra a maioria das unidades. Dispara cargas duplas de plasma e pode se autodestruir sob comando, danificando unidades e estruturas próximas.

    Resistente a balas e altos explosivos, mas vulnerável a mísseis e armas de grande calibre.

    Resumo:

        - Raio de explosão: Grande
        - Visão: Média
        - Forte contra Tanque de Combate, Tanque de Cerco, Infantaria Leve, Tanque Sônico
        - Fraco contra Soldados, Tanque de Mísseis, Deviator

    Dica: o Devastator é vulnerável contra muitos Soldados. Use a autodestruição em vez disso.

actor-raider =
    .name = Raider Trike
    .description =
    Batedor aprimorado.
      Forte contra infantaria e veículos leves
      Fraco contra tanques
    .encyclopedia =
    Os Raider Trikes, aprimorados pela Casa Ordos, têm poder de fogo, velocidade e blindagem melhores. Equipados com canhões duplos de 20 mm, são fortes contra infantaria e veículos levemente blindados.

    Raiders são vulneráveis à maioria das armas, embora armas de grande calibre (tanques de combate) sejam um pouco menos eficazes contra eles.

    Resumo:

        - Raio de explosão: pequeno
        - Visão: Grande
        - Forte contra Infantaria Leve, Soldado, Tanque de Mísseis, Deviator, Trike
        - Fraco contra Tanque de Combate, Tanque de Cerco, Granadeiro, Sardaukar, Quad

actor-stealth-raider =
    .name = Stealth Raider Trike
    .description =
    Raider Trike invisível.
      Forte contra infantaria e veículos leves
      Fraco contra tanques
    .encyclopedia =
    Uma versão camuflada do Raider, boa para ataques furtivos. Fica visível quando dispara suas metralhadoras.

    Resumo:

        - Raio de explosão: Pequeno
        - Visão: Grande
        - Forte contra Infantaria Leve, Soldado, Tanque de Mísseis, Deviator, Trike
        - Fraco contra Tanque de Combate, Tanque de Cerco, Granadeiro, Sardaukar

    Dica: Tanques de Cerco e de Mísseis podem atirar além da sua visão. Use o Stealth Raider para ampliar a visão deles, para que atirem no alcance máximo.

actor-deviator =
    .name = Deviator
    .description =
    Dispara uma ogiva que muda a
    lealdade dos veículos inimigos.
    .encyclopedia =
    Dispara mísseis que liberam uma nuvem de silício, alterando temporariamente a lealdade dos veículos atingidos. O pessoal é pouco afetado pela nuvem.

    O Deviator é vulnerável à maioria das armas; armas de grande calibre são um pouco menos eficazes.

    Resumo:

        - Raio de explosão: Pequeno
        - Visão: Média
        - Forte contra Tanque de Combate, Quad, Devastator, Tanque de Mísseis
        - Fraco contra qualquer infantaria, Tanque de Mísseis, Tanque Sônico, Trike

    Dica: o tempo de recarga do Deviator é muito longo. Deixe alguns Deviators na sua mistura em "segurar fogo" para sempre ter um míssil pronto quando surgir a oportunidade.


meta-combat-tank-description =
    Tanque de Combate principal.
      Forte contra tanques
      Fraco contra infantaria

actor-combat-tank-a =
    .name = Tanque de Combate Atreides
    .encyclopedia =
    Eficaz contra a maioria dos veículos, mas menos adequado contra alvos levemente blindados.

    Resistente a balas e explosivos pesados, mas vulnerável a mísseis e armas de grande calibre. O Tanque de Combate Atreides é um bom equilíbrio entre mobilidade e blindagem, com uma pequena vantagem de alcance.

    Resumo:

        - Raio de explosão: médio
        - Visão: Média
        - Forte contra Tanque de Combate, Tanque de Cerco, Quad, Tanque Sônico
        - Fraco contra Soldado, Tanque de Mísseis, Devastator, Deviator

    Bônus do tanque Atreides: alcance melhor

actor-combat-tank-h =
    .name = Tanque de Combate Harkonnen
    .encyclopedia =
    Eficaz contra a maioria dos veículos, mas menos adequado contra alvos levemente blindados.

    Mais forte que seus equivalentes, mas também mais lento e com cadência de tiro menor.

    Resumo:

        - Raio de explosão: médio
        - Visão: Média
        - Forte contra Tanque de Combate, Tanque de Cerco, Quad, Tanque Sônico
        - Fraco contra Soldado, Tanque de Mísseis, Devastator, Deviator

    Bônus do tanque Harkonnen: blindagem mais forte

actor-combat-tank-o =
    .name = Tanque de Combate Ordos
    .encyclopedia =
    Eficaz contra a maioria dos veículos, mas menos adequado contra alvos levemente blindados.

    A variante mais rápida do Tanque de Combate, mas também a mais fraca. Melhor cadência de tiro que seus equivalentes.

    Resumo:

        - Raio de explosão: médio
        - Visão: Média
        - Forte contra Tanque de Combate, Tanque de Cerco, Quad, Tanque Sônico
        - Fraco contra Soldado, Tanque de Mísseis, Devastator, Deviator

    Bônus do tanque Ordos: cadência de tiro

meta-destroyabletile =
    .generic-name = Passagem (destrutível)
    .name = Passagem (destrutível)

meta-destroyedtile =
    .generic-name = Passagem (reparável)
    .name = Passagem (reparável)

## ai.yaml
bot-omnius =
    .name = Omnius

bot-vidius =
    .name = Vidious

bot-gladius =
    .name = Gladius

## map-generators.yaml
label-random-map = Mapa aleatório
label-clear-map-generator-option-tile = Terreno
label-clear-map-generator-choice-tile-sand =
   .label = Areia
label-clear-map-generator-choice-tile-concrete =
   .label = Concreto
label-clear-map-generator-choice-tile-dune =
   .label = Duna
label-clear-map-generator-choice-tile-rock =
   .label = Rocha
label-clear-map-generator-choice-tile-platform =
   .label = Plataforma

label-d2k-map-generator-option-seed = Semente
label-d2k-map-generator-option-terrain-type = Tipo de terreno
label-d2k-map-generator-choice-terrain-type-rocky =
   .label = Rochoso
label-d2k-map-generator-choice-terrain-type-rough =
   .label = Acidentado
label-d2k-map-generator-choice-terrain-type-flat =
   .label = Plano
label-d2k-map-generator-choice-terrain-type-pockets =
   .label = Bolsões
label-d2k-map-generator-option-players = Jogadores

label-d2k-map-generator-option-symmetry = Simetria
label-d2k-map-generator-choice-mirror-none =
   .label = Nenhuma
label-d2k-map-generator-choice-symmetry-mirror-horizontal =
   .label = Espelho horizontal
label-d2k-map-generator-choice-symmetry-mirror-vertical =
   .label = Espelho vertical
label-d2k-map-generator-choice-symmetry-mirror-diagonal-tl =
   .label = Espelho diagonal (superior esquerda)
label-d2k-map-generator-choice-symmetry-mirror-diagonal-tr =
   .label = Espelho diagonal (superior direita)
label-d2k-map-generator-choice-symmetry-mirror-2-rotations =
   .label = 2 rotações
label-d2k-map-generator-choice-symmetry-mirror-3-rotations =
   .label = 3 rotações
label-d2k-map-generator-choice-symmetry-mirror-4-rotations =
   .label = 4 rotações
label-d2k-map-generator-choice-symmetry-mirror-5-rotations =
   .label = 5 rotações
label-d2k-map-generator-choice-symmetry-mirror-6-rotations =
   .label = 6 rotações
label-d2k-map-generator-choice-symmetry-mirror-7-rotations =
   .label = 7 rotações
label-d2k-map-generator-choice-symmetry-mirror-8-rotations =
   .label = 8 rotações

label-d2k-map-generator-option-resources = Recursos
label-d2k-map-generator-choice-resources-none =
   .label = Nenhum
label-d2k-map-generator-choice-resources-low =
   .label = Baixo
label-d2k-map-generator-choice-resources-medium =
   .label = Médio
label-d2k-map-generator-choice-resources-high =
   .label = Alto
label-d2k-map-generator-choice-resources-very-high =
   .label = Muito alto
label-d2k-map-generator-choice-resources-full =
   .label = Cheio

label-d2k-map-generator-option-worms = Vermes
label-d2k-map-generator-choice-worms-none =
   .label = Nenhum
label-d2k-map-generator-choice-worms-low =
   .label = Baixo
label-d2k-map-generator-choice-worms-medium =
   .label = Médio
label-d2k-map-generator-choice-worms-high =
   .label = Alto

label-d2k-map-generator-option-density = Densidade
label-d2k-map-generator-choice-density-players =
   .label = Escalar com jogadores
label-d2k-map-generator-choice-density-area-and-players =
   .label = Escalar com tamanho e jogadores
label-d2k-map-generator-choice-density-area-very-low =
   .label = Muito baixa
label-d2k-map-generator-choice-density-area-low =
   .label = Baixa
label-d2k-map-generator-choice-density-area-medium =
   .label = Média
label-d2k-map-generator-choice-density-area-high =
   .label = Alta
label-d2k-map-generator-choice-density-area-very-high =
   .label = Muito alta

extends RefCounted
class_name VampireCampaignCatalog

const REGIONS = [
	{"id":"gothic_city","name":"Cidade Velha de Santa Bruma","chapter_title":"As Cinzas da Catedral","biome":"Cidade gótica","description":"Ruelas de pedra, torres antigas e um campanário que voltou a tocar sem mãos.","ground_color":"#25232b","wall_color":"#45404a","accent_color":"#a52f48","light_color":"#d8a66c"},
	{"id":"modern_metropolis","name":"Distrito Neon de Vesper","chapter_title":"A Cidade que Não Dorme","biome":"Metrópole moderna","description":"Arranha-céus, vias elevadas e letreiros que escondem desaparecimentos.","ground_color":"#17252d","wall_color":"#263c4a","accent_color":"#23a9b7","light_color":"#d45e9b"},
	{"id":"residential_district","name":"Jardins de Cinza","chapter_title":"O Bairro das Portas Fechadas","biome":"Distrito residencial","description":"Casas silenciosas, jardins abandonados e raízes que atravessam o concreto.","ground_color":"#292a25","wall_color":"#555143","accent_color":"#8d985a","light_color":"#c6a779"},
	{"id":"industrial_district","name":"Complexo Ferro-Negro","chapter_title":"A Forja dos Condenados","biome":"Distrito industrial","description":"Galpões, caldeiras e uma linha de produção alimentada por energia desconhecida.","ground_color":"#252729","wall_color":"#494d50","accent_color":"#d06b32","light_color":"#e3bb65"},
	{"id":"supernatural_territory","name":"Território do Véu","chapter_title":"O Coração de Cinza","biome":"Território sobrenatural","description":"Um lugar impossível onde arquitetura, gravidade e memória se fragmentam.","ground_color":"#171523","wall_color":"#30243f","accent_color":"#9d4be0","light_color":"#55c7c1"}
]

const MISSIONS = [
	{"id":"sb-01","chapter_index":0,"chapter_mission":1,"chapter_title":"As Cinzas da Catedral","region_id":"gothic_city","title":"Ecos no Campanário","briefing":"O sino toca há três noites. Descubra quem protege a entrada do campanário.","objective":"Derrote os vigias que bloqueiam o acesso ao campanário.","enemy_title":"Vigia da Sé","enemy_count":3,"enemy_health_multiplier":1.0,"enemy_damage_multiplier":1.0,"enemy_xp_reward":25,"completion_xp":50,"is_boss":false,"enemy_tint":"#a52f48","enemy_scale":1.0},
	{"id":"sb-02","chapter_index":0,"chapter_mission":2,"chapter_title":"As Cinzas da Catedral","region_id":"gothic_city","title":"O Pátio dos Juramentos","briefing":"Os símbolos no claustro foram reacesos. O pátio precisa ser retomado.","objective":"Elimine os guardiões do claustro antes de seguir para a torre.","enemy_title":"Guardião do Claustro","enemy_count":4,"enemy_health_multiplier":1.2,"enemy_damage_multiplier":1.1,"enemy_xp_reward":30,"completion_xp":65,"is_boss":false,"enemy_tint":"#87334b","enemy_scale":1.05},
	{"id":"sb-03","chapter_index":0,"chapter_mission":3,"chapter_title":"As Cinzas da Catedral","region_id":"gothic_city","title":"A Última Badalada","briefing":"A criatura que comanda os vigias aguarda sob o sino.","objective":"Derrote o Carrasco do Sino e silencie o campanário.","enemy_title":"Carrasco do Sino","enemy_count":1,"enemy_health_multiplier":3.5,"enemy_damage_multiplier":1.6,"enemy_xp_reward":90,"completion_xp":120,"is_boss":true,"enemy_tint":"#e04455","enemy_scale":1.65},
	{"id":"vp-01","chapter_index":1,"chapter_mission":1,"chapter_title":"A Cidade que Não Dorme","region_id":"modern_metropolis","title":"Neon sem Pulso","briefing":"Os painéis da avenida transmitem o mesmo rosto desaparecido.","objective":"Limpe a avenida dos sentinelas que controlam os painéis.","enemy_title":"Sentinela de Neon","enemy_count":4,"enemy_health_multiplier":1.35,"enemy_damage_multiplier":1.15,"enemy_xp_reward":30,"completion_xp":70,"is_boss":false,"enemy_tint":"#23a9b7","enemy_scale":1.0},
	{"id":"vp-02","chapter_index":1,"chapter_mission":2,"chapter_title":"A Cidade que Não Dorme","region_id":"modern_metropolis","title":"Linha Morta","briefing":"Uma estação lacrada voltou a receber trens sem condutor.","objective":"Derrote a patrulha que protege a estação subterrânea.","enemy_title":"Agente da Linha Morta","enemy_count":5,"enemy_health_multiplier":1.55,"enemy_damage_multiplier":1.25,"enemy_xp_reward":35,"completion_xp":80,"is_boss":false,"enemy_tint":"#3587a8","enemy_scale":1.08},
	{"id":"vp-03","chapter_index":1,"chapter_mission":3,"chapter_title":"A Cidade que Não Dorme","region_id":"modern_metropolis","title":"O Farol de Vidro","briefing":"No alto da torre, uma consciência artificial guarda o próximo fragmento.","objective":"Enfrente o Vigia do Farol de Vidro.","enemy_title":"Vigia do Farol","enemy_count":1,"enemy_health_multiplier":4.0,"enemy_damage_multiplier":1.75,"enemy_xp_reward":110,"completion_xp":140,"is_boss":true,"enemy_tint":"#57d1d8","enemy_scale":1.75},
	{"id":"jc-01","chapter_index":2,"chapter_mission":1,"chapter_title":"O Bairro das Portas Fechadas","region_id":"residential_district","title":"Janelas que Observam","briefing":"Moradores relatam vultos atrás de janelas vazias.","objective":"Afaste os vigias que cercam as casas da rua principal.","enemy_title":"Vulto do Jardim","enemy_count":4,"enemy_health_multiplier":1.6,"enemy_damage_multiplier":1.25,"enemy_xp_reward":35,"completion_xp":85,"is_boss":false,"enemy_tint":"#8d985a","enemy_scale":1.05},
	{"id":"jc-02","chapter_index":2,"chapter_mission":2,"chapter_title":"O Bairro das Portas Fechadas","region_id":"residential_district","title":"O Quarteirão Silencioso","briefing":"O silêncio se espalha de casa em casa. A origem está no centro do bairro.","objective":"Elimine a guarda que protege o jardim central.","enemy_title":"Guardião das Raízes","enemy_count":5,"enemy_health_multiplier":1.8,"enemy_damage_multiplier":1.35,"enemy_xp_reward":40,"completion_xp":95,"is_boss":false,"enemy_tint":"#6f8248","enemy_scale":1.1},
	{"id":"jc-03","chapter_index":2,"chapter_mission":3,"chapter_title":"O Bairro das Portas Fechadas","region_id":"residential_district","title":"A Casa sob as Raízes","briefing":"A casa mais antiga do bairro respira sob o terreno.","objective":"Derrote a Matriarca das Raízes.","enemy_title":"Matriarca das Raízes","enemy_count":1,"enemy_health_multiplier":4.5,"enemy_damage_multiplier":1.8,"enemy_xp_reward":120,"completion_xp":150,"is_boss":true,"enemy_tint":"#bad36b","enemy_scale":1.8},
	{"id":"fn-01","chapter_index":3,"chapter_mission":1,"chapter_title":"A Forja dos Condenados","region_id":"industrial_district","title":"Caldeiras em Vigília","briefing":"As caldeiras seguem funcionando mesmo depois do abandono da fábrica.","objective":"Retome a área das caldeiras e elimine seus guardiões.","enemy_title":"Vigia da Caldeira","enemy_count":4,"enemy_health_multiplier":1.9,"enemy_damage_multiplier":1.4,"enemy_xp_reward":40,"completion_xp":100,"is_boss":false,"enemy_tint":"#d06b32","enemy_scale":1.1},
	{"id":"fn-02","chapter_index":3,"chapter_mission":2,"chapter_title":"A Forja dos Condenados","region_id":"industrial_district","title":"Esteira dos Condenados","briefing":"A linha de montagem produz armaduras sem qualquer operador.","objective":"Destrua a força de segurança que controla a linha.","enemy_title":"Executor de Ferro","enemy_count":6,"enemy_health_multiplier":2.0,"enemy_damage_multiplier":1.5,"enemy_xp_reward":45,"completion_xp":110,"is_boss":false,"enemy_tint":"#c65a2d","enemy_scale":1.12},
	{"id":"fn-03","chapter_index":3,"chapter_mission":3,"chapter_title":"A Forja dos Condenados","region_id":"industrial_district","title":"O Forno que Respira","briefing":"O núcleo da fábrica parece vivo e protege a passagem para o Véu.","objective":"Derrote o Mestre da Fornalha.","enemy_title":"Mestre da Fornalha","enemy_count":1,"enemy_health_multiplier":5.0,"enemy_damage_multiplier":2.0,"enemy_xp_reward":140,"completion_xp":175,"is_boss":true,"enemy_tint":"#ff8b35","enemy_scale":1.9},
	{"id":"tv-01","chapter_index":4,"chapter_mission":1,"chapter_title":"O Coração de Cinza","region_id":"supernatural_territory","title":"A Margem do Véu","briefing":"O caminho para o outro lado surge entre ruínas que não pertencem ao mundo.","objective":"Abra caminho entre os guardiões da fronteira.","enemy_title":"Guardião do Véu","enemy_count":5,"enemy_health_multiplier":2.1,"enemy_damage_multiplier":1.55,"enemy_xp_reward":45,"completion_xp":125,"is_boss":false,"enemy_tint":"#9d4be0","enemy_scale":1.15},
	{"id":"tv-02","chapter_index":4,"chapter_mission":2,"chapter_title":"O Coração de Cinza","region_id":"supernatural_territory","title":"O Labirinto Invertido","briefing":"As rotas se dobram sobre si mesmas e os guardiões protegem o centro.","objective":"Supere a última defesa antes do núcleo.","enemy_title":"Arauto do Labirinto","enemy_count":6,"enemy_health_multiplier":2.3,"enemy_damage_multiplier":1.7,"enemy_xp_reward":50,"completion_xp":150,"is_boss":false,"enemy_tint":"#b56be8","enemy_scale":1.2},
	{"id":"tv-03","chapter_index":4,"chapter_mission":3,"chapter_title":"O Coração de Cinza","region_id":"supernatural_territory","title":"O Coração de Cinza","briefing":"A entidade no centro do Véu sustenta as rupturas que ameaçam os cinco territórios.","objective":"Derrote o Coração de Cinza e encerre a ruptura.","enemy_title":"Coração de Cinza","enemy_count":1,"enemy_health_multiplier":6.0,"enemy_damage_multiplier":2.2,"enemy_xp_reward":200,"completion_xp":300,"is_boss":true,"enemy_tint":"#e18aff","enemy_scale":2.1}
]


static func region_count() -> int:
	return REGIONS.size()


static func mission_count() -> int:
	return MISSIONS.size()


static func region_at(index: int) -> Dictionary:
	if index < 0 or index >= REGIONS.size():
		return {}
	return REGIONS[index].duplicate(true)


static func mission_at(index: int) -> Dictionary:
	if index < 0 or index >= MISSIONS.size():
		return {}
	return MISSIONS[index].duplicate(true)


static func all_regions() -> Array[Dictionary]:
	var result: Array[Dictionary] = []
	for region in REGIONS:
		result.append(region.duplicate(true))
	return result


static func region_by_id(region_id: String) -> Dictionary:
	for region in REGIONS:
		if String(region.get("id", "")) == region_id:
			return region.duplicate(true)
	return {}


static func index_for_id(mission_id: String) -> int:
	for index in range(MISSIONS.size()):
		if String(MISSIONS[index].get("id", "")) == mission_id:
			return index
	return -1

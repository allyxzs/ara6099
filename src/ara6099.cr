# Urban Atlas (ARA 6099) - Trilingual catalog of the 60xx Neighborhood, City & Urban Life family agents (ara6001–ara6098), with search and theme/role filters
# Local-first Crystal agent: core + CLI + stdlib HTTP server on 127.0.0.1:60990.
# Educational only: does not replace a qualified professional or emergency services; no personalized health or safety recommendation; neighbor and home data never leave this device.
require "http/server"
require "json"

module Ara6099
  VERSION         = "0.1.0"
  PORT            = 60990
  NAME_EN         = "Urban Atlas"
  NAME_PT         = "Atlas Urbano"
  NAME_ES         = "Atlas Urbano"
  DEFAULTS        = [98.0, 98.0, 1.0, 1.0]
  VARIANT_FACTORS = [0.85, 1.0, 1.2, 1.45, 0.7]
  AGENTS          = 98
  CATALOG         = [
    {"n" => 6001, "repo" => "ara6001", "theme" => "Meu Bairro", "role" => "Planejador", "function" => "mapa pessoal do bairro e pontos de referência"},
    {"n" => 6002, "repo" => "ara6002", "theme" => "Meu Bairro", "role" => "Organizador", "function" => "registro de ruas, praças e serviços do bairro"},
    {"n" => 6003, "repo" => "ara6003", "theme" => "Meu Bairro", "role" => "Cronista", "function" => "diário de mudanças no bairro"},
    {"n" => 6004, "repo" => "ara6004", "theme" => "Meu Bairro", "role" => "Guia", "function" => "guia de história e memória do bairro"},
    {"n" => 6005, "repo" => "ara6005", "theme" => "Meu Bairro", "role" => "Curador", "function" => "coleção de fotos antigas e novas do bairro"},
    {"n" => 6006, "repo" => "ara6006", "theme" => "Transporte Urbano", "role" => "Planejador", "function" => "planejador de rotas de ônibus e metrô"},
    {"n" => 6007, "repo" => "ara6007", "theme" => "Transporte Urbano", "role" => "Organizador", "function" => "registro de linhas e horários usados"},
    {"n" => 6008, "repo" => "ara6008", "theme" => "Transporte Urbano", "role" => "Cronista", "function" => "diário de deslocamentos pela cidade"},
    {"n" => 6009, "repo" => "ara6009", "theme" => "Transporte Urbano", "role" => "Guia", "function" => "guia de integração e bilhete de transporte"},
    {"n" => 6010, "repo" => "ara6010", "theme" => "Transporte Urbano", "role" => "Curador", "function" => "calculadora de custo mensal de transporte"},
    {"n" => 6011, "repo" => "ara6011", "theme" => "Feiras e Mercados da Cidade", "role" => "Planejador", "function" => "agenda de feiras livres por dia e bairro"},
    {"n" => 6012, "repo" => "ara6012", "theme" => "Feiras e Mercados da Cidade", "role" => "Organizador", "function" => "lista de compras da feira com preços anotados"},
    {"n" => 6013, "repo" => "ara6013", "theme" => "Feiras e Mercados da Cidade", "role" => "Cronista", "function" => "diário de preços da feira ao longo dos meses"},
    {"n" => 6014, "repo" => "ara6014", "theme" => "Feiras e Mercados da Cidade", "role" => "Guia", "function" => "guia de mercados municipais e sacolões"},
    {"n" => 6015, "repo" => "ara6015", "theme" => "Feiras e Mercados da Cidade", "role" => "Curador", "function" => "registro de feirantes e bancas favoritas"},
    {"n" => 6016, "repo" => "ara6016", "theme" => "Praças e Parques", "role" => "Planejador", "function" => "mapa de praças e parques para visitar"},
    {"n" => 6017, "repo" => "ara6017", "theme" => "Praças e Parques", "role" => "Organizador", "function" => "planejador de piquenique e esporte na praça"},
    {"n" => 6018, "repo" => "ara6018", "theme" => "Praças e Parques", "role" => "Cronista", "function" => "diário de visitas a parques da cidade"},
    {"n" => 6019, "repo" => "ara6019", "theme" => "Praças e Parques", "role" => "Guia", "function" => "guia de árvores e aves dos parques urbanos"},
    {"n" => 6020, "repo" => "ara6020", "theme" => "Praças e Parques", "role" => "Curador", "function" => "organizador de mutirão de cuidado da praça"},
    {"n" => 6021, "repo" => "ara6021", "theme" => "Serviços Públicos", "role" => "Planejador", "function" => "agenda de serviços públicos e repartições"},
    {"n" => 6022, "repo" => "ara6022", "theme" => "Serviços Públicos", "role" => "Organizador", "function" => "registro de protocolos e atendimentos"},
    {"n" => 6023, "repo" => "ara6023", "theme" => "Serviços Públicos", "role" => "Cronista", "function" => "diário de prazos de documentos e contas"},
    {"n" => 6024, "repo" => "ara6024", "theme" => "Serviços Públicos", "role" => "Guia", "function" => "guia de onde resolver cada serviço na cidade"},
    {"n" => 6025, "repo" => "ara6025", "theme" => "Serviços Públicos", "role" => "Curador", "function" => "organizador de senhas e comprovantes locais"},
    {"n" => 6026, "repo" => "ara6026", "theme" => "Moradia e Condomínio", "role" => "Planejador", "function" => "planejador de manutenção do apartamento e da casa"},
    {"n" => 6027, "repo" => "ara6027", "theme" => "Moradia e Condomínio", "role" => "Organizador", "function" => "registro de contas e taxas da moradia"},
    {"n" => 6028, "repo" => "ara6028", "theme" => "Moradia e Condomínio", "role" => "Cronista", "function" => "diário de obras e reparos em casa"},
    {"n" => 6029, "repo" => "ara6029", "theme" => "Moradia e Condomínio", "role" => "Guia", "function" => "guia de convivência e regras do condomínio"},
    {"n" => 6030, "repo" => "ara6030", "theme" => "Moradia e Condomínio", "role" => "Curador", "function" => "organizador de chaves, portaria e encomendas"},
    {"n" => 6031, "repo" => "ara6031", "theme" => "Comércio Local", "role" => "Planejador", "function" => "mapa de comércios e serviços do bairro"},
    {"n" => 6032, "repo" => "ara6032", "theme" => "Comércio Local", "role" => "Organizador", "function" => "registro de preços do comércio local"},
    {"n" => 6033, "repo" => "ara6033", "theme" => "Comércio Local", "role" => "Cronista", "function" => "diário de compras no bairro"},
    {"n" => 6034, "repo" => "ara6034", "theme" => "Comércio Local", "role" => "Guia", "function" => "guia de pequenos negócios e artesãos locais"},
    {"n" => 6035, "repo" => "ara6035", "theme" => "Comércio Local", "role" => "Curador", "function" => "coleção de cartões e contatos de serviços"},
    {"n" => 6036, "repo" => "ara6036", "theme" => "Cultura na Cidade", "role" => "Planejador", "function" => "agenda cultural da cidade por semana"},
    {"n" => 6037, "repo" => "ara6037", "theme" => "Cultura na Cidade", "role" => "Organizador", "function" => "planejador de museus, teatros e exposições"},
    {"n" => 6038, "repo" => "ara6038", "theme" => "Cultura na Cidade", "role" => "Cronista", "function" => "diário de eventos culturais assistidos"},
    {"n" => 6039, "repo" => "ara6039", "theme" => "Cultura na Cidade", "role" => "Guia", "function" => "guia de centros culturais e bibliotecas públicas"},
    {"n" => 6040, "repo" => "ara6040", "theme" => "Cultura na Cidade", "role" => "Curador", "function" => "registro de ingressos gratuitos e meia entrada"},
    {"n" => 6041, "repo" => "ara6041", "theme" => "Esporte Urbano", "role" => "Planejador", "function" => "mapa de quadras, pistas e academias ao ar livre"},
    {"n" => 6042, "repo" => "ara6042", "theme" => "Esporte Urbano", "role" => "Organizador", "function" => "planejador de corrida e caminhada pela cidade"},
    {"n" => 6043, "repo" => "ara6043", "theme" => "Esporte Urbano", "role" => "Cronista", "function" => "diário de treinos em espaços públicos"},
    {"n" => 6044, "repo" => "ara6044", "theme" => "Esporte Urbano", "role" => "Guia", "function" => "guia de grupos de esporte do bairro"},
    {"n" => 6045, "repo" => "ara6045", "theme" => "Esporte Urbano", "role" => "Curador", "function" => "organizador de pelada e jogos na quadra"},
    {"n" => 6046, "repo" => "ara6046", "theme" => "Segurança e Iluminação", "role" => "Planejador", "function" => "registro de pontos escuros e postes apagados"},
    {"n" => 6047, "repo" => "ara6047", "theme" => "Segurança e Iluminação", "role" => "Organizador", "function" => "mapa de rotas bem iluminadas à noite"},
    {"n" => 6048, "repo" => "ara6048", "theme" => "Segurança e Iluminação", "role" => "Cronista", "function" => "diário de ocorrências e pedidos à prefeitura"},
    {"n" => 6049, "repo" => "ara6049", "theme" => "Segurança e Iluminação", "role" => "Guia", "function" => "guia de telefones úteis e emergência da cidade"},
    {"n" => 6050, "repo" => "ara6050", "theme" => "Segurança e Iluminação", "role" => "Curador", "function" => "organizador de rede de vizinhos atentos"},
    {"n" => 6051, "repo" => "ara6051", "theme" => "Limpeza e Coleta", "role" => "Planejador", "function" => "calendário de coleta de lixo e reciclagem do bairro"},
    {"n" => 6052, "repo" => "ara6052", "theme" => "Limpeza e Coleta", "role" => "Organizador", "function" => "registro de descarte de entulho e volumosos"},
    {"n" => 6053, "repo" => "ara6053", "theme" => "Limpeza e Coleta", "role" => "Cronista", "function" => "diário de reciclagem doméstica"},
    {"n" => 6054, "repo" => "ara6054", "theme" => "Limpeza e Coleta", "role" => "Guia", "function" => "guia de ecopontos e coleta seletiva"},
    {"n" => 6055, "repo" => "ara6055", "theme" => "Limpeza e Coleta", "role" => "Curador", "function" => "organizador de mutirão de limpeza da rua"},
    {"n" => 6056, "repo" => "ara6056", "theme" => "Árvores e Verde Urbano", "role" => "Planejador", "function" => "mapa de árvores da rua e da praça"},
    {"n" => 6057, "repo" => "ara6057", "theme" => "Árvores e Verde Urbano", "role" => "Organizador", "function" => "registro de poda, plantio e quedas de árvore"},
    {"n" => 6058, "repo" => "ara6058", "theme" => "Árvores e Verde Urbano", "role" => "Cronista", "function" => "diário de floração das árvores do bairro"},
    {"n" => 6059, "repo" => "ara6059", "theme" => "Árvores e Verde Urbano", "role" => "Guia", "function" => "guia de espécies de arborização urbana"},
    {"n" => 6060, "repo" => "ara6060", "theme" => "Árvores e Verde Urbano", "role" => "Curador", "function" => "coleção de sementes e mudas para a calçada"},
    {"n" => 6061, "repo" => "ara6061", "theme" => "Água e Enchentes Urbanas", "role" => "Planejador", "function" => "registro de pontos de alagamento conhecidos"},
    {"n" => 6062, "repo" => "ara6062", "theme" => "Água e Enchentes Urbanas", "role" => "Organizador", "function" => "mapa de córregos e bocas de lobo do bairro"},
    {"n" => 6063, "repo" => "ara6063", "theme" => "Água e Enchentes Urbanas", "role" => "Cronista", "function" => "diário de chuvas fortes e transtornos"},
    {"n" => 6064, "repo" => "ara6064", "theme" => "Água e Enchentes Urbanas", "role" => "Guia", "function" => "guia educativo de prevenção em enchente urbana"},
    {"n" => 6065, "repo" => "ara6065", "theme" => "Água e Enchentes Urbanas", "role" => "Curador", "function" => "organizador de kit de emergência doméstica"},
    {"n" => 6066, "repo" => "ara6066", "theme" => "Escolas e Cursos do Bairro", "role" => "Planejador", "function" => "agenda de escolas, cursos e oficinas do bairro"},
    {"n" => 6067, "repo" => "ara6067", "theme" => "Escolas e Cursos do Bairro", "role" => "Organizador", "function" => "registro de matrículas e prazos escolares"},
    {"n" => 6068, "repo" => "ara6068", "theme" => "Escolas e Cursos do Bairro", "role" => "Cronista", "function" => "diário de atividades e reuniões da escola"},
    {"n" => 6069, "repo" => "ara6069", "theme" => "Escolas e Cursos do Bairro", "role" => "Guia", "function" => "guia de bibliotecas e salas de estudo públicas"},
    {"n" => 6070, "repo" => "ara6070", "theme" => "Escolas e Cursos do Bairro", "role" => "Curador", "function" => "organizador de transporte escolar e rotas"},
    {"n" => 6071, "repo" => "ara6071", "theme" => "Saúde no Bairro", "role" => "Planejador", "function" => "mapa de postos de saúde, farmácias e hospitais"},
    {"n" => 6072, "repo" => "ara6072", "theme" => "Saúde no Bairro", "role" => "Organizador", "function" => "registro de consultas e exames agendados"},
    {"n" => 6073, "repo" => "ara6073", "theme" => "Saúde no Bairro", "role" => "Cronista", "function" => "diário de campanhas de vacinação e prevenção"},
    {"n" => 6074, "repo" => "ara6074", "theme" => "Saúde no Bairro", "role" => "Guia", "function" => "guia de serviços de saúde pública da cidade"},
    {"n" => 6075, "repo" => "ara6075", "theme" => "Saúde no Bairro", "role" => "Curador", "function" => "organizador de receitas e retornos médicos"},
    {"n" => 6076, "repo" => "ara6076", "theme" => "Trabalho e Renda na Cidade", "role" => "Planejador", "function" => "mapa de oportunidades e feiras de trabalho"},
    {"n" => 6077, "repo" => "ara6077", "theme" => "Trabalho e Renda na Cidade", "role" => "Organizador", "function" => "registro de currículos entregues e entrevistas"},
    {"n" => 6078, "repo" => "ara6078", "theme" => "Trabalho e Renda na Cidade", "role" => "Cronista", "function" => "diário de bicos e trabalhos por dia"},
    {"n" => 6079, "repo" => "ara6079", "theme" => "Trabalho e Renda na Cidade", "role" => "Guia", "function" => "guia de cursos gratuitos de qualificação"},
    {"n" => 6080, "repo" => "ara6080", "theme" => "Trabalho e Renda na Cidade", "role" => "Curador", "function" => "calculadora de renda e gastos do mês urbano"},
    {"n" => 6081, "repo" => "ara6081", "theme" => "História e Patrimônio Urbano", "role" => "Planejador", "function" => "roteiro de prédios históricos da cidade"},
    {"n" => 6082, "repo" => "ara6082", "theme" => "História e Patrimônio Urbano", "role" => "Organizador", "function" => "registro de monumentos e placas históricas"},
    {"n" => 6083, "repo" => "ara6083", "theme" => "História e Patrimônio Urbano", "role" => "Cronista", "function" => "diário de passeios pelo centro histórico"},
    {"n" => 6084, "repo" => "ara6084", "theme" => "História e Patrimônio Urbano", "role" => "Guia", "function" => "guia de estilos arquitetônicos das ruas"},
    {"n" => 6085, "repo" => "ara6085", "theme" => "História e Patrimônio Urbano", "role" => "Curador", "function" => "coleção de cartões postais e mapas antigos"},
    {"n" => 6086, "repo" => "ara6086", "theme" => "Festas e Tradições do Bairro", "role" => "Planejador", "function" => "calendário de festas de rua e do bairro"},
    {"n" => 6087, "repo" => "ara6087", "theme" => "Festas e Tradições do Bairro", "role" => "Organizador", "function" => "planejador de festa junina da rua"},
    {"n" => 6088, "repo" => "ara6088", "theme" => "Festas e Tradições do Bairro", "role" => "Cronista", "function" => "diário de festas e quermesses frequentadas"},
    {"n" => 6089, "repo" => "ara6089", "theme" => "Festas e Tradições do Bairro", "role" => "Guia", "function" => "guia de blocos, procissões e tradições locais"},
    {"n" => 6090, "repo" => "ara6090", "theme" => "Festas e Tradições do Bairro", "role" => "Curador", "function" => "organizador de barraca e mutirão da festa"},
    {"n" => 6091, "repo" => "ara6091", "theme" => "Mobilidade a Pé e de Bicicleta", "role" => "Planejador", "function" => "mapa de calçadas, ciclovias e travessias"},
    {"n" => 6092, "repo" => "ara6092", "theme" => "Mobilidade a Pé e de Bicicleta", "role" => "Organizador", "function" => "planejador de trajeto a pé pelo bairro"},
    {"n" => 6093, "repo" => "ara6093", "theme" => "Mobilidade a Pé e de Bicicleta", "role" => "Cronista", "function" => "diário de pedaladas e caminhadas urbanas"},
    {"n" => 6094, "repo" => "ara6094", "theme" => "Mobilidade a Pé e de Bicicleta", "role" => "Guia", "function" => "guia de segurança para pedestre e ciclista"},
    {"n" => 6095, "repo" => "ara6095", "theme" => "Mobilidade a Pé e de Bicicleta", "role" => "Curador", "function" => "registro de bicicletários e oficinas de bike"},
    {"n" => 6096, "repo" => "ara6096", "theme" => "Vida Urbana", "role" => "Planejador", "function" => "planejador da semana na cidade"},
    {"n" => 6097, "repo" => "ara6097", "theme" => "Vida Urbana", "role" => "Organizador", "function" => "lista de pendências e recados do bairro"},
    {"n" => 6098, "repo" => "ara6098", "theme" => "Vida Urbana", "role" => "Cronista", "function" => "diário da vida urbana por estação"},
  ]

  # Pure core. a = planned total, b = already done, c = pace per period,
  # d = periods left, variant = pace factor index (0..4).
  # Returns [remaining, needed per period, projected total, progress %].
  def self.calculate(a : Float64, b : Float64, c : Float64, d : Float64, variant : Int32 = 1) : Array(Float64)
    raise ArgumentError.new("inputs must be >= 0") if [a, b, c, d].any? { |x| x < 0 }
    raise ArgumentError.new("variant must be 0..4") unless (0..4).includes?(variant)
    f = VARIANT_FACTORS[variant]
    remaining = [a - b, 0.0].max
    projected = b + c * f * d
    projected = [projected, a].min if a > 0
    [remaining, d > 0 ? remaining / d : 0.0, projected, a > 0 ? b / a * 100.0 : 0.0]
  end

  def self.demo : Array(Float64)
    calculate(DEFAULTS[0], DEFAULTS[1], DEFAULTS[2], DEFAULTS[3], 1)
  end

  def self.result_json(values : Array(Float64)) : String
    JSON.build do |json|
      json.object do
        json.field "agent", "ara6099"
        json.field "name", NAME_EN
        json.field "inputs", DEFAULTS
        json.field "result", values.map { |v| v.round(2) }
      end
    end
  end

  # Deterministic SVG bar chart of the projected total across the 5 paces.
  def self.grafico_svg : String
    values = (0..4).map { |v| calculate(DEFAULTS[0], DEFAULTS[1], DEFAULTS[2], DEFAULTS[3], v)[2] }
    max = values.max
    max = 1.0 if max <= 0
    bars = String.build do |io|
      values.each_with_index do |v, i|
        h = (v / max * 180).round(1)
        x = 60 + i * 110
        io << %(<rect x="#{x}" y="#{220 - h}" width="70" height="#{h}" rx="8" fill="#38bdf8"/>)
        io << %(<text x="#{x + 35}" y="245" fill="#e8edf2" font-size="15" text-anchor="middle">#{v.round(2)}</text>)
      end
    end
    <<-SVG
    <svg xmlns="http://www.w3.org/2000/svg" viewBox="0 0 640 270" width="640" height="270">
    <rect width="640" height="270" fill="#0b0f14"/>
    <text x="60" y="36" fill="#f4f6f8" font-size="20" font-family="sans-serif">ARA 6099 - projected total by pace</text>
    #{bars}</svg>
    SVG
  end

  PAGE = <<-'HTML'
<!DOCTYPE html>
<html lang="en"><head><meta charset="utf-8"><meta name="viewport" content="width=device-width,initial-scale=1">
<title>Urban Atlas · ARA 6099</title><style>
:root{--acc:#38bdf8;--bg:#0b0f14;--card:rgba(255,255,255,.055);--line:rgba(255,255,255,.14);--txt:#f4f6f8;--mut:#a7b3c0}
*{box-sizing:border-box}body{margin:0;font-family:system-ui,-apple-system,'Segoe UI',sans-serif;background:radial-gradient(900px 500px at 85% -10%,#38bdf833,transparent),var(--bg);color:var(--txt);padding:22px}
.wrap{max-width:1120px;margin:0 auto}header,.panel,.hero,.notes{background:var(--card);border:1px solid var(--line);border-radius:26px;padding:24px;backdrop-filter:blur(10px)}
h1{margin:.2em 0;font-size:clamp(26px,4.5vw,44px);line-height:1.05}.tag{color:var(--mut);max-width:62ch}.pill{display:inline-block;border:1px solid var(--acc);color:var(--acc);border-radius:999px;padding:4px 12px;font-size:13px;font-weight:700;letter-spacing:.06em}
.langs{display:flex;gap:8px;flex-wrap:wrap;margin-top:14px}.langs button{background:transparent;color:var(--txt);border:1px solid var(--line);border-radius:999px;padding:7px 16px;cursor:pointer;font-weight:700}.langs button.on{background:var(--acc);color:#10131a;border-color:var(--acc)}
label{display:block;margin:14px 0;color:var(--mut);font-size:14px}input,select{width:100%;margin-top:6px;background:rgba(0,0,0,.35);border:1px solid var(--line);border-radius:14px;color:var(--txt);padding:12px;font-size:17px}
.big{font-size:clamp(44px,8vw,76px);font-weight:850;color:var(--acc);line-height:1}.stats{display:grid;gap:14px;margin-top:16px}.stat{background:rgba(0,0,0,.28);border:1px solid var(--line);border-radius:20px;padding:16px}.stat span{color:var(--mut);font-size:13px;display:block;min-height:2.4em}.stat strong{font-size:28px}
.bar{height:8px;background:rgba(255,255,255,.1);border-radius:99px;margin-top:10px;overflow:hidden}.bar i{display:block;height:100%;background:linear-gradient(90deg,var(--acc),#fff8);width:40%;transition:width .35s}
.notes li{margin:9px 0;color:var(--mut)}footer{color:var(--mut);text-align:center;padding:20px;font-size:14px}.motif{float:right;opacity:.95}
.wrap{max-width:1180px}header,.panel,.notes{margin-top:18px}body{background-image:linear-gradient(rgba(255,255,255,.045) 1px,transparent 1px),linear-gradient(90deg,rgba(255,255,255,.045) 1px,transparent 1px);background-size:44px 44px}.cards{display:grid;grid-template-columns:repeat(auto-fill,minmax(240px,1fr));gap:14px;margin-top:16px}.card{background:rgba(0,0,0,.3);border:1px solid var(--line);border-radius:18px;padding:16px}.card a{color:var(--acc);font-weight:800;text-decoration:none}.card p{color:var(--mut);margin:.4em 0}.tagchip{display:inline-block;border:1px solid var(--line);border-radius:999px;padding:2px 10px;font-size:12px;color:var(--mut);margin-right:6px}.filters{display:grid;grid-template-columns:2fr 1fr 1fr;gap:12px}@media(max-width:820px){.filters{grid-template-columns:1fr}}
:focus-visible{outline:3px solid var(--acc);outline-offset:3px;border-radius:6px}
.skip{position:absolute;left:-9999px;top:0;background:var(--acc);color:#10131a;padding:12px 20px;border-radius:0 0 14px 0;font-weight:800;z-index:9}
.skip:focus{left:0}
@media (prefers-reduced-motion:reduce){*{transition:none!important;animation:none!important}}
</style></head><body><a class="skip" href="#tool" data-i18n="skip"></a><div class="wrap">
<header><div class="motif"><svg viewBox="0 0 120 120" width="110" height="110" role="img" aria-label="Urban Atlas motif"><path d="M16 104 V40 h28 v64 M44 104 V20 h32 v84 M76 104 V52 h28 v52" fill="none" stroke="#38bdf8" stroke-width="5" stroke-linejoin="round"/><path d="M24 56 h8 M24 72 h8 M56 36 h8 M56 52 h8 M56 68 h8 M86 68 h8 M86 84 h8" stroke="#38bdf8" stroke-width="5" stroke-linecap="round"/><circle cx="92" cy="24" r="9" fill="none" stroke="#38bdf8" stroke-width="5"/><circle cx="92" cy="24" r="3" fill="#38bdf8"/></svg></div><span class="pill">ARA 6099 · CRYSTAL</span>
<h1 data-i18n="name"></h1><p class="tag" data-i18n="tag"></p>
<div class="langs"><button data-lang="en">EN</button><button data-lang="pt">PT</button><button data-lang="es">ES</button></div></header>
<main id="tool" style="display:contents"><section class="panel" aria-label="inputs"><label><span data-i18n="variant"></span><select id="variant"><option value="0" data-i18n="var0"></option><option value="1" data-i18n="var1"></option><option value="2" data-i18n="var2"></option><option value="3" data-i18n="var3"></option><option value="4" data-i18n="var4"></option></select></label><label><span data-i18n="in0"></span><input id="in0" type="number" step="any" min="0" value="98.0"></label><label><span data-i18n="in1"></span><input id="in1" type="number" step="any" min="0" value="98.0"></label><label><span data-i18n="in2"></span><input id="in2" type="number" step="any" min="0" value="1.0"></label><label><span data-i18n="in3"></span><input id="in3" type="number" step="any" min="0" value="1.0"></label></section>
<section class="hero"><span class="pill" data-i18n="result"></span><div class="big" id="big" aria-live="polite">–</div>
<div class="stats"><div class="stat"><span data-i18n="out0"></span><strong id="out0">–</strong><div class="bar"><i id="bar0"></i></div></div><div class="stat"><span data-i18n="out1"></span><strong id="out1">–</strong><div class="bar"><i id="bar1"></i></div></div><div class="stat"><span data-i18n="out2"></span><strong id="out2">–</strong><div class="bar"><i id="bar2"></i></div></div><div class="stat"><span data-i18n="out3"></span><strong id="out3">–</strong><div class="bar"><i id="bar3"></i></div></div></div></section>
<section class="panel" aria-label="catalog"><div class="filters">
<label><span data-i18n="search"></span><input id="q" type="search" placeholder="ara60.. / feira / bike"></label>
<label><span data-i18n="theme"></span><select id="theme"></select></label>
<label><span data-i18n="role"></span><select id="role"></select></label></div>
<p class="tag" id="counts" aria-live="polite"></p><div class="cards" id="cards"></div></section>
<section class="notes"><h2 data-i18n="notes"></h2><ul><li data-i18n="note0"></li><li data-i18n="note1"></li><li data-i18n="note2"></li><li data-i18n="note3"></li></ul>
<p class="tag" data-i18n="a11y"></p><p class="tag"><strong data-i18n="limits"></strong></p><p><button type="button" id="expbtn" data-i18n="exp"></button> <label style="display:inline-block"><span data-i18n="imp"></span> <input type="file" id="impfile" accept="application/json" style="width:auto"></label></p><p class="tag"><span data-i18n="local"></span> · <span data-i18n="api"></span>: <code>/api/health</code> <code>/api/demo</code> <code>POST /api/calculate</code></p></section>
</main></div><footer>ARA 6099 · Urban Atlas · 127.0.0.1:60990</footer>
<script>
var I18N={"en": {"tag": "Trilingual catalog of the 60xx Neighborhood, City & Urban Life family agents (ara6001–ara6098), with search and theme/role filters", "name": "Urban Atlas", "limits": "Educational, local-first tool: no accounts, no tracking, nothing leaves this device; no data about neighbors or your home is sent anywhere. It does not replace a qualified professional or emergency services and gives no personalized health or safety recommendation. Health and emergencies are educational only: in an emergency, call the emergency services.", "local": "Local-first · no account · neighbor and home data never leave this device", "a11y": "This page is an example: measured accent contrast 9.0:1 on the background, full keyboard navigation, visible focus, alt text and reduced-motion support.", "calc": "Calculate", "variant": "Pace / variant", "result": "Result", "notes": "City notes", "exp": "Export my data (JSON)", "imp": "Import data (JSON)", "skip": "Skip to the tool", "api": "API on this port", "in0": "Agents in the 60xx family", "out0": "Still to catalogue", "note0": "Ninety-eight small tools, one neighborhood at a time: search by street-level words or filter by theme and role to find the agent for the job.", "in1": "Agents catalogued", "out1": "Needed per week", "note1": "Planner, Organizer, Chronicler, Guide, Curator: the five roles repeat across twenty city themes, so the map is easy to learn and hard to get lost in.", "in2": "New agents per week", "out2": "Projected catalogued", "note2": "Every agent is local-first Crystal with the same trilingual promise: English by default, Portuguese and Spanish one tap away, nothing phoning home.", "in3": "Weeks", "out3": "Catalogue coverage (%)", "note3": "Everything stays on this device: export a local JSON backup you control; the catalog itself works fully offline.", "var0": "Gentle pace", "var1": "Base pace", "var2": "Focused pace", "var3": "Intensive pace", "var4": "Light week pace"}, "pt": {"tag": "Catálogo trilíngue dos agentes da família 60xx Bairro, Cidade & Vida Urbana (ara6001–ara6098), com busca e filtros por tema e papel", "name": "Atlas Urbano", "limits": "Ferramenta educativa e local: sem contas, sem rastreamento, nada sai deste aparelho e nenhum dado de vizinhos ou da sua casa é enviado a lugar nenhum. Não substitui profissional habilitado nem serviços de emergência e não dá recomendação personalizada de saúde ou segurança. Saúde e emergência são só educativos: em emergência, ligue para os serviços de emergência.", "local": "Local e privado · sem conta · dados de vizinhos e da casa nunca saem deste aparelho", "a11y": "Esta página é exemplo: contraste medido do destaque de 9.0:1 sobre o fundo, navegação completa por teclado, foco visível, textos alternativos e suporte a movimento reduzido.", "calc": "Calcular", "variant": "Ritmo / variante", "result": "Resultado", "notes": "Notas da cidade", "exp": "Exportar meus dados (JSON)", "imp": "Importar dados (JSON)", "skip": "Pular para a ferramenta", "api": "API nesta porta", "in0": "Agentes na família 60xx", "out0": "Falta catalogar", "note0": "Noventa e oito ferramentas pequenas, um bairro de cada vez: busque por palavras do dia a dia ou filtre por tema e papel para achar o agente certo.", "in1": "Agentes catalogados", "out1": "Necessário por semana", "note1": "Planejador, Organizador, Cronista, Guia, Curador: os cinco papéis se repetem em vinte temas da cidade, então o mapa é fácil de aprender e difícil de se perder.", "in2": "Novos agentes por semana", "out2": "Projeção de catalogados", "note2": "Cada agente é Crystal local com a mesma promessa trilíngue: inglês por padrão, português e espanhol a um toque, nada ligando para casa.", "in3": "Semanas", "out3": "Cobertura do catálogo (%)", "note3": "Tudo fica neste aparelho: exporte um backup JSON local sob seu controle; o próprio catálogo funciona totalmente offline.", "var0": "Ritmo gentil", "var1": "Ritmo base", "var2": "Ritmo focado", "var3": "Ritmo intensivo", "var4": "Ritmo de semana leve"}, "es": {"tag": "Catálogo trilingüe de los agentes de la familia 60xx Barrio, Ciudad y Vida Urbana (ara6001–ara6098), con búsqueda y filtros por tema y rol", "name": "Atlas Urbano", "limits": "Herramienta educativa y local: sin cuentas, sin rastreo, nada sale de este dispositivo y ningún dato de vecinos o de tu casa se envía a ningún lugar. No reemplaza a un profesional calificado ni a los servicios de emergencia y no da recomendación personalizada de salud o seguridad. Salud y emergencia son solo educativos: en una emergencia, llama a los servicios de emergencia.", "local": "Local y privado · sin cuenta · los datos de vecinos y de la casa nunca salen de este dispositivo", "a11y": "Esta página es un ejemplo: contraste medido del acento de 9.0:1 sobre el fondo, navegación completa por teclado, foco visible, textos alternativos y soporte de movimiento reducido.", "calc": "Calcular", "variant": "Ritmo / variante", "result": "Resultado", "notes": "Notas de la ciudad", "exp": "Exportar mis datos (JSON)", "imp": "Importar datos (JSON)", "skip": "Saltar a la herramienta", "api": "API en este puerto", "in0": "Agentes en la familia 60xx", "out0": "Falta catalogar", "note0": "Noventa y ocho herramientas pequeñas, un barrio a la vez: busca por palabras cotidianas o filtra por tema y rol para encontrar el agente adecuado.", "in1": "Agentes catalogados", "out1": "Necesario por semana", "note1": "Planificador, Organizador, Cronista, Guía, Curador: los cinco roles se repiten en veinte temas de la ciudad, así el mapa es fácil de aprender y difícil perderse.", "in2": "Nuevos agentes por semana", "out2": "Proyección de catalogados", "note2": "Cada agente es Crystal local con la misma promesa trilingüe: inglés por defecto, portugués y español a un toque, nada llamando a casa.", "in3": "Semanas", "out3": "Cobertura del catálogo (%)", "note3": "Todo queda en este dispositivo: exporta una copia JSON local bajo tu control; el propio catálogo funciona totalmente sin conexión.", "var0": "Ritmo amable", "var1": "Ritmo base", "var2": "Ritmo enfocado", "var3": "Ritmo intensivo", "var4": "Ritmo de semana ligera"}};
var FACTORS=[0.85,1.0,1.2,1.45,0.7];
function compute(a,b,c,d,f){var rem=Math.max(a-b,0);return [rem,d>0?rem/d:0,a>0?Math.min(a,b+c*f*d):b+c*f*d,a>0?b/a*100:0];}
function fmt(x){return (Math.round(x*100)/100).toLocaleString(undefined,{maximumFractionDigits:2});}
function run(){var v=[0,1,2,3].map(function(j){return parseFloat(document.getElementById('in'+j).value)||0;});
var f=FACTORS[parseInt(document.getElementById('variant').value,10)];
var r=compute(v[0],v[1],v[2],v[3],f);var mx=Math.max.apply(null,r.map(Math.abs).concat([1]));
document.getElementById('big').textContent=fmt(r[0]);
r.forEach(function(x,j){document.getElementById('out'+j).textContent=fmt(x);
document.getElementById('bar'+j).style.width=Math.min(100,Math.abs(x)/mx*100)+'%';});}
function setLang(l){if(!I18N[l])l='en';document.documentElement.lang=l==='pt'?'pt-BR':l;
try{localStorage.setItem('ara6099-lang',l);}catch(e){}
document.querySelectorAll('[data-i18n]').forEach(function(el){var k=el.getAttribute('data-i18n');
if(I18N[l][k])el.textContent=I18N[l][k];});
document.querySelectorAll('[data-lang]').forEach(function(b){b.classList.toggle('on',b.getAttribute('data-lang')===l);});
if(window.onLang)window.onLang(l);}
document.querySelectorAll('[data-lang]').forEach(function(b){b.addEventListener('click',function(){setLang(b.getAttribute('data-lang'));});});
[0,1,2,3].forEach(function(j){document.getElementById('in'+j).addEventListener('input',run);});
document.getElementById('variant').addEventListener('change',run);
document.getElementById('variant').value='1';
document.getElementById('expbtn').addEventListener('click',function(){
var data={agent:'ara6099',lang:document.documentElement.lang,variant:document.getElementById('variant').value,
inputs:[0,1,2,3].map(function(j){return parseFloat(document.getElementById('in'+j).value)||0;})};
var a=document.createElement('a');a.href=URL.createObjectURL(new Blob([JSON.stringify(data,null,2)],{type:'application/json'}));
a.download='ara6099-data.json';a.click();URL.revokeObjectURL(a.href);});
document.getElementById('impfile').addEventListener('change',function(ev){
var file=ev.target.files[0];if(!file)return;var rd=new FileReader();
rd.onload=function(){try{var data=JSON.parse(rd.result);
if(data.inputs)data.inputs.forEach(function(v,j){document.getElementById('in'+j).value=v;});
if(data.variant!==undefined)document.getElementById('variant').value=data.variant;
if(data.lang)setLang(data.lang.slice(0,2));run();}catch(e){}};
rd.readAsText(file);});

var AGENTS=[
 {
  "n": 6001,
  "theme": "Meu Bairro",
  "role": "Planejador",
  "func": "mapa pessoal do bairro e pontos de referência"
 },
 {
  "n": 6002,
  "theme": "Meu Bairro",
  "role": "Organizador",
  "func": "registro de ruas, praças e serviços do bairro"
 },
 {
  "n": 6003,
  "theme": "Meu Bairro",
  "role": "Cronista",
  "func": "diário de mudanças no bairro"
 },
 {
  "n": 6004,
  "theme": "Meu Bairro",
  "role": "Guia",
  "func": "guia de história e memória do bairro"
 },
 {
  "n": 6005,
  "theme": "Meu Bairro",
  "role": "Curador",
  "func": "coleção de fotos antigas e novas do bairro"
 },
 {
  "n": 6006,
  "theme": "Transporte Urbano",
  "role": "Planejador",
  "func": "planejador de rotas de ônibus e metrô"
 },
 {
  "n": 6007,
  "theme": "Transporte Urbano",
  "role": "Organizador",
  "func": "registro de linhas e horários usados"
 },
 {
  "n": 6008,
  "theme": "Transporte Urbano",
  "role": "Cronista",
  "func": "diário de deslocamentos pela cidade"
 },
 {
  "n": 6009,
  "theme": "Transporte Urbano",
  "role": "Guia",
  "func": "guia de integração e bilhete de transporte"
 },
 {
  "n": 6010,
  "theme": "Transporte Urbano",
  "role": "Curador",
  "func": "calculadora de custo mensal de transporte"
 },
 {
  "n": 6011,
  "theme": "Feiras e Mercados da Cidade",
  "role": "Planejador",
  "func": "agenda de feiras livres por dia e bairro"
 },
 {
  "n": 6012,
  "theme": "Feiras e Mercados da Cidade",
  "role": "Organizador",
  "func": "lista de compras da feira com preços anotados"
 },
 {
  "n": 6013,
  "theme": "Feiras e Mercados da Cidade",
  "role": "Cronista",
  "func": "diário de preços da feira ao longo dos meses"
 },
 {
  "n": 6014,
  "theme": "Feiras e Mercados da Cidade",
  "role": "Guia",
  "func": "guia de mercados municipais e sacolões"
 },
 {
  "n": 6015,
  "theme": "Feiras e Mercados da Cidade",
  "role": "Curador",
  "func": "registro de feirantes e bancas favoritas"
 },
 {
  "n": 6016,
  "theme": "Praças e Parques",
  "role": "Planejador",
  "func": "mapa de praças e parques para visitar"
 },
 {
  "n": 6017,
  "theme": "Praças e Parques",
  "role": "Organizador",
  "func": "planejador de piquenique e esporte na praça"
 },
 {
  "n": 6018,
  "theme": "Praças e Parques",
  "role": "Cronista",
  "func": "diário de visitas a parques da cidade"
 },
 {
  "n": 6019,
  "theme": "Praças e Parques",
  "role": "Guia",
  "func": "guia de árvores e aves dos parques urbanos"
 },
 {
  "n": 6020,
  "theme": "Praças e Parques",
  "role": "Curador",
  "func": "organizador de mutirão de cuidado da praça"
 },
 {
  "n": 6021,
  "theme": "Serviços Públicos",
  "role": "Planejador",
  "func": "agenda de serviços públicos e repartições"
 },
 {
  "n": 6022,
  "theme": "Serviços Públicos",
  "role": "Organizador",
  "func": "registro de protocolos e atendimentos"
 },
 {
  "n": 6023,
  "theme": "Serviços Públicos",
  "role": "Cronista",
  "func": "diário de prazos de documentos e contas"
 },
 {
  "n": 6024,
  "theme": "Serviços Públicos",
  "role": "Guia",
  "func": "guia de onde resolver cada serviço na cidade"
 },
 {
  "n": 6025,
  "theme": "Serviços Públicos",
  "role": "Curador",
  "func": "organizador de senhas e comprovantes locais"
 },
 {
  "n": 6026,
  "theme": "Moradia e Condomínio",
  "role": "Planejador",
  "func": "planejador de manutenção do apartamento e da casa"
 },
 {
  "n": 6027,
  "theme": "Moradia e Condomínio",
  "role": "Organizador",
  "func": "registro de contas e taxas da moradia"
 },
 {
  "n": 6028,
  "theme": "Moradia e Condomínio",
  "role": "Cronista",
  "func": "diário de obras e reparos em casa"
 },
 {
  "n": 6029,
  "theme": "Moradia e Condomínio",
  "role": "Guia",
  "func": "guia de convivência e regras do condomínio"
 },
 {
  "n": 6030,
  "theme": "Moradia e Condomínio",
  "role": "Curador",
  "func": "organizador de chaves, portaria e encomendas"
 },
 {
  "n": 6031,
  "theme": "Comércio Local",
  "role": "Planejador",
  "func": "mapa de comércios e serviços do bairro"
 },
 {
  "n": 6032,
  "theme": "Comércio Local",
  "role": "Organizador",
  "func": "registro de preços do comércio local"
 },
 {
  "n": 6033,
  "theme": "Comércio Local",
  "role": "Cronista",
  "func": "diário de compras no bairro"
 },
 {
  "n": 6034,
  "theme": "Comércio Local",
  "role": "Guia",
  "func": "guia de pequenos negócios e artesãos locais"
 },
 {
  "n": 6035,
  "theme": "Comércio Local",
  "role": "Curador",
  "func": "coleção de cartões e contatos de serviços"
 },
 {
  "n": 6036,
  "theme": "Cultura na Cidade",
  "role": "Planejador",
  "func": "agenda cultural da cidade por semana"
 },
 {
  "n": 6037,
  "theme": "Cultura na Cidade",
  "role": "Organizador",
  "func": "planejador de museus, teatros e exposições"
 },
 {
  "n": 6038,
  "theme": "Cultura na Cidade",
  "role": "Cronista",
  "func": "diário de eventos culturais assistidos"
 },
 {
  "n": 6039,
  "theme": "Cultura na Cidade",
  "role": "Guia",
  "func": "guia de centros culturais e bibliotecas públicas"
 },
 {
  "n": 6040,
  "theme": "Cultura na Cidade",
  "role": "Curador",
  "func": "registro de ingressos gratuitos e meia entrada"
 },
 {
  "n": 6041,
  "theme": "Esporte Urbano",
  "role": "Planejador",
  "func": "mapa de quadras, pistas e academias ao ar livre"
 },
 {
  "n": 6042,
  "theme": "Esporte Urbano",
  "role": "Organizador",
  "func": "planejador de corrida e caminhada pela cidade"
 },
 {
  "n": 6043,
  "theme": "Esporte Urbano",
  "role": "Cronista",
  "func": "diário de treinos em espaços públicos"
 },
 {
  "n": 6044,
  "theme": "Esporte Urbano",
  "role": "Guia",
  "func": "guia de grupos de esporte do bairro"
 },
 {
  "n": 6045,
  "theme": "Esporte Urbano",
  "role": "Curador",
  "func": "organizador de pelada e jogos na quadra"
 },
 {
  "n": 6046,
  "theme": "Segurança e Iluminação",
  "role": "Planejador",
  "func": "registro de pontos escuros e postes apagados"
 },
 {
  "n": 6047,
  "theme": "Segurança e Iluminação",
  "role": "Organizador",
  "func": "mapa de rotas bem iluminadas à noite"
 },
 {
  "n": 6048,
  "theme": "Segurança e Iluminação",
  "role": "Cronista",
  "func": "diário de ocorrências e pedidos à prefeitura"
 },
 {
  "n": 6049,
  "theme": "Segurança e Iluminação",
  "role": "Guia",
  "func": "guia de telefones úteis e emergência da cidade"
 },
 {
  "n": 6050,
  "theme": "Segurança e Iluminação",
  "role": "Curador",
  "func": "organizador de rede de vizinhos atentos"
 },
 {
  "n": 6051,
  "theme": "Limpeza e Coleta",
  "role": "Planejador",
  "func": "calendário de coleta de lixo e reciclagem do bairro"
 },
 {
  "n": 6052,
  "theme": "Limpeza e Coleta",
  "role": "Organizador",
  "func": "registro de descarte de entulho e volumosos"
 },
 {
  "n": 6053,
  "theme": "Limpeza e Coleta",
  "role": "Cronista",
  "func": "diário de reciclagem doméstica"
 },
 {
  "n": 6054,
  "theme": "Limpeza e Coleta",
  "role": "Guia",
  "func": "guia de ecopontos e coleta seletiva"
 },
 {
  "n": 6055,
  "theme": "Limpeza e Coleta",
  "role": "Curador",
  "func": "organizador de mutirão de limpeza da rua"
 },
 {
  "n": 6056,
  "theme": "Árvores e Verde Urbano",
  "role": "Planejador",
  "func": "mapa de árvores da rua e da praça"
 },
 {
  "n": 6057,
  "theme": "Árvores e Verde Urbano",
  "role": "Organizador",
  "func": "registro de poda, plantio e quedas de árvore"
 },
 {
  "n": 6058,
  "theme": "Árvores e Verde Urbano",
  "role": "Cronista",
  "func": "diário de floração das árvores do bairro"
 },
 {
  "n": 6059,
  "theme": "Árvores e Verde Urbano",
  "role": "Guia",
  "func": "guia de espécies de arborização urbana"
 },
 {
  "n": 6060,
  "theme": "Árvores e Verde Urbano",
  "role": "Curador",
  "func": "coleção de sementes e mudas para a calçada"
 },
 {
  "n": 6061,
  "theme": "Água e Enchentes Urbanas",
  "role": "Planejador",
  "func": "registro de pontos de alagamento conhecidos"
 },
 {
  "n": 6062,
  "theme": "Água e Enchentes Urbanas",
  "role": "Organizador",
  "func": "mapa de córregos e bocas de lobo do bairro"
 },
 {
  "n": 6063,
  "theme": "Água e Enchentes Urbanas",
  "role": "Cronista",
  "func": "diário de chuvas fortes e transtornos"
 },
 {
  "n": 6064,
  "theme": "Água e Enchentes Urbanas",
  "role": "Guia",
  "func": "guia educativo de prevenção em enchente urbana"
 },
 {
  "n": 6065,
  "theme": "Água e Enchentes Urbanas",
  "role": "Curador",
  "func": "organizador de kit de emergência doméstica"
 },
 {
  "n": 6066,
  "theme": "Escolas e Cursos do Bairro",
  "role": "Planejador",
  "func": "agenda de escolas, cursos e oficinas do bairro"
 },
 {
  "n": 6067,
  "theme": "Escolas e Cursos do Bairro",
  "role": "Organizador",
  "func": "registro de matrículas e prazos escolares"
 },
 {
  "n": 6068,
  "theme": "Escolas e Cursos do Bairro",
  "role": "Cronista",
  "func": "diário de atividades e reuniões da escola"
 },
 {
  "n": 6069,
  "theme": "Escolas e Cursos do Bairro",
  "role": "Guia",
  "func": "guia de bibliotecas e salas de estudo públicas"
 },
 {
  "n": 6070,
  "theme": "Escolas e Cursos do Bairro",
  "role": "Curador",
  "func": "organizador de transporte escolar e rotas"
 },
 {
  "n": 6071,
  "theme": "Saúde no Bairro",
  "role": "Planejador",
  "func": "mapa de postos de saúde, farmácias e hospitais"
 },
 {
  "n": 6072,
  "theme": "Saúde no Bairro",
  "role": "Organizador",
  "func": "registro de consultas e exames agendados"
 },
 {
  "n": 6073,
  "theme": "Saúde no Bairro",
  "role": "Cronista",
  "func": "diário de campanhas de vacinação e prevenção"
 },
 {
  "n": 6074,
  "theme": "Saúde no Bairro",
  "role": "Guia",
  "func": "guia de serviços de saúde pública da cidade"
 },
 {
  "n": 6075,
  "theme": "Saúde no Bairro",
  "role": "Curador",
  "func": "organizador de receitas e retornos médicos"
 },
 {
  "n": 6076,
  "theme": "Trabalho e Renda na Cidade",
  "role": "Planejador",
  "func": "mapa de oportunidades e feiras de trabalho"
 },
 {
  "n": 6077,
  "theme": "Trabalho e Renda na Cidade",
  "role": "Organizador",
  "func": "registro de currículos entregues e entrevistas"
 },
 {
  "n": 6078,
  "theme": "Trabalho e Renda na Cidade",
  "role": "Cronista",
  "func": "diário de bicos e trabalhos por dia"
 },
 {
  "n": 6079,
  "theme": "Trabalho e Renda na Cidade",
  "role": "Guia",
  "func": "guia de cursos gratuitos de qualificação"
 },
 {
  "n": 6080,
  "theme": "Trabalho e Renda na Cidade",
  "role": "Curador",
  "func": "calculadora de renda e gastos do mês urbano"
 },
 {
  "n": 6081,
  "theme": "História e Patrimônio Urbano",
  "role": "Planejador",
  "func": "roteiro de prédios históricos da cidade"
 },
 {
  "n": 6082,
  "theme": "História e Patrimônio Urbano",
  "role": "Organizador",
  "func": "registro de monumentos e placas históricas"
 },
 {
  "n": 6083,
  "theme": "História e Patrimônio Urbano",
  "role": "Cronista",
  "func": "diário de passeios pelo centro histórico"
 },
 {
  "n": 6084,
  "theme": "História e Patrimônio Urbano",
  "role": "Guia",
  "func": "guia de estilos arquitetônicos das ruas"
 },
 {
  "n": 6085,
  "theme": "História e Patrimônio Urbano",
  "role": "Curador",
  "func": "coleção de cartões postais e mapas antigos"
 },
 {
  "n": 6086,
  "theme": "Festas e Tradições do Bairro",
  "role": "Planejador",
  "func": "calendário de festas de rua e do bairro"
 },
 {
  "n": 6087,
  "theme": "Festas e Tradições do Bairro",
  "role": "Organizador",
  "func": "planejador de festa junina da rua"
 },
 {
  "n": 6088,
  "theme": "Festas e Tradições do Bairro",
  "role": "Cronista",
  "func": "diário de festas e quermesses frequentadas"
 },
 {
  "n": 6089,
  "theme": "Festas e Tradições do Bairro",
  "role": "Guia",
  "func": "guia de blocos, procissões e tradições locais"
 },
 {
  "n": 6090,
  "theme": "Festas e Tradições do Bairro",
  "role": "Curador",
  "func": "organizador de barraca e mutirão da festa"
 },
 {
  "n": 6091,
  "theme": "Mobilidade a Pé e de Bicicleta",
  "role": "Planejador",
  "func": "mapa de calçadas, ciclovias e travessias"
 },
 {
  "n": 6092,
  "theme": "Mobilidade a Pé e de Bicicleta",
  "role": "Organizador",
  "func": "planejador de trajeto a pé pelo bairro"
 },
 {
  "n": 6093,
  "theme": "Mobilidade a Pé e de Bicicleta",
  "role": "Cronista",
  "func": "diário de pedaladas e caminhadas urbanas"
 },
 {
  "n": 6094,
  "theme": "Mobilidade a Pé e de Bicicleta",
  "role": "Guia",
  "func": "guia de segurança para pedestre e ciclista"
 },
 {
  "n": 6095,
  "theme": "Mobilidade a Pé e de Bicicleta",
  "role": "Curador",
  "func": "registro de bicicletários e oficinas de bike"
 },
 {
  "n": 6096,
  "theme": "Vida Urbana",
  "role": "Planejador",
  "func": "planejador da semana na cidade"
 },
 {
  "n": 6097,
  "theme": "Vida Urbana",
  "role": "Organizador",
  "func": "lista de pendências e recados do bairro"
 },
 {
  "n": 6098,
  "theme": "Vida Urbana",
  "role": "Cronista",
  "func": "diário da vida urbana por estação"
 }
];
var THEMES={"Meu Bairro": {"en": "My Neighborhood", "pt": "Meu Bairro", "es": "Mi Barrio"}, "Transporte Urbano": {"en": "Urban Transport", "pt": "Transporte Urbano", "es": "Transporte Urbano"}, "Feiras e Mercados da Cidade": {"en": "City Fairs & Markets", "pt": "Feiras e Mercados da Cidade", "es": "Ferias y Mercados de la Ciudad"}, "Praças e Parques": {"en": "Squares & Parks", "pt": "Praças e Parques", "es": "Plazas y Parques"}, "Serviços Públicos": {"en": "Public Services", "pt": "Serviços Públicos", "es": "Servicios Públicos"}, "Moradia e Condomínio": {"en": "Housing & Condominium", "pt": "Moradia e Condomínio", "es": "Vivienda y Condominio"}, "Comércio Local": {"en": "Local Commerce", "pt": "Comércio Local", "es": "Comercio Local"}, "Cultura na Cidade": {"en": "Culture in the City", "pt": "Cultura na Cidade", "es": "Cultura en la Ciudad"}, "Esporte Urbano": {"en": "Urban Sport", "pt": "Esporte Urbano", "es": "Deporte Urbano"}, "Segurança e Iluminação": {"en": "Safety & Lighting", "pt": "Segurança e Iluminação", "es": "Seguridad e Iluminación"}, "Limpeza e Coleta": {"en": "Cleaning & Collection", "pt": "Limpeza e Coleta", "es": "Limpieza y Recolección"}, "Árvores e Verde Urbano": {"en": "Trees & Urban Green", "pt": "Árvores e Verde Urbano", "es": "Árboles y Verde Urbano"}, "Água e Enchentes Urbanas": {"en": "Water & Urban Floods", "pt": "Água e Enchentes Urbanas", "es": "Agua e Inundaciones Urbanas"}, "Escolas e Cursos do Bairro": {"en": "Neighborhood Schools & Courses", "pt": "Escolas e Cursos do Bairro", "es": "Escuelas y Cursos del Barrio"}, "Saúde no Bairro": {"en": "Health in the Neighborhood", "pt": "Saúde no Bairro", "es": "Salud en el Barrio"}, "Trabalho e Renda na Cidade": {"en": "Work & Income in the City", "pt": "Trabalho e Renda na Cidade", "es": "Trabajo e Ingresos en la Ciudad"}, "História e Patrimônio Urbano": {"en": "Urban History & Heritage", "pt": "História e Patrimônio Urbano", "es": "Historia y Patrimonio Urbano"}, "Festas e Tradições do Bairro": {"en": "Neighborhood Festivals & Traditions", "pt": "Festas e Tradições do Bairro", "es": "Fiestas y Tradiciones del Barrio"}, "Mobilidade a Pé e de Bicicleta": {"en": "Walking & Cycling Mobility", "pt": "Mobilidade a Pé e de Bicicleta", "es": "Movilidad a Pie y en Bicicleta"}, "Vida Urbana": {"en": "Urban Life", "pt": "Vida Urbana", "es": "Vida Urbana"}};
var ROLES={"Planejador": {"en": "Planner", "pt": "Planejador", "es": "Planificador"}, "Organizador": {"en": "Organizer", "pt": "Organizador", "es": "Organizador"}, "Cronista": {"en": "Chronicler", "pt": "Cronista", "es": "Cronista"}, "Guia": {"en": "Guide", "pt": "Guia", "es": "Guía"}, "Curador": {"en": "Curator", "pt": "Curador", "es": "Curador"}};
var HUB_I18N={en:{search:"Search the 98 agents",theme:"Theme",role:"Role",all:"All",showing:"Showing",of:"of",agents:"agents"},
pt:{search:"Buscar nos 98 agentes",theme:"Tema",role:"Papel",all:"Todos",showing:"Mostrando",of:"de",agents:"agentes"},
es:{search:"Buscar en los 98 agentes",theme:"Tema",role:"Rol",all:"Todos",showing:"Mostrando",of:"de",agents:"agentes"}};
var curLang='en';
function fillSelect(id, labels, lang){
var sel=document.getElementById(id);var keep=sel.value;
sel.innerHTML='';
var o=document.createElement('option');o.value='';o.textContent=HUB_I18N[lang].all;sel.appendChild(o);
Object.keys(labels).forEach(function(k){var op=document.createElement('option');op.value=k;
var c=AGENTS.filter(function(a){return (id==='theme'?a.theme:a.role)===k;}).length;
op.textContent=labels[k][lang]+' ('+c+')';sel.appendChild(op);});
sel.value=keep;}
function render(){
var q=document.getElementById('q').value.toLowerCase();
var th=document.getElementById('theme').value, ro=document.getElementById('role').value;
var list=AGENTS.filter(function(a){
return (!th||a.theme===th)&&(!ro||a.role===ro)&&
(!q||('ara'+a.n).indexOf(q)>=0||a.theme.toLowerCase().indexOf(q)>=0||a.role.toLowerCase().indexOf(q)>=0||a.func.toLowerCase().indexOf(q)>=0);});
document.getElementById('counts').textContent=HUB_I18N[curLang].showing+' '+list.length+' '+HUB_I18N[curLang].of+' 98 '+HUB_I18N[curLang].agents;
document.getElementById('cards').innerHTML=list.map(function(a){
return '<article class="card"><a href="https://github.com/allyxzs/ara'+a.n+'">ara'+a.n+'</a>'+
'<p>'+a.func+'</p><span class="tagchip">'+THEMES[a.theme][curLang]+'</span>'+
'<span class="tagchip">'+ROLES[a.role][curLang]+'</span></article>';}).join('');}
window.onLang=function(l){curLang=l;
['search','theme','role'].forEach(function(k){
var el=document.querySelector('[data-i18n="'+k+'"]');if(el)el.textContent=HUB_I18N[l][k];});
fillSelect('theme',THEMES,l);fillSelect('role',ROLES,l);render();};
document.getElementById('q').addEventListener('input',render);
document.getElementById('theme').addEventListener('change',render);
document.getElementById('role').addEventListener('change',render);

var saved='en';try{saved=localStorage.getItem('ara6099-lang')||'en';}catch(e){}
setLang(saved);run();
</script></body></html>
HTML

  def self.serve
    server = HTTP::Server.new do |ctx|
      case {ctx.request.method, ctx.request.path}
      when {"GET", "/"}
        ctx.response.content_type = "text/html; charset=utf-8"
        ctx.response.print PAGE
      when {"GET", "/api/health"}
        ctx.response.content_type = "application/json"
        ctx.response.print %({"ok":true,"agent":"ara6099","port":#{PORT}})
      when {"GET", "/api/demo"}
        ctx.response.content_type = "application/json"
        ctx.response.print result_json(demo)
      when {"GET", "/api/agents"}
        ctx.response.content_type = "application/json"
        ctx.response.print CATALOG.to_json
      when {"POST", "/api/calculate"}
        begin
          body = JSON.parse(ctx.request.body.not_nil!.gets_to_end)
          values = calculate(body["a"].as_f, body["b"].as_f, body["c"].as_f, body["d"].as_f,
            (body["variant"]?.try(&.as_i) || 1))
          ctx.response.content_type = "application/json"
          ctx.response.print result_json(values)
        rescue ex
          ctx.response.status_code = 400
          ctx.response.content_type = "application/json"
          ctx.response.print({"error" => ex.message}.to_json)
        end
      else
        if ["/", "/api/health", "/api/demo", "/api/calculate"].includes?(ctx.request.path)
          ctx.response.status_code = 405
          ctx.response.content_type = "application/json"
          ctx.response.print %({"error":"method not allowed"})
        else
          ctx.response.status_code = 404
          ctx.response.print "not found"
        end
      end
    end
    puts "ARA 6099 #{NAME_EN} at http://127.0.0.1:#{PORT}"
    server.bind_tcp "127.0.0.1", PORT
    server.listen
  end

  def self.main(args : Array(String))
    lang = "en"
    args = args.reject do |arg|
      if arg.starts_with?("--lang=")
        lang = arg.split("=", 2)[1]
        true
      else
        false
      end
    end
    case args[0]?
    when "demo", nil
      name = {"pt" => NAME_PT, "es" => NAME_ES}.fetch(lang, NAME_EN)
      puts name
      puts result_json(demo)
    when "calculate"
      nums = args[1, 4].map(&.to_f)
      variant = args[5]?.try(&.to_i) || 1
      puts result_json(calculate(nums[0], nums[1], nums[2], nums[3], variant))
    when "grafico"
      path = args[1]? || "assets/grafico.svg"
      File.write(path, grafico_svg)
      puts "wrote #{path}"
    when "serve"
      serve
    when "--version", "version"
      puts "ara6099 #{VERSION}"
    else
      puts "usage: ara6099 [demo|calculate A B C D [VARIANT]|grafico [PATH]|serve|--version] [--lang=en|pt|es]"
    end
  end
end

extends CanvasLayer
class_name MareAltaHUD
## Interface de alto contraste com painéis inspirados em equipamentos retrofuturistas.

const FishingState = preload("res://scripts/systems/fishing_controller.gd").State

var controller: FishingController
var world: MareAltaWorld
var capturas: int = 0
var mensagem: Label
var periodo_label: Label
var capturas_label: Label
var progress_label: Label
var progress_bar: ProgressBar
var progress_fill: StyleBoxFlat

func _ready() -> void:
    _build_brand_panel()
    _build_status_panel()
    _build_message_panel()
    _build_progress_bar()

func _build_brand_panel() -> void:
    var panel := _panel(Vector2(14, 12), Vector2(190, 48))
    var column := VBoxContainer.new()
    column.add_theme_constant_override("separation", 0)
    panel.add_child(column)

    var title := _label("MARÉ ALTA", 15, Color("d8fff7"))
    title.add_theme_color_override("font_outline_color", Color("0a293b"))
    column.add_child(title)
    var subtitle := _label("PESQUE • EXPLORE • DESACELERE", 7, Color("77cfc8"))
    column.add_child(subtitle)

func _build_status_panel() -> void:
    var panel := _panel(Vector2(484, 12), Vector2(142, 48))
    var column := VBoxContainer.new()
    column.add_theme_constant_override("separation", 2)
    panel.add_child(column)
    periodo_label = _label("LAGO // NOTURNO", 8, Color("83dfe3"))
    periodo_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
    column.add_child(periodo_label)
    capturas_label = _label("CAPTURAS  00", 10, Color("e8f7f2"))
    capturas_label.horizontal_alignment = HORIZONTAL_ALIGNMENT_RIGHT
    column.add_child(capturas_label)

func _build_message_panel() -> void:
    var panel := _panel(Vector2(130, 300), Vector2(380, 48))
    mensagem = _label("WASD / SETAS PARA CAMINHAR  •  SEGURE ESPAÇO PARA LANÇAR", 9, Color("e0f5f2"))
    mensagem.horizontal_alignment = HORIZONTAL_ALIGNMENT_CENTER
    mensagem.vertical_alignment = VERTICAL_ALIGNMENT_CENTER
    mensagem.autowrap_mode = TextServer.AUTOWRAP_WORD_SMART
    mensagem.size_flags_horizontal = Control.SIZE_EXPAND_FILL
    mensagem.size_flags_vertical = Control.SIZE_EXPAND_FILL
    panel.add_child(mensagem)

func _build_progress_bar() -> void:
    progress_label = _label("", 8, Color("93e8dc"))
    progress_label.position = Vector2(222, 270)
    progress_label.size = Vector2(196, 12)
    progress_label.visible = false
    add_child(progress_label)

    progress_bar = ProgressBar.new()
    progress_bar.position = Vector2(222, 283)
    progress_bar.size = Vector2(196, 7)
    progress_bar.min_value = 0.0
    progress_bar.max_value = 1.0
    progress_bar.step = 0.001
    progress_bar.show_percentage = false
    progress_bar.visible = false

    var background := StyleBoxFlat.new()
    background.bg_color = Color("10283a")
    background.border_color = Color("386276")
    background.set_border_width_all(1)
    progress_fill = StyleBoxFlat.new()
    progress_fill.bg_color = Color("63dbcf")
    progress_fill.set_border_width_all(0)
    progress_bar.add_theme_stylebox_override("background", background)
    progress_bar.add_theme_stylebox_override("fill", progress_fill)
    add_child(progress_bar)

func _panel(pos: Vector2, dimensions: Vector2) -> PanelContainer:
    var panel := PanelContainer.new()
    panel.position = pos
    panel.size = dimensions
    panel.mouse_filter = Control.MOUSE_FILTER_IGNORE

    var style := StyleBoxFlat.new()
    style.bg_color = Color(0.025, 0.075, 0.12, 0.88)
    style.border_color = Color("347783")
    style.set_border_width_all(1)
    style.corner_radius_top_left = 0
    style.corner_radius_top_right = 0
    style.corner_radius_bottom_left = 0
    style.corner_radius_bottom_right = 0
    style.content_margin_left = 8.0
    style.content_margin_right = 8.0
    style.content_margin_top = 5.0
    style.content_margin_bottom = 5.0
    panel.add_theme_stylebox_override("panel", style)
    add_child(panel)
    return panel

func _label(text: String, size: int, color: Color) -> Label:
    var label := Label.new()
    label.text = text
    label.add_theme_font_size_override("font_size", size)
    label.add_theme_color_override("font_color", color)
    label.add_theme_color_override("font_outline_color", Color("071725"))
    label.add_theme_constant_override("outline_size", 2)
    label.mouse_filter = Control.MOUSE_FILTER_IGNORE
    return label

func on_state_changed(state: int) -> void:
    if state == FishingState.CAUGHT:
        capturas += 1

func _process(_delta: float) -> void:
    if controller == null:
        return

    capturas_label.text = "CAPTURAS  %02d" % capturas
    if world != null:
        periodo_label.text = "LAGO // %s" % ("NOTURNO" if world.current_period == "night" else "DIURNO")

    progress_label.visible = false
    progress_bar.visible = false
    var texto := ""

    match controller.state:
        FishingState.IDLE:
            if controller.carregando:
                texto = "AJUSTE A FORÇA E SOLTE PARA LANÇAR"
                _show_progress("FORÇA", controller.forca, Color("f1d27c"))
            else:
                texto = "WASD / SETAS PARA CAMINHAR  •  SEGURE ESPAÇO PARA LANÇAR"
        FishingState.CASTING:
            texto = "LANÇANDO A LINHA..."
        FishingState.WAITING_BITE:
            texto = "AGUARDE A MORDIDA. A ÁGUA ESCONDE SURPRESAS."
        FishingState.BITE:
            texto = "MORDEU! PRESSIONE ESPAÇO OU CLIQUE AGORA!"
        FishingState.HOOKED:
            texto = "FISGADO! PREPARE-SE PARA RECOLHER."
        FishingState.REELING:
            texto = "SEGURE PARA RECOLHER • SOLTE PARA ALIVIAR A LINHA"
            if controller.arrancando:
                texto = "O PEIXE ESTÁ PUXANDO! ALIVIE A TENSÃO."
            _show_progress("TENSÃO DA LINHA", controller.tensao, Color("e17c82").lerp(Color("76e4d0"), 1.0 - controller.tensao))
        FishingState.CAUGHT:
            texto = "%s  //  %s\n%.2f KG  •  VALOR $%d  •  PRESSIONE PARA PESCAR NOVAMENTE" % [controller.fish.nome.to_upper(), controller.fish.raridade.to_upper(), controller.peso, controller.valor()]
        FishingState.ESCAPED:
            texto = "%s\nPRESSIONE PARA TENTAR NOVAMENTE" % controller.motivo.to_upper()

    mensagem.text = texto

func _show_progress(title: String, value: float, color: Color) -> void:
    progress_label.text = title
    progress_label.visible = true
    progress_bar.visible = true
    progress_bar.value = value
    progress_fill.bg_color = color

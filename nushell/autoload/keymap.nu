# -----------
# Nushell
# -----------

$env.config.keybindings = [
    {
        name: "ide_completion_menu"
        modifier: Control
        keycode: "char_e"
        mode: [
            emacs
            helix_insert
            helix_normal
            helix_select
            vi_insert
            vi_normal
            vi_visual
        ]
        event: {
            until: [
                {send: Menu, name: ide_completion_menu}
                {send: MenuNext}
                {edit: Complete}
            ]
        }
    }
    {
        name: "completion_previous"
        modifier: Control
        keycode: "char_u"
        mode: [
            emacs
            helix_insert
            helix_normal
            helix_select
            vi_insert
            vi_normal
            vi_visual
        ]
        event: {send: MenuPrevious}
    }
    {
        name: "completion_cancel"
        modifier: Control
        keycode: "char_k"
        mode: [
            emacs
            helix_insert
            helix_normal
            helix_select
            vi_insert
            vi_normal
            vi_visual
        ]
        event: {send: MenuCancel}
    }
    {
        name: "history_menu"
        modifier: Control
        keycode: "char_r"
        mode: [
            emacs
            helix_insert
            helix_normal
            helix_select
            vi_insert
            vi_normal
            vi_visual
        ]
        event: {send: Menu, name: history_menu}
    }
    {
        name: "undo"
        modifier: Control
        keycode: "char_z"
        mode: [
            emacs
            helix_insert
            helix_normal
            helix_select
            vi_insert
            vi_normal
            vi_visual
        ]
        event: {edit: Undo}
    }
    {
        name: "redo"
        modifier: Control_Shift
        keycode: "char_z"
        mode: [
            emacs
            helix_insert
            helix_normal
            helix_select
            vi_insert
            vi_normal
            vi_visual
        ]
        event: {edit: Redo}
    }
    {
        name: "help_menu"
        modifier: None
        keycode: "F1"
        mode: [
            emacs
            helix_insert
            helix_normal
            helix_select
            vi_insert
            vi_normal
            vi_visual
        ]
        event: {send: Menu, name: help_menu}
    }
]

# -----------
# Control
# -----------

$env.config.keybindings ++= [
    {
        name: "disable_control_o"
        modifier: Control
        keycode: "char_o"
        mode: [emacs, helix_insert, helix_normal, vi_insert, vi_normal]
        event: null
    }
    {
        name: "control_v"
        modifier: Control
        keycode: "char_v"
        mode: [emacs, helix_insert, helix_normal, vi_insert, vi_normal]
        event: {send: OpenEditor}
    }
]

# -----------
# Navigation
# -----------

$env.config.keybindings ++= [
    {
        name: "disable_control_p"
        modifier: Control
        keycode: "char_p"
        mode: [emacs, helix_insert, helix_normal, vi_insert, vi_normal]
        event: null
    }
    {
        name: "control_h"
        modifier: Control
        keycode: "char_h"
        mode: [emacs, helix_insert, helix_normal, vi_insert, vi_normal]
        event: {
            until: [
                {send: MenuUp}
                {send: Up}
            ]
        }
    }
    {
        name: "control_b"
        modifier: Control
        keycode: "char_b"
        mode: [emacs, helix_insert, helix_normal, vi_insert, vi_normal]
        event: {
            until: [
                {send: MenuDown}
                {send: Down}
            ]
        }
    }
    {
        name: "control_n"
        modifier: Control
        keycode: "char_n"
        mode: [emacs, helix_insert, helix_normal, vi_insert]
        event: {edit: MoveToLineStart}
    }
    {
        name: "control_i"
        modifier: Control
        keycode: "char_i"
        mode: [emacs, helix_insert, helix_normal, vi_insert]
        event: {
            until: [
                {send: HistoryHintComplete}
                {edit: MoveToLineEnd}
            ]
        }
    }
]

# -----------
# Editing
# -----------

$env.config.keybindings ++= [
    {
        name: "disable_control_j"
        modifier: Control
        keycode: "char_j"
        mode: [emacs, vi_insert, helix_insert]
        event: null
    }
]

# -----------
# Selection
# -----------

$env.config.keybindings ++= [
    {
        name: "disable_control_shift_a"
        modifier: Control_Shift
        keycode: "char_a"
        mode: [emacs, helix_insert, helix_normal, vi_insert, vi_normal]
        event: null
    }
    {
        name: "control_a"
        modifier: Control
        keycode: "char_a"
        mode: [emacs, helix_insert, helix_normal, vi_insert, vi_normal]
        event: {edit: SelectAll}
    }
]

# -----------
# Vi Normal
# -----------

$env.config.keybindings ++= [
    {
        name: "vi_normal_n"
        modifier: None
        keycode: "char_n"
        mode: vi_normal
        event: {
            until: [
                {send: MenuLeft}
                {edit: MoveLeft}
            ]
        }
    }
    {
        name: "vi_normal_i"
        modifier: None
        keycode: "char_i"
        mode: vi_normal
        event: {
            until: [
                {send: HistoryHintComplete}
                {send: MenuRight}
                {edit: MoveRight}
            ]
        }
    }
    {
        name: "disable_vi_normal_j"
        modifier: None
        keycode: "char_j"
        mode: vi_normal
        event: {send: None}
    }
    {
        name: "vi_normal_e"
        modifier: None
        keycode: "char_e"
        mode: vi_normal
        event: {
            until: [
                {send: MenuDown}
                {send: Down}
            ]
        }
    }
    {
        name: "vi_normal_u"
        modifier: None
        keycode: "char_u"
        mode: vi_normal
        event: {
            until: [
                {send: MenuUp}
                {send: Up}
            ]
        }
    }
    {
        name: "vi_normal_h"
        modifier: None
        keycode: "char_h"
        mode: vi_normal
        event: {
            edit: Move
            motion: word
            word_kind: word
            edge: end
            direction: forward
        }
    }
    {
        name: "disable_vi_normal_E"
        modifier: Shift
        keycode: "char_e"
        mode: vi_normal
        event: {send: None}
    }
    {
        name: "vi_normal_H"
        modifier: Shift
        keycode: "char_h"
        mode: vi_normal
        event: {
            edit: Move
            motion: word
            word_kind: longword
            edge: end
            direction: forward
        }
    }
    {
        name: "vi_normal_N"
        modifier: Shift
        keycode: "char_n"
        mode: vi_normal
        event: {edit: MoveToLineStart}
    }
    {
        name: "vi_normal_I"
        modifier: Shift
        keycode: "char_i"
        mode: vi_normal
        event: {edit: MoveToLineEnd}
    }
]

# Normal mode commands

$env.config.keybindings ++= [
    {
        name: "vi_normal_k"
        modifier: None
        keycode: "char_k"
        mode: vi_normal
        event: {send: SwitchMode, mode: vi_insert}
    }
    {
        name: "vi_normal_control_n"
        modifier: Control
        keycode: "char_n"
        mode: vi_normal
        event: [
            {edit: MoveToLineStart}
            {send: SwitchMode, mode: vi_insert}
        ]
    }
    {
        name: "disable_vi_normal_A"
        modifier: Shift
        keycode: "char_a"
        mode: vi_normal
        event: {send: None}
    }
    {
        name: "vi_normal_control_i"
        modifier: Control
        keycode: "char_i"
        mode: vi_normal
        event: [
            {edit: MoveToLineEnd}
            {send: SwitchMode, mode: vi_insert}
            {edit: MoveRight}
        ]
    }
    {
        name: "vi_normal_l"
        modifier: None
        keycode: "char_l"
        mode: vi_normal
        event: {edit: Undo}
    }
    {
        name: "vi_normal_L"
        modifier: Shift
        keycode: "char_l"
        mode: vi_normal
        event: {edit: Redo}
    }
    {
        name: "disable_vi_normal_question"
        modifier: None
        keycode: "char_?"
        mode: vi_normal
        event: {send: None}
    }
]

# -----------
# Vi Visual
# -----------

$env.config.keybindings ++= [
    {
        name: "vi_visual_n"
        modifier: None
        keycode: "char_n"
        mode: vi_visual
        event: {edit: MoveLeft, select: true}
    }
    {
        name: "disable_vi_visual_l"
        modifier: None
        keycode: "char_l"
        mode: vi_visual
        event: {send: None}
    }
    {
        name: "vi_visual_i"
        modifier: None
        keycode: "char_i"
        mode: vi_visual
        event: {edit: MoveRight, select: true}
    }
    {
        name: "disable_vi_visual_j"
        modifier: None
        keycode: "char_j"
        mode: vi_visual
        event: {send: None}
    }
    {
        name: "vi_visual_e"
        modifier: None
        keycode: "char_e"
        mode: vi_visual
        event: {edit: MoveLineDown, select: true}
    }
    {
        name: "vi_visual_k"
        modifier: None
        keycode: "char_k"
        mode: vi_visual
        event: {send: None}
    }
    {
        name: "vi_visual_u"
        modifier: None
        keycode: "char_u"
        mode: vi_visual
        event: {edit: MoveLineUp, select: true}
    }
    {
        name: "vi_visual_h"
        modifier: None
        keycode: "char_h"
        mode: vi_visual
        event: {edit: MoveWordRightEnd, select: true}
    }
    {
        name: "vi_visual_E"
        modifier: Shift
        keycode: "char_e"
        mode: vi_visual
        event: {send: None}
    }
    {
        name: "vi_visual_H"
        modifier: Shift
        keycode: "char_h"
        mode: vi_visual
        event: {edit: MoveBigWordRightEnd, select: true}
    }
    {
        name: "vi_visual_N"
        modifier: Shift
        keycode: "char_n"
        mode: vi_visual
        event: {edit: MoveToLineStart, select: true}
    }
    {
        name: "vi_visual_I"
        modifier: Shift
        keycode: "char_i"
        mode: vi_visual
        event: {edit: MoveToLineEnd, select: true}
    }
]

# Visual mode commands

$env.config.keybindings ++= [
    {
        name: "disable_vi_visual_a"
        modifier: None
        keycode: "char_a"
        mode: vi_visual
        event: {send: None}
    }
    {
        name: "vi_visual_control_n"
        modifier: Control
        keycode: "char_n"
        mode: vi_visual
        event: [
            {edit: MoveToLineStart}
            {send: SwitchMode, mode: vi_insert}
        ]
    }
    {
        name: "disable_vi_visual_A"
        modifier: Shift
        keycode: "char_a"
        mode: vi_visual
        event: {send: None}
    }
    {
        name: "vi_visual_control_i"
        modifier: Control
        keycode: "char_i"
        mode: vi_visual
        event: [
            {edit: MoveToLineEnd}
            {send: SwitchMode, mode: vi_insert}
            {edit: MoveRight}
        ]
    }
    {
        name: "disable_vi_visual_o"
        modifier: None
        keycode: "char_o"
        mode: vi_visual
        event: {send: None}
    }
    {
        name: "disable_vi_visual_O"
        modifier: Shift
        keycode: "char_o"
        mode: vi_visual
        event: {send: None}
    }
    {
        name: "disable_vi_visual_p"
        modifier: None
        keycode: "char_p"
        mode: vi_visual
        event: {send: None}
    }
    {
        name: "disable_vi_visual_P"
        modifier: Shift
        keycode: "char_p"
        mode: vi_visual
        event: {send: None}
    }
    {
        name: "disable_vi_visual_question"
        modifier: None
        keycode: "char_?"
        mode: vi_visual
        event: {send: None}
    }
    {
        name: "disable_vi_visual_U"
        modifier: Shift
        keycode: "char_u"
        mode: vi_visual
        event: {send: None}
    }
]

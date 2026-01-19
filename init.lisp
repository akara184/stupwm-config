;; -*-lisp-*-
;; ========================================
;; StumpWM Configuration - Ether
;; ========================================
;; Tema: Everforest Dark

(in-package :stumpwm)


;; ========================================
;; DEBUG & LOGGING
;; ========================================
;; Habilita debug level 1 e redireciona saída para arquivo
(setf *debug-level* 1)
(redirect-all-output (data-dir-file "debug-output" "txt"))


;; ========================================
;; WALLPAPER
;; ========================================
;; Define o wallpaper inicial do sistema
(run-shell-command "setwallpaper ~/Pictures/wallpapers/lily2.jpeg")


;; ========================================
;; PREFIX KEY CONFIGURATION
;; ========================================
;; Muda a tecla prefixo padrão (C-t) para a tecla Super/Windows
;; Processo: Clear mod4 → Bind Super para F20 → Define F20 como prefixo

;; Limpa a configuração da tecla Super (mod4)
(run-shell-command "xmodmap -e 'clear mod4'" t)

;; Mapeia a tecla Super (keycode 133) para F20
(run-shell-command "xmodmap -e \'keycode 133 = F20\'" t)

;; Define F20 como tecla prefixo do StumpWM
(set-prefix-key (kbd "F20"))

;; ========================================
;; KEYBINDINGS
;; ========================================
;; Todos os atalhos usam Super (prefixo) + tecla
;; Exemplo: Super+Return abre terminal

;; Terminal
(define-key *root-map* (kbd "Return") "exec kitty")

;; Gerenciamento de janelas
(define-key *root-map* (kbd "h") "hsplit")        ; Split horizontal
(define-key *root-map* (kbd "v") "vsplit")        ; Split vertical
(define-key *root-map* (kbd "TAB") "fother")      ; Alterna entre frames
(define-key *root-map* (kbd "o") "only")          ; Fecha outros frames
(define-key *root-map* (kbd "w") "windowlist")    ; Lista de janelas

;; Sistema
(define-key *root-map* (kbd "!") "restart-hard")  ; Reinicia StumpWM
(define-key *root-map* (kbd "g") "toggle-gaps")   ; Liga/desliga gaps

;; Utilitários
(define-key *root-map* (kbd "dead_grave") "exec")           ; Prompt de comando
(define-key *root-map* (kbd "SunPrint_Screen") "exec flameshot gui")  ; Screenshot

;; ========================================
;; FONTS - TTF Support
;; ========================================
;; Carrega suporte para fontes TrueType via clx-truetype

;; Carrega biblioteca de fontes TTF
(ql:quickload "clx-truetype")
(load-module "ttf-fonts")
(xft:cache-fonts)

;; Define fonte padrão: JetBrains Mono 12pt com antialiasing
(set-font (make-instance 'xft:font
                         :family "JetBrains Mono"
                         :subfamily "Regular"
                         :size 13
                         :antialias t))

;; ========================================
;; WINDOW BEHAVIOR
;; ========================================
;; Configurações de comportamento de janelas e mensagens

;; Posicionamento de janelas de mensagem e input
(setf *message-window-gravity* :center    ; Mensagens no centro
      *input-window-gravity* :center)     ; Input no centro

;; Padding das janelas de mensagem
(setf *message-window-padding* 10         ; Padding horizontal
      *message-window-y-padding* 10)      ; Padding vertical

;; Largura das bordas das janelas
(setf *normal-border-width* 10            ; Bordas de janelas normais
      *transient-border-width* 10)        ; Bordas de janelas transientes

;; Política de foco do mouse
(setf *mouse-focus-policy* :click)        ; Foco apenas ao clicar

;; Timeout das mensagens do sistema (em segundos)
(setf *timeout-wait* 5)

;; Incremento ao redimensionar janelas (em pixels)
(setf *resize-increment* 25)

;; Formato de exibição das janelas
(setf *window-format* "%n%s%m%20t")       ; número + status + marcadores + título

;; ========================================
;; COLOR SCHEME - Everforest Dark
;; ========================================
;; Paleta de cores baseada no tema Everforest
;; Cores principais
(set-fg-color "#D3C6AA")                  ; Foreground: bege suave
(set-bg-color "#1E2326")                  ; Background: cinza escuro

;; Cores das bordas
(set-border-color "#425047")              ; Borda padrão: verde escuro
(set-focus-color "#425047")               ; Borda da janela focada
(set-float-focus-color "#425047")         ; Borda de janelas flutuantes focadas

;; ========================================
;; USELESS GAPS
;; ========================================
;; Adiciona espaçamento entre janelas (gaps)

;; ;; Carrega o módulo swm-gaps
;; (load-module "swm-gaps")

;; ;; Nota: Gaps desativados por padrão
;; ;; Para ativar automaticamente, descomente as linhas abaixo:
;; ;; (if (not swm-gaps:*gaps-on*)
;; ;;   (swm-gaps:toggle-gaps))

;; ;; ========================================
;; ;; MODE-LINE CONFIGURATION
;; ;; ========================================
;; ;; Configuração da barra de status (modeline)

;; Cores do modeline
(setf *mode-line-background-color* "#1E2326")   ; Fundo escuro
(setf *mode-line-foreground-color* "#D3C6AA")   ; Texto bege
(setf *mode-line-border-color* "#475258")

;; Padding do modeline
(setf *mode-line-pad-x* 8)                ; Padding horizontal
(setf *mode-line-pad-y* 4)                ; Padding vertical

;; Atualização do modeline (em segundos)
(setf *mode-line-timeout* 1)

;; Formato do modeline
;; Layout: Ether │ [Título da Janela] ················ │ [Data/Hora]
(setf *screen-mode-line-format*
      (list
       "%n"          ; Nome do sistema/hostname
       ;; "^[^B^7*%h^]"          ; Nome do sistema/hostname
       "^7│"            ; Separador (branco)
       "%W"             ; Título da janela atual
       "^>"             ; Alinhamento à direita
       "%P"             ; Audio
       "^7│^* "         ; Separador (branco) + reset de cor
       "%d"             ; Data e hora
       "%T"
       ))

;; Códigos de formatação disponíveis:
;; %n  = Número do workspace/grupo
;; %W  = Título da janela atual
;; %w  = Lista de todas as janelas
;; %d  = Data e hora
;; %g  = Nome do grupo atual
;; %h  = Hostname
;; ^>  = Alinha o resto à direita
;; ^7  = Cor branca
;; ^*  = Volta para cor padrão

;; Ativa o modeline na tela e head atual
(stumpwm:toggle-mode-line (stumpwm:current-screen)
                          (stumpwm:current-head))


;; atualiza a cada 1 segundo (padrão é 60)
(setf stumpwm:*mode-line-timeout* 1)

;; ========================================
;; Adicionais
;; ========================================
(load-module "pamixer")
(define-key *root-map* (kbd "XF86AudioRaiseVolume") "pamixer-volume-up")
(define-key *root-map* (kbd "XF86AudioLowerVolume") "pamixer-volume-down")
(define-key *root-map* (kbd "XF86AudioPlay") "pamixer-toggle-mute")
(setq pamixer:*step* 10)
(setq pamixer:*modeline-fmt* "%v")
(load-module "hostname")
(load-module "stumptray")
(stumptray::stumptray)
(setf *time-modeline-string* "%a %d/%m %H:%M")  ; 14:30 21/10



;; ========================================
;; STARTUP MESSAGE
;; ========================================
;; Mensagem exibida ao iniciar o StumpWM
(setf *startup-message* "Welcome to Ether (^-^)")


;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;;
;;bagulho doido


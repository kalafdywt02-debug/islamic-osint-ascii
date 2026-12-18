#!/data/data/com.termux/files/usr/bin/bash
# =====================================================
#  ISLAMIC OSINT - Termux Banner (نسخه ASCII / single file)
# =====================================================
#  پیش‌نیازها:
#    - اپ Termux (ترجیحاً نسخه F-Droid) + اینترنت
#    - ترمینال با رنگ 24 بیتی (Termux دارد؛ برای این نسخه ضروری نیست)
#    - بسته figlet (خود اسکریپت نصب می‌کند؛ lolcat لازم نیست)
#
#  نصب:    bash islamic-osint-ascii.sh
#  حذف:    bash islamic-osint-ascii.sh --uninstall
#  تست:    bash ~/.islamic-osint/banner.sh
#
#  لوگو خودکار با اندازه صفحه تنظیم می‌شود (۵ اندازه جاسازی شده).
#
#  دانلود و نصب مستقیم از گیت‌هاب (USERNAME/REPO را عوض کن):
#    pkg install -y curl
#    curl -fsSL https://raw.githubusercontent.com/USERNAME/REPO/main/islamic-osint-ascii.sh | bash
# =====================================================

DEST="$HOME/.islamic-osint"
RC="$HOME/.bashrc"

remove_block() { sed -i '/# >>> ISLAMIC-OSINT >>>/,/# <<< ISLAMIC-OSINT <<</d' "$RC" 2>/dev/null; }

if [ "$1" = "--uninstall" ]; then
  remove_block
  rm -rf "$DEST"
  echo "حذف شد. برای برگشت به بنر قبلی، # رو از اول خط bash ~/banner.sh توی ~/.bashrc بردار."
  exit 0
fi

echo "[1/4] نصب پیش‌نیازها (figlet)..."
pkg install -y figlet || { echo "نصب figlet ناموفق بود. اینترنت رو چک کن."; exit 1; }

echo "[2/4] ساخت فایل‌ها..."
mkdir -p "$DEST"
rm -f "$DEST"/banner_*.ans

# لوگو در ۵ اندازه (آرت متنی)
cat > "$DEST/banner_40.ans" << 'IMG'
                                     -:
                                   -
                   -*=
               :- -  -=*%#
         :=-:   -=*%%#=-
            :+*+++%@=
        =*%%-++==*@%
    =*%%%@: -@@++@=
 +###+- ##    @@%%
 #+==         @@@%
  *%@@*       @@%*
   -*@@@#-    **##
      =#%@%-  @@@%
        =*@@@++@@%
          -#@@@*+*
         -**+#@@@*:
        +#%%+  +%%@#:
          +#*:+%%##-
            -###+
              -
IMG
cat > "$DEST/banner_50.ans" << 'IMG'
                                               ::
                                           =+=-

                       +=%=:     :::
                  :-= :   :+*#@%-
            =-+:-    --#%@@#=-
           ::   =--+++#@@=
            :=#:%-+*+-=@@#
         +#@@#+ *===-#@@+
    :=#@@%%@*   @@@++@#
 -+##%#*  %@-    *@@%@-
 *##=:           *@@@@-
 =-=#@*-         +@@@@=
  -*%@@@%=       +@%++
     +%@@@@+     -+#%@-
       =*%%%@*   +@@@@-
         -*#%@@#--@@@@-
            +%@@@%=+%@-
             :*@@@@@+=
            *%#=+%@@@@+
          +##%%+  -#%@@@*:
            +#%%= -#%#%%+
              =:-#%%##=
               :*##*-

IMG
cat > "$DEST/banner_60.ans" << 'IMG'
                                                         :
                                                    =+++=
                                                 :
                             :==+           :
                           +#=*=     -=:=-
                      --+      -=*#%@%*
               -:*--      =+##@@@#+-
             ===   :-- +++*%@@+
                 - *-%:#+*-*@@%
             -+#@@-#-#:#+ +@@@=
         -+%@@@#=  +*++--%@@*
     -+#@@@##@@:   %@@@-=@@-
 :=*###%%+  #@%     :@@@%%#
 +###*=:    --       @@@@@#
 +*=:=*-             @@@@@%
   +%%@@%=           @@@@@#
   :+%%@@@@*:        @#+===
      =%@%@@@#-      +*%@@#
        -*#%%%@%-    @@@@@#
           +#%%@@%+  %@@@@#
             =*%@@@@*-+@@@#
               =#@@@@@#-=%*
                -=%@@@@@%=
              +%%#=-*@@@@@%=
            +##%%%*   =#%@@@%=
             -+####=   *%#%%%#=
               -*#*-:*@%%###-
                  :*#####+
                   -*##=

IMG
cat > "$DEST/banner_70.ans" << 'IMG'

                                                              -+**+
                                                            =+-
                                                     ::::
                                  +#@=+         --::
                               +#*:=      =+*=:+
                         :=-*       -=*#%@@@*=
                   -*-+:    : ==**#@@@@#*-
               ==#+    -:: ++-==@@@#=
                      =+:@ %=**+@@@*
                  -*%-*#:@ %++ =@@@@
             :-*%@@@%:=* * %+ *@@@#
         :-*%@@@@@=   +#%#%::%@@%-
      =*%@@@@#*@@*    #@@@@:-%@*
  -+#####%%=  *@@=      +@@%#%@:
 =*###**+     *+=       +@@@@@@-
 =##*=:-                +@@@@@@-
 -=  +%@@+              +@@@@@@-
   +%%%@@@@#-           +@@@@%*
     =#%%@@@@%+         +#+=-=*:
       -#@%%@@@%+       :+#@@%@-
         -**#%%%%@*     +@@@@@@:
            =*#%%@@@#-  =@@@@@@:
              -*#%@@@@%= *@@@@@:
                :*%@@@@@@+:+%@@
                   *%@@@@@@*:=#
                  -=-*@@@@@@@#:
                =%%%%+:=#@@@@@@#-
              =#%%%%%*-  :*%%@@@@#-
               =*#####-    *%#%%%%%*
                 -*#%%#: +%%%##%%+
                   -=  +%%%####=
                     -##*###*-
                       =*#+:

IMG
cat > "$DEST/banner_80.ans" << 'IMG'

                                                                        -+*#+:
                                                                     ##*=:
                                                                ---:
                                         - +              :---:
                                     =-#@@+-         -=--
                                   =#*=       -=+#%#  =
                             :+-*        -=*#%@@@@#+
                      -+:*-       =++#*#@@@@@#*=
                 --#%=:-       ===- =@@@@*=-
                 :       -+:++ @-*%%@@@@=
                      :+:=@ #* @+*= -@@@@=
                   +*%@@-=@ #* @+  +@@@@#
               +*@@@@@#*  +--- *+ #@@@%=
          :+*@@@@@@@*    *@@@@@::@@@@+
       =*%@@@@@**@@@     +@@@@@ :#@%:
   -+#####%%#-  *@@%       -@@@%##@#
 -*####*##-     %#*-        @@@@@@@#
 -####*=                    @@@@@%@#
 :#*=  +%*                  @@@@@@@#
    =#%%@@@#-               @@@@@@@%
    +#%%%@@@@@+             @@@@#+=:
      =#%%@@@@@@#-          #+--=*%#
        :*%@%%%@@@#-        +#@@@%@#
           +#*#%%%%@%=      @@@@@@@#
             =+#%%%@@@%+    @@@@@@@#
               -*###@@@@@*  *@@@@@@#
                  =*%@@@@@@#- *@@@@*
                    =%%@@@@@@%= +%@*
                      =%@@@@@@@@+ -=
                    -*+-=#@@@@@@@@*
                  =%%%%%*::*%@@@@@@@*:
                =#%%%%%%#=   =#%%@@@@@*-
                 +**####*:     *%%%%%@%%*
                   =*##%%%+  -#%%###%%#=
                     =*#*: -#@%%%####=
                         =##%#####*:
                         +#*####+
                           =**=

IMG

# اسکریپت بنر
cat > "$DEST/banner.sh" << 'BANNER'
#!/data/data/com.termux/files/usr/bin/bash
# ISLAMIC OSINT - Termux banner
DIR="$HOME/.islamic-osint"

rainbow() {
  local p=(196 202 208 214 220 226 190 154 118 82 46 47 48 49 50 51 45 39 33 63 99 135 171 201 207)
  local n=${#p[@]} off=$((RANDOM % ${#p[@]})) row=0 line out i
  while IFS= read -r line; do
    out=""
    for ((i=0; i<${#line}; i++)); do
      out+=$'\e[38;5;'"${p[$(( (off + i/2 + row) % n ))]}"'m'"${line:i:1}"
    done
    printf '%s\e[0m\n' "$out"
    row=$((row+1))
  done
}

# بزرگ‌ترین اندازه‌ای که توی عرض و ارتفاع صفحه جا بشه
cols=$(tput cols 2>/dev/null || echo 60)
lines=$(tput lines 2>/dev/null || echo 40)
pick=""
for w in 40 50 60 70 80; do
  [ "$w" -le "$cols" ] && [ $((w/2 + 9)) -le "$lines" ] && pick=$w
done
[ -z "$pick" ] && pick=40

clear
[ -f "$DIR/banner_$pick.ans" ] && { printf '\e[38;5;230m'; cat "$DIR/banner_$pick.ans"; printf '\e[0m'; }
figlet -w 200 -f small "ISLAMIC OSINT" | rainbow
printf -v dash '%*s' "$((cols>60?60:cols))" ''
echo "${dash// /-}" | rainbow
echo "           Welcome back, ISLAMIC OSINT" | rainbow
echo "${dash// /-}" | rainbow
BANNER

echo "[3/4] پشتیبان از .bashrc..."
touch "$RC"
cp "$RC" "$RC.bak-islamic"
sed -i 's|^bash ~/banner.sh|#bash ~/banner.sh|' "$RC"
sed -i 's|^bash ~/banner_isl.sh|#bash ~/banner_isl.sh|' "$RC"
sed -i 's|^PROMPT_COMMAND=cyber_prompt|#PROMPT_COMMAND=cyber_prompt|' "$RC"
sed -i 's|^PROMPT_COMMAND=isl_prompt2\?$|#&|' "$RC"
remove_block

echo "[4/4] فعال‌سازی..."
cat >> "$RC" << 'EOT'
# >>> ISLAMIC-OSINT >>>
bash ~/.islamic-osint/banner.sh
colors=($(seq 9 15) $(seq 46 51) $(seq 82 87) $(seq 118 123) $(seq 154 159) $(seq 190 231))
color_index=0
islamic_prompt() {
  local c=${colors[$color_index]}
  PS1="\[\e[38;5;${c}m\]ISLAMIC OSINT \w \$ \[\e[0m\]"
  color_index=$(( (color_index + 1) % ${#colors[@]} ))
}
PROMPT_COMMAND=islamic_prompt
# <<< ISLAMIC-OSINT <<<
EOT

echo "تمام! Termux رو کامل ببند و دوباره باز کن."

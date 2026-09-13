{
  pkgs,
  homePath,
  ...
}:
pkgs.writeShellScriptBin "fuzzel-notes" ''
  DIR="${homePath}/documents/notes"
  mkdir -p "$DIR/daily" "$DIR/projects" "$DIR/reference" "$DIR/archive"

  term="''${TERMINAL:-foot}"
  command -v "$term" >/dev/null 2>&1 || term=$(command -v kitty || \
    command -v alacritty || command -v wezterm || command -v xterm)

  TODAY_NOTE="$DIR/daily/$(date +%Y-%m-%d).md"

  entries=$(find "$DIR" -type f -name "*.md" -not -path "*/archive/*" -not -path "*/.*" -printf "📝 %P\n" | sort)

  options="📅 Open Today's Note ($(date +%Y-%m-%d))\n📄 Create New Note\n🗑️ Delete Note\n$entries"

  selection=$(echo -e "$options" | fuzzel --dmenu --prompt "📝 Notes: ")

  [ -z "$selection" ] && exit

  if [[ "$selection" == 📅* ]]; then
      [ -e "$TODAY_NOTE" ] || touch "$TODAY_NOTE"
      exec "$term" -e nvim "$TODAY_NOTE"
  fi

  if [[ "$selection" == "📄 Create New Note" ]]; then
      new_name=$(printf "\u200B" | fuzzel --dmenu --prompt "📄 Note path: ")
      [ -z "$new_name" ] && exit

      # Ensure .md extension is present
      [[ "$new_name" != *.md ]] && new_name="$new_name.md"

      file="$DIR/$new_name"
      mkdir -p "$(dirname "$file")"
      [ -e "$file" ] || touch "$file"
      exec "$term" -e nvim "$file"
  fi

  if [[ "$selection" == "🗑️ Delete Note" ]]; then
      delete_target=$(find "$DIR" -type f -name "*.md" -not -path "*/.*" \
        -printf "📝 %P\n" | sort | fuzzel --dmenu --prompt "🗑️ Select note to delete: ")
      [ -z "$delete_target" ] && exit
      filename="''${delete_target#📝 }"
      rm -f "$DIR/$filename"
      exit
  fi

  filename="''${selection#📝 }"
  exec "$term" -e nvim "$DIR/$filename"
''

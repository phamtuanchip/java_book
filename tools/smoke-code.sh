#!/usr/bin/env bash
# Kiểm thử nhóm ví dụ Java SE đại diện; không ghi .class vào cây nguồn.
set -euo pipefail
root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
out="$(mktemp -d)"
trap 'rm -rf "$out"' EXIT
java_bin="${JAVA:-java}"
javac_bin="${JAVAC:-javac}"
"$java_bin" -version
version="$("$javac_bin" -version 2>&1)"
printf '%s\n' "$version"
opts=()
if [[ "$version" != 'javac 21' && "$version" != 'javac 21.'* ]]; then
  opts=(--release 21)
fi
for chapter in ch03-hello-world ch04-multi-file-project ch40-virtual-thread; do
  mkdir "$out/$chapter"
  "$javac_bin" "${opts[@]}" -encoding UTF-8 -d "$out/$chapter" "$root/code/$chapter/"*.java
done
check() {
  local chapter="$1" class="$2" expected="$3" result
  shift 3
  result="$("$java_bin" -cp "$out/$chapter" "$class" "$@")"
  if ! grep -Fq -- "$expected" <<<"$result"; then
    printf 'FAIL %s: cần thấy %s\n%s\n' "$class" "$expected" "$result" >&2
    return 1
  fi
  printf 'PASS %s (%s)\n' "$class" "$expected"
}
result="$(cd "$root/code/ch03-hello-world" && "$java_bin" HelloWorld.java)"
[[ "$result" == 'Xin chao, Java!' ]]
echo 'PASS java HelloWorld.java'
check ch03-hello-world HelloWorld 'Xin chao, Java!'
check ch03-hello-world Greeter 'Xin chao, Tuan!' Tuan
check ch03-hello-world Greeter 'Xin chao, hoc vien!'
check ch04-multi-file-project Main '4 binh phuong la 16'
check ch40-virtual-thread VirtualThreadBasicsDemo 'virtualThread.isVirtual()  = true'
check ch40-virtual-thread ScaleComparisonDemo '10000/10000 tac vu'

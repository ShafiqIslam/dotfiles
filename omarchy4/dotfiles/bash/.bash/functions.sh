function y() {
	local tmp="$(mktemp -t "yazi-cwd.XXXXXX")" cwd
	command yazi "$@" --cwd-file="$tmp"
	IFS= read -r -d '' cwd < "$tmp"
	[ -n "$cwd" ] && [ "$cwd" != "$PWD" ] && builtin cd -- "$cwd"
	rm -f -- "$tmp"
}

function xl() {
    xleak "$1" -i
}

function _xl2export() {
    local format="$1"
    local input="$2"
    local output="${3:-${input%.*}.$format}"

    if [[ -z "$input" ]]; then
        echo "Usage: xl2${format} <input.xlsx> [output.${format}]"
        return 1
    fi

    xleak "$input" --export "$format" > "$output"
}

function xl2csv() {
    _xl2export csv "$@"
}

function xl2json() {
    _xl2export json "$@"
}

function sbr() {
  ./mvnw spring-boot:run -Dspring-boot.run.arguments="$*"
}

function sbcr() {
  ./mvnw clean spring-boot:run -Dspring-boot.run.arguments="$*"
}

function sbrnt() {
  ./mvnw spring-boot:run -Dmaven.test.skip=true -Dspring-boot.run.arguments="$*"
}

function sbcrnt() {
  ./mvnw clean spring-boot:run -Dmaven.test.skip=true -Dspring-boot.run.arguments="$*"
}

# Plain make opens lazymake. With a target or flag, it is the normal make.
function make() {
  if (( $# )); then
    command make "$@"
  else
    lazymake
  fi
}

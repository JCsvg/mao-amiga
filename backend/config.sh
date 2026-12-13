# Carrega somente as chaves da aplicação, sem executar o conteúdo do arquivo.
if [[ -f config.env ]]; then
    while IFS= read -r line || [[ -n "$line" ]]; do
        line=${line%$'\r'}
        case "$line" in
            ''|'#'*) continue ;;
            DB_HOST=*|DB_PORT=*|DB_NAME=*|DB_TEST_NAME=*|DB_USER=*|DB_PASSWORD=*|SERVER_PORT=*|DDL_AUTO=*)
                key=${line%%=*}
                if [[ ! -v $key ]]; then
                    export "$key=${line#*=}"
                fi ;;
            *) echo "Linha inválida em config.env" >&2; exit 1 ;;
        esac
    done < config.env
fi

export DB_HOST=${DB_HOST:-localhost} DB_PORT=${DB_PORT:-5432}
export DB_NAME=${DB_NAME:-mao_amiga_db} DB_TEST_NAME=${DB_TEST_NAME:-mao_amiga_test_db}
export DB_USER=${DB_USER:-mao_amiga_user}
: "${DB_PASSWORD:?Defina DB_PASSWORD no ambiente ou em backend/config.env}"
for name in "$DB_NAME" "$DB_TEST_NAME" "$DB_USER"; do
    if [[ ! $name =~ ^[a-zA-Z_][a-zA-Z_0-9]{0,62}$ ]]; then
        echo "Nome de banco ou usuário inválido" >&2
        exit 1
    fi
done
if [[ $DB_NAME == "$DB_TEST_NAME" ]]; then
    echo "DB_TEST_NAME precisa ser diferente de DB_NAME" >&2
    exit 1
fi

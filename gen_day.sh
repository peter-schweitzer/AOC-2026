if (( $# == 2 )); then
  echo "expected 1 argument, got $#" >&2
  exit 1
fi

if [ -d $1 ]; then
  echo "dir '$1' already exists" >&2
  exit 1
fi

mkdir $1
cd $1

touch test.txt
touch input.txt

cp ../template.exs 1.exs
cp ../template.exs 2.exs

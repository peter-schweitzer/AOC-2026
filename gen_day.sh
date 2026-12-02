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

touch 1.exs
chmod +x 1.exs

echo -e "#!/bin/elixir\n{:ok, text} = File.read(\"test.txt\")\n# {:ok, text} = File.read(\"input.txt\")\n\n#" > 1.exs

cp 1.exs 2.exs

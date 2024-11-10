#!/usr/bin/env bash

host="https://dsci.ru/service-alert/v3/api-docs"

echo "Generating Alert API for -> $host"

curl -L $host > ./alert.json

folder="packages/alert_api"
fullDir="${PWD}/${folder}"

if [ -d "$fullDir/lib" ]; then
  echo "Remove all old generated files in $fullDir"
  rm -rf "./path/file" "$fullDir"
  mkdir "$fullDir"
elif [[ ! -d "$fullDir" ]]; then
  echo "Creating .openapi folder"
  mkdir "$fullDir"
fi

openapi-generator-cli version
openapi-generator-cli generate -i alert.json -c alert_api_config.yaml -g dart-dio -o "$folder" --skip-validate-spec  --global-property skipFormModel=false

# Delete all tests, they are empty
rm -rf "$fullDir/test"

# Delete analyzer config
rm "$fullDir/analysis_options.yaml"

# Exception for the analyzer to prevent either from highlighting their own problems
echo "analyzer:
  exclude:
    - lib/**/*.dart" >> $fullDir/analysis_options.yaml

cd "$folder" || exit

dart pub get &>/dev/null
echo "Waiting 5 seconds after lib loading"
sleep 5
dart run build_runner build -d
dart format ./**/*.dart
cd ../

echo "End of generating Alert API"

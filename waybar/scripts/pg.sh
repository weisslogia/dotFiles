status=$(systemctl is-active postgresql.service)
args=("$@")
if [[ ${args[0]} != "-u" ]]; then
  if [[ $status != "active" ]]; then
    printf '{"text":"Disconected","alt":"disconnected","class":"disabled"}'
  else
    printf '{"text":"Connected","alt":"connected","class":"enabled"}'
  fi
else
  if [[ $status == "active" ]]; then
    echo "123" | sudo -S systemctl stop postgresql.service
    printf '{"text":"Disconected","alt":"disconnected","class":"disabled"}'
  else
    echo "123" | sudo -S systemctl start postgresql.service
    echo '{"text":"Connected","alt":"connected","class":"enabled"}'
  fi
fi

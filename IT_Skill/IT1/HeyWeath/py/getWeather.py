import getPref
import requests
import sys
import json

args = sys.argv

json_open = open('pref.json', 'r')
json_load = json.load(json_open)

out = getPref.getPrefs(args[1])

if (out == "error"):
    print("郵便番号が見つかりませんでした")
else:
    id = json_load[getPref.getPrefs(args[1])]['id']
    url = "https://weather.tsukumijima.net/api/forecast/city/" + id
    response = requests.get(url)
    jsonData = response.json()
    if "雨" in jsonData['forecasts'][0]['telop']:
        anb = "なので傘あったほうがいいかもぉ〜〜"
    else:
        anb = "だから傘なくてもいいかもぉ〜〜"
    
    strings = jsonData['forecasts'][0]['date'] + " " + jsonData['title'] + "は" + jsonData['forecasts'][0]['telop'] + anb
    print(strings)
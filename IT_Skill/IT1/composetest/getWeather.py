import getPref
import requests
import json

def getWeather(zip):
    response = requests.get("http://play.cabocha.net/pref.json")
    jsonData = response.json()

    out = getPref.getPrefs(zip)

    if (out == "error"):
        print("郵便番号が見つかりませんでした")
    else:
        id = jsonData[getPref.getPrefs(zip)]['id']
        url = "https://weather.tsukumijima.net/api/forecast/city/" + id
        response = requests.get(url)
        jsonData = response.json()
        if "雨" in jsonData['forecasts'][0]['telop']:
            anb = "なので傘あったほうがいいかもぉ〜〜"
        else:
            anb = "だから傘なくてもいいかもぉ〜〜"
        
        strings = jsonData['forecasts'][0]['date'] + " " + jsonData['title'] + "は" + jsonData['forecasts'][0]['telop'] + anb
        return strings
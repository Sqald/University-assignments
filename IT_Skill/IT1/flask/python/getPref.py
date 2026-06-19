import requests

def getPrefs(zip):
    if len(zip) == 7:
        url = "https://zipcloud.ibsnet.co.jp/api/search?zipcode=" + zip
        response = requests.get(url)
        jsonData = response.json()
        if jsonData['results'] == None:
            return "error"
        return jsonData['results'][0]['address1']
    else:
        return "error"
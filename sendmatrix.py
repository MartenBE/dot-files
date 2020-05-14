#!/usr/bin/env python3

from datetime import datetime
import requests
import json
import sys
import os

if __name__ != "__main__":
    raise RuntimeError()

message = sys.stdin.read()
if not message:
    raise RuntimeError()

config_file_path = os.path.join(os.path.dirname(__file__), ".sendmatrix.conf")

with open(config_file_path) as config_file:
    config = json.load(config_file)

    homeserver = config["homeserver"]
    room = config["room"]
    access_token = config["acces_token"]

    print(f"Sending \"{message}\" to room {room}")
    print()

    url = f"https://{homeserver}/_matrix/client/r0/rooms/{room}/send/m.room.message?access_token={access_token}"
    json_data = json.dumps({
        "body": message,
        "format": "org.matrix.custom.html",
        "formatted_body": f"<pre><code>{message}</code></pre>",
        "msgtype": "m.text"
    })

    response = requests.post(url, json_data)

    print(response.status_code, response.json())
    assert response.status_code == 200

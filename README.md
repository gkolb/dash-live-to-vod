This script takes an input file and generates a 60s live dash output then it rewrite type="dynamic" -> type="static" turning it into a VOD manifest.

To run:
1. install ffmpeg

2. run the create_dash_live.sh
```bash
chmod +x create_dash_live.sh
./create_dash_live.sh
```

extra credit: host
1. install http-server
```bash
npm install -g http-server
```
2. host stream
```bash
http-server ./dash_output
```
3. load http://<your_ip>:8080/manifest.mpd in roku or [dashif reference player](http://reference.dashif.org/dash.js/latest/samples/dash-if-reference-player/index.html)

Need SSL?
1. generate ssl certs (you will need this if testing in bitmovin demo player)
```bash
openssl req -newkey rsa:2048 -nodes -keyout key.pem -x509 -days 365 -out cert.pem
```
2. host https with certs
```
http-server ./dash_output --ssl --cert cert.pem --key key.pem -c-1 --cors
```
3. load https://<your_ip>:8080/manifest.mpd in [Bitmovin Demo](https://bitmovin.com/demos/stream-test/)
import socket
from urllib import parse # for separating path and hostname
s = socket.socket(socket.AF_INET, socket.SOCK_STREAM)
link = 'www.api.goldsikka.com/api/goldatm/prices'
url = parse.urlparse(link)
s.connect((url[1], 80))
msg = "GET " + link[2] + " HTTP/1.0\r\n\r\n"
print(s)

s.sendall(msg)
s.recv(4096)
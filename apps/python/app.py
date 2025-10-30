from http.server import BaseHTTPRequestHandler, HTTPServer

class RequestHandler(BaseHTTPRequestHandler):
    def do_GET(self):
        self.send_response(200)
        self.send_header('Content-type', 'text/plain')
        self.end_headers()
        message = "Hello from Amar, running on Python port 8081 :)"
        self.wfile.write(message.encode())
    
    def log_message(self, format, *args):
        return  # Suppress default logging

if __name__ == '__main__':
    server = HTTPServer(('0.0.0.0', 8081), RequestHandler)
    print('Hello from Amar, running on Python port 8081 :)')
    server.serve_forever()

package main

import (
    "fmt"
    "net/http"
)

func handler(w http.ResponseWriter, r *http.Request) {
    fmt.Fprintf(w, "Hello from Amar, running on Go port 8082")
}

func main() {
    http.HandleFunc("/", handler)
    fmt.Println("Go server running on port 8082")
    http.ListenAndServe(":8082", nil)
}

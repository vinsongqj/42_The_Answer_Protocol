package main

import (
	"bufio"
	"fmt"
	"log"
	"net"
	"strings"
)

func main() {
	ln, err := net.Listen("tcp", ":4242")
	if err != nil {
		log.Fatal(err)
	}
	fmt.Println("listening on :4242")

	for {
		conn, err := ln.Accept()
		if err != nil {
			log.Println("accept:", err)
			continue
		}
		go handle(conn)
	}
}

const maxLine = 1024

func handle(conn net.Conn) {
	defer conn.Close()
	fmt.Fprintln(conn, "OK hello proto=1")

	sc := bufio.NewScanner(conn)
	sc.Buffer(make([]byte, maxLine), maxLine)
	for sc.Scan() {
		line := strings.TrimSuffix(sc.Text(), "\r")
		fmt.Fprintln(conn, line)
	}
	if err := sc.Err(); err != nil {
		log.Println("read:", err)
	}
}

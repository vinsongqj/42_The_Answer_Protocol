CPP		 = c++
CPPFLAGS = -std=c++17 -Wall -Wextra -Werror -g
SRC		 = src/main.cpp
NAME	 = server

all: $(NAME)

$(NAME): $(SRC)
	$(CPP) $(CPPFLAGS) $(SRC) -o $(NAME)

run-server: all
	./$(NAME)

clean:
	rm -f $(NAME)

.PHONY: all run-server clean
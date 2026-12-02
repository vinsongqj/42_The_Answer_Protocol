CXX		 = c++
CXXFLAGS = -std=c++17 -Wall -Wextra -Werror -g
SRC		 = $(wildcard src/*.cpp)
HDR		 = $(wildcard src/*.hpp)
NAME	 = server

all: $(NAME)

$(NAME): $(SRC) $(HDR)
	$(CXX) $(CXXFLAGS) $(SRC) -o $(NAME)

run-server: all
	./$(NAME)

clean:
	rm -f $(NAME)

.PHONY: all run-server clean
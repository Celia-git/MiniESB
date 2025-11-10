CXX = g++
CXXFLAGS = -std=c++11 -I/usr/include -Wall -Wextra
LDFLAGS = -L/usr/lib/x86_64-linux-gnu -L/lib/x86_64-linux-gnu -L/usr/local/lib
LIBS = -lboost_system -lzmq -pthread

TARGETS = message_queue statistics_connector monitor_connector
SOURCES = message_queue.cpp statistics_connector.cpp monitor_connector.cpp
OBJECTS = $(SOURCES:.cpp=.o)

.PHONY: all clean run killall

all: $(TARGETS)

# Compile .o files
%.o: %.cpp
	$(CXX) $(CXXFLAGS) -c $< -o $@

# Link executables: objects first, then libs
%: %.o
	$(CXX) $(CXXFLAGS) $^ -o $@ $(LDFLAGS) $(LIBS)

run: all
	@./message_queue & \
	./statistics_connector & \
	./monitor_connector &

killall:
	@pkill -f message_queue || true
	@pkill -f statistics_connector || true
	@pkill -f monitor_connector || true

clean:
	rm -f $(TARGETS) $(OBJECTS)


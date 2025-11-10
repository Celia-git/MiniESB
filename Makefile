CXX = g++
CXXFLAGS = -std=c++11 -I/usr/include -Wall -Wextra
LDFLAGS = 
LIBS = -lboost_system -lzmq -pthread

TARGETS = message_queue statistics_connector monitor_connector
SOURCES = message_queue.cpp statistics_connector.cpp monitor_connector.cpp
OBJECTS = $(SOURCES:.cpp=.o)

.PHONY: all clean run killall

all: $(TARGETS)

# Compile .o files from .cpp
%.o: %.cpp
	$(CXX) $(CXXFLAGS) -c $< -o $@

# Explicit linking for each executable - link corresponding object plus libraries
message_queue: message_queue.o
	$(CXX) $(CXXFLAGS) $^ -o $@ $(LDFLAGS) $(LIBS)

statistics_connector: statistics_connector.o
	$(CXX) $(CXXFLAGS) $^ -o $@ $(LDFLAGS) $(LIBS)

monitor_connector: monitor_connector.o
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

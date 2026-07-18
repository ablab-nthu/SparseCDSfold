CC = gcc
CXX = g++
CFLAGS = -std=c++11 -O3
CXXFLAGS = $(CFLAGS)
TARGETS = SparseCDSfold

.PHONY: all
all:
	$(CXX) $(CXXFLAGS) ./src/$(TARGETS).cpp -o $(TARGETS)

.PHONY: clean
clean:
	-rm -f $(TARGETS)

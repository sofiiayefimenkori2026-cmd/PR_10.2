CXX = clang++
CXXFLAGS = -std=c++17 -Wall -Wextra -O2

all: Lab_10_2 UnitTest_10_2

Lab_10_2: Lab_10_2.cpp
	$(CXX) $(CXXFLAGS) Lab_10_2.cpp -o $@

UnitTest_10_2: UnitTest_10_2.cpp Lab_10_2.cpp doctest.h
	$(CXX) $(CXXFLAGS) UnitTest_10_2.cpp -o $@

check: UnitTest_10_2
	./UnitTest_10_2

clean:
	rm -rf Lab_10_2 UnitTest_10_2 *.dSYM

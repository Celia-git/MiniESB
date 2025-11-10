#include <boost/process.hpp>
#include <iostream>

int main() {
    namespace bp = boost::process;
    bp::ipstream is;
    bp::child c("echo Hello, Boost.Process!", bp::std_out > is);
    std::string line;
    while (std::getline(is, line))
        std::cout << line << std::endl;
    c.wait();
    return 0;
}


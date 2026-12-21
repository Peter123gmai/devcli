#include <iostream>
#include <vector>
#include <string>
#include "libs/color.hpp"

int main(int argc, char*argv[])
{
    std::vector <std::string> argvector = {};    
    for (int i = 0; i<argc; i++) {argvector.push_back(argv[i]);}
    if (argvector.size() == 1)
    {
        std::cerr << color::RED << "ERROR:" << color::RESET;
        std::cerr << "missing argument"  << std::endl;
        return 1;
    }
    
    return 0;
}
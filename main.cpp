#include <iostream>
#include <vector>
#include <string>
#include "libs/color.hpp"

void FirstErrorCheck (const std::vector <std::string> &argvcheck)
{
    if (argvcheck.size() < 2)
    {
        // mission 1: check missing argument, example: devcli
        std::cerr << color::RED << "ERROR: " << color::RESET;
        std::cerr << "missing argument"  << std::endl;
        
    }
    else if (argvcheck[1] == "-" || argvcheck[1] == "--")
    {
        // mission 2: check for missing parameter after the minus sign, example: devcli -- 
        std::cerr << color::RED << "ERROR: " << color::RESET;
        std::cerr << "missing argument after `-` or `--`" << std::endl; 
    }
    else {return;}
    std::cerr << "If you are having trouble using devcli, type `devcli --help`"  << std::endl;
    exit(1);
}

int main(int argc, char*argv[])
{
    std::vector <std::string> argvector = {};    
    for (int i = 0; i<argc; i++) {argvector.push_back(argv[i]);}
    FirstErrorCheck(argvector);
    if (argvector[1] == "--help" ) 
    {
        std::cout << "usage: devcli  <verbs> [objects]" << std::endl;
        std::cout << "If you are not yet sure how to use devcli, please refer to our README.md" << std::endl;
        std::cout << "If you still don`t understand how to use devcli after reading the readme"<< std::endl;
        std::cout << "consider looking into other products or asking an AI." << std::endl;
        return 0;
    }
    return 0;
}
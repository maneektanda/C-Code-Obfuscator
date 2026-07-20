


#include "std_testcase.h"

#ifdef _WIN32
#include <winsock2.h>
#include <windows.h>
#include <direct.h>
#pragma comment(lib, "ws2_32") 
#define CLOSE_SOCKET closesocket
#else 
#include <sys/types.h>
#include <sys/socket.h>
#include <netinet/in.h>
#include <arpa/inet.h>
#include <unistd.h>
#define INVALID_SOCKET -1
#define SOCKET_ERROR -1
#define CLOSE_SOCKET close
#define SOCKET int
#endif

#define TCP_PORT 27015
#define IP_ADDRESS "127.0.0.1"
#define CHAR_ARRAY_SIZE (3 * sizeof(data) + 2)

#ifndef OMITBAD

void new_anonymous_identifier_0(int new_anonymous_identifier_1)
{
    {
        int new_anonymous_identifier_2;
        int new_anonymous_identifier_3[10] = { 0 };
        
        if (new_anonymous_identifier_1 >= 0)
        {
            new_anonymous_identifier_3[new_anonymous_identifier_1] = 1;
            
            for(new_anonymous_identifier_2 = 0; new_anonymous_identifier_2 < 10; new_anonymous_identifier_2++)
            {
                printIntLine(new_anonymous_identifier_3[new_anonymous_identifier_2]);
            }
        }
        else
        {
            printLine("new_anonymous_identifier_4");
        }
    }
}

#endif 

#ifndef OMITGOOD


void new_anonymous_identifier_5(int new_anonymous_identifier_1)
{
    {
        int new_anonymous_identifier_2;
        int new_anonymous_identifier_3[10] = { 0 };
        
        if (new_anonymous_identifier_1 >= 0)
        {
            new_anonymous_identifier_3[new_anonymous_identifier_1] = 1;
            
            for(new_anonymous_identifier_2 = 0; new_anonymous_identifier_2 < 10; new_anonymous_identifier_2++)
            {
                printIntLine(new_anonymous_identifier_3[new_anonymous_identifier_2]);
            }
        }
        else
        {
            printLine("new_anonymous_identifier_6");
        }
    }
}


void new_anonymous_identifier_7(int new_anonymous_identifier_1)
{
    {
        int new_anonymous_identifier_2;
        int new_anonymous_identifier_3[10] = { 0 };
        
        if (new_anonymous_identifier_1 >= 0 && new_anonymous_identifier_1 < (10))
        {
            new_anonymous_identifier_3[new_anonymous_identifier_1] = 1;
            
            for(new_anonymous_identifier_2 = 0; new_anonymous_identifier_2 < 10; new_anonymous_identifier_2++)
            {
                printIntLine(new_anonymous_identifier_3[new_anonymous_identifier_2]);
            }
        }
        else
        {
            printLine("new_anonymous_identifier_8");
        }
    }
}

#endif 
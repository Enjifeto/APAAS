#ifndef APAAS_DATABASE_H
#define APAAS_DATABASE_H

#include <string>

class Database
{
public:
    explicit Database(const std::string& connectionString);

    bool testConnection();

private:
    std::string connectionString;
};

#endif
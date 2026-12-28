#include "Database.h"
#include <iostream>
#include <exception>

Database::Database(const std::string& connectionString)
    : connectionString(connectionString)
{
}

bool Database::testConnection()
{
    try
    {
        pqxx::connection connection(connectionString);

        if (!connection.is_open())
        {
            return false;
        }

        pqxx::work transaction(connection);

        pqxx::result result = transaction.exec("SELECT 1");

        transaction.commit();

        return !result.empty() && result[0][0].as<int>() == 1;
    }
    catch (const std::exception& error)
    {
        std::cerr << "Database connection error: "
                  << error.what() << '\n';

        return false;
    }
}
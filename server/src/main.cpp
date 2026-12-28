#include <drogon/drogon.h>

#include "database/Database.h"

#include <cstdlib>
#include <iostream>
#include <string>

std::string getEnvironmentVariable(
    const char* name,
    const char* defaultValue)
{
    const char* value = std::getenv(name);

    if (value == nullptr)
    {
        return defaultValue;
    }

    return value;
}

int main()
{
    std::string host =
        getEnvironmentVariable("APAAS_DB_HOST", "localhost");

    std::string port =
        getEnvironmentVariable("APAAS_DB_PORT", "5432");

    std::string databaseName =
        getEnvironmentVariable("APAAS_DB_NAME", "apaas_db");

    std::string username =
        getEnvironmentVariable("APAAS_DB_USER", "postgres");

    std::string password =
        getEnvironmentVariable("APAAS_DB_PASSWORD", "");

    std::string connectionString =
        "host=" + host +
        " port=" + port +
        " dbname=" + databaseName +
        " user=" + username +
        " password=" + password;

    Database database(connectionString);

    if (!database.testConnection())
    {
        std::cerr << "APAAS could not connect to PostgreSQL.\n";
        return 1;
    }

    std::cout << "APAAS connected to PostgreSQL successfully.\n";

    drogon::app().registerHandler(
        "/api/v1/health",
        [](const drogon::HttpRequestPtr&,
           std::function<void(const drogon::HttpResponsePtr&)>&& callback)
        {
            Json::Value response;
            response["status"] = "healthy";
            response["application"] = "APAAS";

            auto httpResponse =
                drogon::HttpResponse::newHttpJsonResponse(response);

            callback(httpResponse);
        },
        {drogon::Get}
    );

    drogon::app().addListener("127.0.0.1", 8080);

    std::cout << "APAAS API listening on http://127.0.0.1:8080\n";

    drogon::app().run();

    return 0;
}
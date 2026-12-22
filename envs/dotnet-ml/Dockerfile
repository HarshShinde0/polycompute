FROM mcr.microsoft.com/dotnet/sdk:10.0
WORKDIR /app
RUN dotnet new console -o mlnet_app \
    && cd mlnet_app \
    && dotnet add package Microsoft.ML

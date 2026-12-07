# Stage 1: Build ASP.NET Core 8 MVC app
FROM mcr.microsoft.com/dotnet/sdk:8.0 AS build
WORKDIR /src

COPY WebTraSua/WebTraSua.csproj WebTraSua/
RUN dotnet restore WebTraSua/WebTraSua.csproj

COPY WebTraSua/ WebTraSua/
RUN dotnet publish WebTraSua/WebTraSua.csproj -c Release -o /app/publish /p:UseAppHost=false

# Stage 2: Runtime image
FROM mcr.microsoft.com/dotnet/aspnet:8.0 AS runtime
WORKDIR /app

ENV ASPNETCORE_ENVIRONMENT=Production
ENV USE_SQLITE=true
ENV PORT=8080

COPY --from=build /app/publish .

EXPOSE 8080
ENTRYPOINT ["dotnet", "WebTraSua.dll"]

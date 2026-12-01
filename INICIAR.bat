@echo off
cd /d "%~dp0backend"
if not exist .env (echo Configure o arquivo backend\.env primeiro. & pause & exit /b 1)
call npm install || goto erro
call npx prisma generate || goto erro
call npx prisma migrate dev --name init || goto erro
call npm run start:dev
:erro
pause

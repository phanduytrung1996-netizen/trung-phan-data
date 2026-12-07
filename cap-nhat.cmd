@echo off
chcp 65001 >nul
echo ============================================================
echo   TRUNG PHAN DATA — CAP NHAT PHIEN BAN MOI (KHONG MAT DU LIEU)
echo ============================================================
call npx -y wrangler d1 execute trung_phan_data_db --remote --file=./schema.sql
call npx -y wrangler deploy
echo.
echo DA CAP NHAT XONG!
pause

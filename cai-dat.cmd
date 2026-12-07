@echo off
chcp 65001 >nul
echo ============================================================
echo   TRUNG PHAN DATA v1.0.0 — CAI DAT LEN CLOUDFLARE (0 DONG)
echo ============================================================
echo.
echo [1/4] Dang dang nhap tai khoan Cloudflare cua ban...
call npx -y wrangler login
echo.
echo [2/4] Dang tao co so du lieu D1 mien phi (trung_phan_data_db)...
call npx -y wrangler d1 create trung_phan_data_db
echo.
echo LUU Y: Copy dong database_id vua hien ra dan vao file wrangler.jsonc roi bam phim bat ky de tiep tuc!
pause
echo.
echo [3/4] Dang khoi tao bang du lieu tu schema.sql...
call npx -y wrangler d1 execute trung_phan_data_db --remote --file=./schema.sql
echo.
echo [4/4] Dang dua phan mem len mang (Cloudflare Workers)...
call npx -y wrangler deploy
echo.
echo HOAN TAT! Mo duong dan *.workers.dev phia tren de su dung ngay.
pause

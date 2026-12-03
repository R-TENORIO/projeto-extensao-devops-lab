## 2026-12-03 – Uptime Kuma desatualizado
- Check: o painel avisou que a v1 (1.23.17) não recebe mais correções de segurança.
- Act: imagem trocada para a tag 2 e volume recriado (setup ainda não concluído, sem dados).

## 2026-12-03 – Monitoramento do ERP (Uptime Kuma v2)
- Do: monitor TCP em erp-db:3306, intervalo de 60 s (padrão).
- Check: ERP parado às 18:31:30; Kuma registrou "Desligado" às 18:31:36 (Connection failed); ERP religado às 18:31:48; Kuma registrou "Ligado" às 18:32:36. Tempo até detectar a queda: 6 s; até confirmar a recuperação: 48 s.
- Act: reduzir o intervalo para 20 s e configurar notificação de falha na próxima iteração.

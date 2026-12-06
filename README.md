# Sumirus

Sistema interno da Susailum: quadro de demandas, propostas, roteiro para virar empresa e caixa.
Publicado em https://susaillum.github.io/Sumirus/

- `index.html` — o app inteiro (um arquivo). Versão 3: Hoje, Quadro com arrastar e soltar, Propostas, Clientes, Agenda, Caixa, Empresa e Ajustes; salvamento automático, fila offline, automações (proposta fechada vira cliente + demanda, entrega lança no caixa, demandas recorrentes, checklist completo vai pra revisão), modelos de demanda, criação rápida por texto, busca Ctrl K, tema claro/escuro e backup.
  Versão 3.1 (movimento e gráficos): pílula deslizante no menu, troca de aba com desfoque, números que contam, cápsulas "onde o trabalho está" e donut de status no Hoje, linha do tempo (Gantt) no Quadro, saldo ao longo do tempo com previsão e gastos por categoria no Caixa, trilha das fases na Empresa, participação de cada cliente no faturamento, cronômetro de horas na lateral (com valor por hora na demanda), central de avisos, menu compacto e opção de desligar animações.
  Versão 3.2 (relatórios e notas): aba Relatórios com fechamento do mês (resultado, reserva e divisão entre sócios), relatório para o cliente, extrato do caixa e horas, tudo imprimível em PDF, com resumo pra WhatsApp, planilha e lista do que falta emitir. Aba Notas e recibos: controle de NF a emitir/emitida por entrada, dados prontos pra copiar no Emissor Nacional da NFS-e, recibo numerado com valor por extenso, ficha do cliente com tipo (PF/PJ), CPF/CNPJ e "pede nota fiscal".
- `config.js` — liga a sincronização entre os PCs (Supabase). Vazio = cada navegador guarda o seu.
- `supabase-setup.sql` — cria a tabela e a regra que só deixa os e-mails da dupla lerem e escreverem.
- `legado/` — a versão anterior do Sumirus. O app novo oferece importar as demandas antigas salvas no navegador.

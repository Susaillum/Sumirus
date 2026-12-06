# Sumirus

Sistema interno da Susailum: quadro de demandas, propostas, roteiro para virar empresa e caixa.
Publicado em https://susaillum.github.io/Sumirus/

- `index.html` — o app inteiro (um arquivo). Versão 3: Hoje, Quadro com arrastar e soltar, Propostas, Clientes, Agenda, Caixa, Empresa e Ajustes; salvamento automático, fila offline, automações (proposta fechada vira cliente + demanda, entrega lança no caixa, demandas recorrentes, checklist completo vai pra revisão), modelos de demanda, criação rápida por texto, busca Ctrl K, tema claro/escuro e backup.
  Versão 3.1 (movimento e gráficos): pílula deslizante no menu, troca de aba com desfoque, números que contam, cápsulas "onde o trabalho está" e donut de status no Hoje, linha do tempo (Gantt) no Quadro, saldo ao longo do tempo com previsão e gastos por categoria no Caixa, trilha das fases na Empresa, participação de cada cliente no faturamento, cronômetro de horas na lateral (com valor por hora na demanda), central de avisos, menu compacto e opção de desligar animações.
- `config.js` — liga a sincronização entre os PCs (Supabase). Vazio = cada navegador guarda o seu.
- `supabase-setup.sql` — cria a tabela e a regra que só deixa os e-mails da dupla lerem e escreverem.
- `legado/` — a versão anterior do Sumirus. O app novo oferece importar as demandas antigas salvas no navegador.

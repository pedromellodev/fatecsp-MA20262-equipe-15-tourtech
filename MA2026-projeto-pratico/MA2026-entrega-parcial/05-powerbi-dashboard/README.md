TourTech — Dashboard de Turismo
1. Objetivo

Dashboard desenvolvido em Power BI para análise de dados turísticos, com indicadores de visitantes, ocupação, sazonalidade, eventos e avaliações de destinos.
2. Fonte de dados

    Fonte analítica: vw_turismo_analitico

    Banco de dados: SQLite

    Integração utilizada no projeto: ODBC

3. Estrutura do relatório

    01 — Visão Geral: visão consolidada dos indicadores turísticos.

    02 — Sazonalidade e Ocupação: análise temporal e indicadores de ocupação.

    03 — Eventos e Avaliações: análise de eventos e avaliações dos destinos.

    99 — Conferência: página técnica para validação dos dados e indicadores.

4. Indicadores conferidos

    Registros: 20

    Total de visitantes: 3.520

    Total de ocupantes: 2.775

    Capacidade: 3.380

    Taxa geral de ocupação: 82,10%

    Média das notas: 4,28

    Total de avaliações: 1.254

5. Validações

    Contagem de registros confrontada com SQL.

    Totais de visitantes, ocupantes e capacidade conferidos.

    Taxa geral de ocupação calculada pela razão entre total de ocupantes e capacidade.

    Média das notas validada após conversão dos valores textuais no SQLite.

    Verificação de IDs duplicados de registros.

    Verificações de consistência de identificadores de localidades e eventos.

6. Limitações

Os resultados representam os dados disponíveis na fonte analítica. Análises de eventos não devem ser interpretadas como comprovação de causalidade.
7. Arquivos de entrega

    Dashboard Power BI (.pbix)

    Exportação em PDF

    Medidas DAX

    Código Power Query (M)

    Documentação README

8. Atualização

A atualização do dashboard depende da disponibilidade e consistência da fonte analítica e da conexão configurada no Power BI.
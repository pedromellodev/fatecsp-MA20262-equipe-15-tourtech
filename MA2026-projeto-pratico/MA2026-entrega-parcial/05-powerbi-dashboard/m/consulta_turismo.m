let
    Fonte = Odbc.Query(
        "dsn=TourTech",
        "SELECT * FROM vw_turismo_analitico"
    )
in
    Fonte
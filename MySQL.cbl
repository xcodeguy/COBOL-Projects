IDENTIFICATION DIVISION.
PROGRAM-ID. WakeNbakeDB.
ENVIRONMENT DIVISION.
CONFIGURATION SECTION.

DATA DIVISION.
WORKING-STORAGE SECTION.
01  mysql-conn.
05  mysql-host PIC X(255) VALUE 'localhost'.
05  mysql-user PIC X(255) VALUE 'root'.
05  mysql-pass PIC X(255) VALUE ''.
05  mysql-db   PIC X(255) VALUE 'WakeNbake'.
01  mysql-status.
05  mysql-error-code PIC S9(4) COMP-5.
05  mysql-error-msg PIC X(255).
01  query-string PIC X(255) VALUE 'SELECT * FROM timestamp'.
01  result-set.
05  rs-row-count PIC S9(4) COMP-5.
05  rs-column-count PIC S9(4) COMP-5.
05  rs-data OCCURS 10 TIMES INDEXED BY RS-INDEX PIC X(255).
01  i PIC S9(4) COMP-5.

PROCEDURE DIVISION.
INITIALIZE mysql-status
CALL 'MYSQL_INIT' USING BY REFERENCE mysql-conn
BY REFERENCE mysql-status
IF mysql-error-code NOT = 0
DISPLAY 'MySQL Initialization Failed: ' mysql-error-msg
STOP RUN
END-IF

CALL 'MYSQL_CONNECT' USING BY REFERENCE mysql-conn
BY REFERENCE mysql-status
IF mysql-error-code NOT = 0
DISPLAY 'MySQL Connection Failed: ' mysql-error-msg
STOP RUN
END-IF

CALL 'MYSQL_QUERY' USING BY REFERENCE mysql-conn
BY REFERENCE query-string
BY REFERENCE mysql-status
IF mysql-error-code NOT = 0
DISPLAY 'MySQL Query Failed: ' mysql-error-msg
STOP RUN
END-IF

CALL 'MYSQL_FETCH' USING BY REFERENCE mysql-conn
BY REFERENCE result-set
BY REFERENCE mysql-status
IF mysql-error-code NOT = 0
DISPLAY 'MySQL Fetch Failed: ' mysql-error-msg
STOP RUN
END-IF

MOVE rs-row-count TO i
PERFORM VARYING i FROM 1 BY 1 UNTIL i > rs-row-count
DISPLAY 'Row Data: ' rs-data(i)
END-PERFORM

CALL 'MYSQL_DISCONNECT' USING BY REFERENCE mysql-conn
BY REFERENCE mysql-status
IF mysql-error-code NOT = 0
DISPLAY 'MySQL Disconnect Failed: ' mysql-error-msg
STOP RUN
END-IF

CALL 'MYSQL_FINALIZE' USING BY REFERENCE mysql-conn
BY REFERENCE mysql-status
IF mysql-error-code NOT = 0
DISPLAY 'MySQL Finalization Failed: ' mysql-error-msg
STOP RUN
END-IF

STOP RUN.

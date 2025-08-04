       IDENTIFICATION DIVISION.
              PROGRAM-ID. DrawBox.
       
              DATA DIVISION.
              WORKING-STORAGE SECTION.
              01  WS-LINE PIC X(80) VALUE SPACES.
              01  WS-I     PIC 99    VALUE ZEROS.
              01  WS-J     PIC 99    VALUE ZEROS.
       
              PROCEDURE DIVISION.
                  PERFORM VARYING WS-I FROM 1 BY 1 UNTIL WS-I > 24
                      MOVE SPACES TO WS-LINE
                      IF WS-I = 1 OR WS-I = 24
                          MOVE '*' TO WS-LINE(1:80)
                      ELSE
                          MOVE '*' TO WS-LINE(1:1)
                          MOVE '*' TO WS-LINE(80:1)
                      END-IF
                      DISPLAY WS-LINE
                  END-PERFORM
       
                  PERFORM VARYING WS-J FROM 1 BY 1 UNTIL WS-J > 80
                      IF WS-J = 1 OR WS-J = 80
                          MOVE '*' TO WS-LINE(WS-J:1)
                      END-IF
                  END-PERFORM
       
                  DISPLAY WS-LINE.
       
                  STOP RUN.
       
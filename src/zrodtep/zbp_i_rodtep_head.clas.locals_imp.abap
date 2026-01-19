CLASS lhc_zi_rodtep_head DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      IMPORTING keys REQUEST requested_authorizations FOR zi_rodtep_head RESULT result.
    METHODS numberrange FOR DETERMINE ON SAVE
      IMPORTING keys FOR zi_rodtep_head~numberrange.
    METHODS port FOR VALIDATE ON SAVE
      IMPORTING keys FOR zi_rodtep_head~port.

ENDCLASS.

CLASS lhc_zi_rodtep_head IMPLEMENTATION.

  METHOD get_instance_authorizations.
  ENDMETHOD.

  METHOD numberrange.

    DATA : lv_no TYPE i.

    READ ENTITIES OF zi_rodtep_head IN LOCAL MODE
    ENTITY zi_rodtep_head FIELDS ( systemno )
    WITH CORRESPONDING #( keys )
    RESULT DATA(lt_onsave).

    CHECK lt_onsave IS NOT INITIAL.

    SELECT SINGLE FROM ztt_rodtep_head
    FIELDS MAX( system_no )
    INTO @DATA(lv_systemno).


    SELECT system_no
      FROM ztt_rodtep_head
      WHERE system_no IS NOT NULL
      ORDER BY CAST( system_no AS DEC( 10,0 ) ) DESCENDING
      INTO TABLE @DATA(IT_HEAD1)
      UP TO 5 ROWS.

    CLEAR lv_systemno.
    SORT IT_HEAD1 BY system_no DESCENDING.
    READ TABLE it_head1 INTO DATA(ls_data1) INDEX 1.
     IF sy-subrc = 0.
        lv_systemno = ls_data1-system_no.
     ENDIF.

    lv_no = lv_systemno.

    CLEAR : lv_systemno.
    lv_systemno = lv_no + 1.

    CONDENSE lv_systemno NO-GAPS.

    MODIFY ENTITIES OF zi_rodtep_head IN LOCAL MODE
    ENTITY zi_rodtep_head UPDATE FIELDS ( systemno ) WITH
    VALUE #( FOR ls_onsave IN lt_onsave INDEX INTO lv_index ( %tky     = ls_onsave-%tky
                                                              systemno = lv_systemno ) ).


  ENDMETHOD.

  METHOD port.

    READ ENTITIES OF zi_rodtep_head IN LOCAL MODE
        ENTITY zi_rodtep_head FIELDS ( PortReg )
    WITH CORRESPONDING #( keys )
    RESULT DATA(lt_onsave_port).

    CHECK lt_onsave_port IS NOT INITIAL.
    LOOP AT lt_onsave_port INTO DATA(ls_onsave_port).

      SELECT text,id FROM ztt_portmaster
      WHERE text = @ls_onsave_port-PortReg
      INTO table @DATA(ls_port).
      IF sy-subrc NE 0.
        data(message) = 'Port is not valid' ##NO_TEXT.
        APPEND VALUE #(
                        %msg = new_message_with_text( severity = if_abap_behv_message=>severity-error
                                                      text = message ) ##NO_TEXT
                       ) TO reported-zi_rodtep_head.
      ENDIF.

    ENDLOOP.

  ENDMETHOD.

ENDCLASS.

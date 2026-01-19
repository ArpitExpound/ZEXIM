CLASS lhc__epcg_head DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      IMPORTING keys REQUEST requested_authorizations FOR _epcg_head RESULT result.
    METHODS numberrange FOR DETERMINE ON SAVE
      IMPORTING keys FOR _epcg_head~numberrange.
    METHODS supplname FOR DETERMINE ON SAVE
      IMPORTING keys FOR _epcg_head~supplname.
    METHODS port FOR VALIDATE ON SAVE
      IMPORTING keys FOR _epcg_head~port.

ENDCLASS.

CLASS lhc__epcg_head IMPLEMENTATION.

  METHOD get_instance_authorizations.
  ENDMETHOD.

  METHOD numberrange.

    DATA : lv_no TYPE i.

    READ ENTITIES OF zi_epcg_head IN LOCAL MODE
    ENTITY _epcg_head FIELDS ( systemno )
    WITH CORRESPONDING #( keys )
    RESULT DATA(lt_onsave).

    CHECK lt_onsave IS NOT INITIAL.

    SELECT SINGLE FROM ztt_advlic_head1""""""""""""""""""""'changes by tm on 18/04/2025 form advance new table
    FIELDS MAX( system_no )
    INTO @DATA(lv_systemno).

** BOC HC 13.01.2026
    SELECT system_no
      FROM zepcg_head
      WHERE system_no IS NOT NULL
      ORDER BY CAST( system_no AS DEC( 10,0 ) ) DESCENDING
      INTO TABLE @DATA(IT_HEAD1)
      UP TO 5 ROWS.

    CLEAR lv_systemno.
*    SORT IT_HEAD1 BY system_no DESCENDING.
    READ TABLE it_head1 INTO DATA(ls_data1) INDEX 1.
     IF sy-subrc = 0.
        lv_systemno = ls_data1-system_no.
     ENDIF.
** EOC HC 13.01.2026

    lv_no = lv_systemno.

    CLEAR : lv_systemno.
    lv_systemno = lv_no + 1.

    CONDENSE lv_systemno NO-GAPS.

    MODIFY ENTITIES OF zi_epcg_head IN LOCAL MODE
    ENTITY _epcg_head UPDATE FIELDS ( systemno ) WITH
    VALUE #( FOR ls_onsave IN lt_onsave INDEX INTO lv_index ( %tky     = ls_onsave-%tky
                                                              systemno = lv_systemno ) ).

  ENDMETHOD.

  METHOD supplname.

    DATA : lv_supplier TYPE i_supplier-supplier.

    READ ENTITIES OF zi_epcg_head IN LOCAL MODE
    ENTITY _epcg_head FIELDS ( suppmanufacturersno )
    WITH CORRESPONDING #( keys )
    RESULT DATA(lt_onsave).

    CHECK lt_onsave IS NOT INITIAL.

    LOOP AT lt_onsave INTO DATA(ls_onsave).

      lv_supplier = ls_onsave-suppmanufacturersno.

      lv_supplier = |{ lv_supplier ALPHA = IN }|.

      SELECT FROM i_supplier
      FIELDS addressid, suppliername,supplier
      WHERE supplier = @lv_supplier
      INTO TABLE @DATA(lt_address).

      READ TABLE lt_address INTO DATA(lv_address) WITH KEY supplier = lv_supplier.

      ls_onsave-suppmanufacturersname = lv_address-suppliername.

      IF lv_address IS NOT INITIAL.

        cl_address_format=>get_instance( )->printform_postal_addr(
        EXPORTING
*                iv_address_type              = '1'
          iv_address_number            = lv_address-addressid
*                iv_person_number             =
          iv_language_of_country_field = sy-langu
*                iv_number_of_lines           = 99
*                iv_sender_country            = space
        IMPORTING
          ev_formatted_to_one_line     = DATA(one_line)
          et_formatted_all_lines       = DATA(all_lines) ).

        ls_onsave-suppmanufacturersaddr = one_line.

        MODIFY lt_onsave FROM ls_onsave.
        CLEAR: ls_onsave.

      ENDIF.

    ENDLOOP.

    MODIFY ENTITIES OF zi_epcg_head IN LOCAL MODE
    ENTITY _epcg_head UPDATE FIELDS ( suppmanufacturersaddr suppmanufacturersname  ) WITH
    VALUE #( FOR ls_onsave_tmp IN lt_onsave INDEX INTO lv_index ( %tky              = ls_onsave_tmp-%tky
                                                              suppmanufacturersaddr = ls_onsave_tmp-suppmanufacturersaddr
                                                              suppmanufacturersname = ls_onsave_tmp-suppmanufacturersname ) ).


  ENDMETHOD.

  METHOD port.

    READ ENTITIES OF zi_epcg_head IN LOCAL MODE
        ENTITY _epcg_head FIELDS ( port )
    WITH CORRESPONDING #( keys )
    RESULT DATA(lt_onsave_port).

    CHECK lt_onsave_port IS NOT INITIAL.
    LOOP AT lt_onsave_port INTO DATA(ls_onsave_port).

      SELECT id,text FROM ztt_portmaster
      WHERE text = @ls_onsave_port-port
      INTO TABLE @DATA(ls_port).
      IF sy-subrc NE 0.
        DATA(port_msg) = 'Port is not valid' ##NO_TEXT.
        APPEND VALUE #(
                        %msg = new_message_with_text( severity = if_abap_behv_message=>severity-error
                                                      text = port_msg ) ##NO_TEXT
                       ) TO reported-_epcg_head.
      ENDIF.

    ENDLOOP.


  ENDMETHOD.

ENDCLASS.

CLASS lhc__epcg_item DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    CLASS-DATA gv_in_determination TYPE abap_bool VALUE abap_false.

    METHODS fetchname FOR DETERMINE ON MODIFY
      IMPORTING keys FOR _epcg_item~fetchname.
    METHODS get_nextno FOR DETERMINE ON MODIFY
      IMPORTING keys FOR _epcg_item~get_nextno.

ENDCLASS.

CLASS lhc__epcg_item IMPLEMENTATION.

  METHOD fetchname.
  ENDMETHOD.

  METHOD get_nextno.

    IF gv_in_determination = abap_true.
      RETURN.
    ENDIF.
    gv_in_determination = abap_true.

    READ ENTITIES OF zi_epcg_head IN LOCAL MODE
      ENTITY _epcg_item FIELDS ( auto_number )
  WITH CORRESPONDING #( keys )
  RESULT DATA(lt_onsave_no).

    LOOP AT lt_onsave_no ASSIGNING FIELD-SYMBOL(<lfs_autono>).

      SELECT MAX( auto_number ) FROM zepcg_item
      WHERE header_id = @<lfs_autono>-headerid
      INTO @DATA(lv_nextno).

      lv_nextno += 1.

      IF <lfs_autono>-auto_number IS INITIAL.
        <lfs_autono>-auto_number = lv_nextno.
      ENDIF.

    ENDLOOP.

    MODIFY ENTITIES OF zi_epcg_head IN LOCAL MODE
    ENTITY _epcg_item UPDATE FIELDS ( auto_number ) WITH
    VALUE #( FOR ls_autono IN lt_onsave_no INDEX INTO lv_index ( %tky      = ls_autono-%tky
                                                                auto_number = ls_autono-auto_number ) ).

  ENDMETHOD.

ENDCLASS.

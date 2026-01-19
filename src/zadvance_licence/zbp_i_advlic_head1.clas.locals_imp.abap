CLASS lhc_zi_advlic_head1 DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      IMPORTING keys REQUEST requested_authorizations FOR _adv_head RESULT result.

    METHODS numberrange FOR DETERMINE ON SAVE
      IMPORTING keys FOR _adv_head~numberrange.

    METHODS port FOR VALIDATE ON SAVE
      IMPORTING keys FOR _adv_head~port.

ENDCLASS.

CLASS lhc_zi_advlic_head1 IMPLEMENTATION.

  METHOD get_instance_authorizations.
  ENDMETHOD.

  METHOD numberrange.

    DATA : lv_no TYPE int4.

    READ ENTITIES OF zi_advlic_head1 IN LOCAL MODE
    ENTITY _adv_head FIELDS ( systemno )
    WITH CORRESPONDING #( keys )
    RESULT DATA(lt_onsave).

    CHECK lt_onsave IS NOT INITIAL.

    SELECT SINGLE FROM ztt_advlic_head1
    FIELDS MAX( system_no )
    INTO @DATA(lv_systemno).

    SELECT system_no
      FROM ztt_advlic_head1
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
    lv_no = lv_systemno.

    CLEAR : lv_systemno.
    lv_systemno = lv_no + 1.

    CONDENSE lv_systemno NO-GAPS.

    MODIFY ENTITIES OF zi_advlic_head1 IN LOCAL MODE
    ENTITY _adv_head UPDATE FIELDS ( systemno ) WITH
    VALUE #( FOR ls_onsave IN lt_onsave INDEX INTO lv_index ( %tky     = ls_onsave-%tky
                                                               systemno = lv_systemno ) ).

  ENDMETHOD.

  METHOD port.

    READ ENTITIES OF zi_advlic_head1 IN LOCAL MODE
        ENTITY _adv_head FIELDS ( por )
    WITH CORRESPONDING #( keys )
    RESULT DATA(lt_onsave_port).

    CHECK lt_onsave_port IS NOT INITIAL.
    LOOP AT lt_onsave_port INTO DATA(ls_onsave_port).

      SELECT SINGLE * FROM ztt_portmaster
      WHERE text = @ls_onsave_port-por
      INTO @DATA(ls_port).
      IF sy-subrc NE 0.
        APPEND VALUE #(
                        %msg = new_message_with_text( severity = if_abap_behv_message=>severity-error
                                                      text = 'Port is not valid' )
                       ) TO reported-_adv_head.
      ENDIF.

    ENDLOOP.

  ENDMETHOD.

ENDCLASS.

CLASS lhc_zi_advlic_item1 DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    CLASS-DATA gv_in_determination TYPE abap_bool VALUE abap_false.

    METHODS gethsndesc FOR DETERMINE ON SAVE
      IMPORTING keys FOR zi_advlic_item1~gethsndesc.
    METHODS get_nextno FOR DETERMINE ON MODIFY
      IMPORTING keys FOR _adv_item~get_nextno.

ENDCLASS.

CLASS lhc_zi_advlic_item1 IMPLEMENTATION.

  METHOD gethsndesc.

    DATA: lv_hsncd TYPE i_ae_cnsmpntaxctrlcode-consumptiontaxctrlcode.

    READ ENTITIES OF zi_advlic_head1 IN LOCAL MODE
    ENTITY _adv_item FIELDS ( ihnscode )
    WITH CORRESPONDING #( keys )
    RESULT DATA(lt_hsncode).

    LOOP AT lt_hsncode ASSIGNING FIELD-SYMBOL(<lfs_hsncode>).
      lv_hsncd = <lfs_hsncode>-ihnscode.

      SELECT SINGLE FROM  i_ae_cnsmpntaxctrlcodetxt
      FIELDS ( consumptiontaxctrlcodetext1 )
      WHERE consumptiontaxctrlcode = @lv_hsncd AND language = 'E'
      INTO @DATA(lv_hsndesc).

      <lfs_hsncode>-ihns_desc = lv_hsndesc.

    ENDLOOP.

    MODIFY ENTITIES OF zi_advlic_head1 IN LOCAL MODE
    ENTITY _adv_item UPDATE FIELDS ( ihns_desc ) WITH
    VALUE #( FOR ls_hsncode IN lt_hsncode INDEX INTO lv_index ( %tky      = ls_hsncode-%tky
                                                                ihns_desc = ls_hsncode-ihns_desc ) ).

  ENDMETHOD.


  METHOD get_nextno.

    IF gv_in_determination = abap_true.
      RETURN.
    ENDIF.
    gv_in_determination = abap_true.

    READ ENTITIES OF zi_advlic_head1 IN LOCAL MODE
    ENTITY _adv_item FIELDS ( auto_number )
    WITH CORRESPONDING #( keys )
    RESULT DATA(lt_nextno).

    LOOP AT lt_nextno ASSIGNING FIELD-SYMBOL(<lfs_autono>).

      SELECT MAX( auto_number ) FROM ztt_advlic_item1
      WHERE headid = @<lfs_autono>-headid
      INTO @DATA(lv_nextno).

      lv_nextno += 1.

      IF <lfs_autono>-auto_number IS INITIAL.
        <lfs_autono>-auto_number = lv_nextno.
      ENDIF.

    ENDLOOP.

    MODIFY ENTITIES OF zi_advlic_head1 IN LOCAL MODE
    ENTITY _adv_item UPDATE FIELDS ( auto_number ) WITH
    VALUE #( FOR ls_autono IN lt_nextno INDEX INTO lv_index ( %tky      = ls_autono-%tky
                                                                auto_number = ls_autono-auto_number ) ).

  ENDMETHOD.

ENDCLASS.

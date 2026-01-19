CLASS lhc__adv_head DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.
*
    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      IMPORTING keys REQUEST requested_authorizations FOR _adv_head RESULT result.

    METHODS numberrange FOR DETERMINE ON SAVE
      IMPORTING keys FOR _adv_head~numberrange.
    METHODS port FOR VALIDATE ON SAVE
      IMPORTING keys FOR _adv_head~port.

ENDCLASS.

CLASS lhc__adv_head IMPLEMENTATION.

  METHOD get_instance_authorizations.
  ENDMETHOD.

  METHOD numberrange.

    DATA : lv_no TYPE i.

    READ ENTITIES OF zi_advlic_headn IN LOCAL MODE
    ENTITY _adv_head FIELDS ( systemno )
    WITH CORRESPONDING #( keys )
    RESULT DATA(lt_onsave).

    CHECK lt_onsave IS NOT INITIAL.

    SELECT SINGLE FROM ztt_advlic_headn
    FIELDS MAX( system_no )
    INTO @DATA(lv_systemno).

    lv_no = lv_systemno.

    CLEAR : lv_systemno.
    lv_systemno = lv_no + 1.

    CONDENSE lv_systemno NO-GAPS.

    MODIFY ENTITIES OF zi_advlic_headn IN LOCAL MODE
    ENTITY _adv_head UPDATE FIELDS ( systemno ) WITH
    VALUE #( FOR ls_onsave IN lt_onsave INDEX INTO lv_index ( %tky     = ls_onsave-%tky
                                                               systemno = lv_systemno ) ).


  ENDMETHOD.

  METHOD port.

    READ ENTITIES OF zI_advlic_headn IN LOCAL MODE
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

CLASS lhc__adv_ite DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS gethsndesc FOR DETERMINE ON SAVE
      IMPORTING keys FOR _adv_ite~gethsndesc.

ENDCLASS.

CLASS lhc__adv_ite IMPLEMENTATION.

  METHOD gethsndesc.

    DATA: lv_hsncd TYPE i_ae_cnsmpntaxctrlcode-consumptiontaxctrlcode.

    READ ENTITIES OF zi_advlic_headn IN LOCAL MODE
    ENTITY _adv_ite FIELDS ( ihnscode )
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

    MODIFY ENTITIES OF zi_advlic_headn IN LOCAL MODE
    ENTITY _adv_ite UPDATE FIELDS ( ihns_desc ) WITH
    VALUE #( FOR ls_hsncode IN lt_hsncode INDEX INTO lv_index ( %tky      = ls_hsncode-%tky
                                                                ihns_desc = ls_hsncode-ihns_desc ) ).

  ENDMETHOD.

ENDCLASS.

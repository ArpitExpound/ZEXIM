CLASS lhc__igcrbond_item DEFINITION INHERITING FROM cl_abap_behavior_handler.

  PRIVATE SECTION.

    METHODS fetchname FOR DETERMINE ON MODIFY
      IMPORTING keys FOR _igcrbond_item~fetchname.
    METHODS gethsndesc FOR DETERMINE ON SAVE
      IMPORTING keys FOR _igcrbond_item~gethsndesc.

ENDCLASS.

CLASS lhc__igcrbond_item IMPLEMENTATION.

  METHOD fetchname.

    READ ENTITIES OF zi_igcrbond_head IN LOCAL MODE
    ENTITY _IGCRBOND_ITEM
*    zi_igcrbond_item
      FIELDS (  matnr  ) WITH CORRESPONDING #( keys )
    RESULT DATA(members).

    LOOP AT members INTO DATA(member).

      SELECT SINGLE productname FROM i_producttext
      WHERE product = @member-matnr
      INTO @DATA(lv_name1).

      MODIFY ENTITIES OF zi_igcrbond_head IN LOCAL MODE
              ENTITY _IGCRBOND_ITEM
*              zi_igcrbond_item
                UPDATE
                  FIELDS ( maktx )
                  WITH VALUE #(
                                ( %tky = member-%tky
                                  maktx = lv_name1
                                  ) ) ##EML_IN_LOOP_OK.
    ENDLOOP.


  ENDMETHOD.

  METHOD gethsndesc.

    DATA: lv_hsncd TYPE i_ae_cnsmpntaxctrlcode-consumptiontaxctrlcode.

    READ ENTITIES OF zi_igcrbond_head IN LOCAL MODE
    ENTITY _igcrbond_item FIELDS ( hnscode )
    WITH CORRESPONDING #( keys )
    RESULT DATA(lt_hsncode).

    LOOP AT lt_hsncode ASSIGNING FIELD-SYMBOL(<lfs_hsncode>).
      lv_hsncd = <lfs_hsncode>-hnscode.

      SELECT SINGLE FROM  i_ae_cnsmpntaxctrlcodetxt
      FIELDS ( consumptiontaxctrlcodetext1 )
      WHERE consumptiontaxctrlcode = @lv_hsncd AND language = 'E'
      INTO @DATA(lv_hsndesc).

      <lfs_hsncode>-hns_desc = lv_hsndesc.

    ENDLOOP.

    MODIFY ENTITIES OF zi_igcrbond_head IN LOCAL MODE
    ENTITY _igcrbond_item  UPDATE FIELDS ( hns_desc ) WITH
    VALUE #( FOR ls_hsncode IN lt_hsncode INDEX INTO lv_index ( %tky      = ls_hsncode-%tky
                                                                hns_desc = ls_hsncode-hns_desc ) ).

  ENDMETHOD.

ENDCLASS.

CLASS lhc__igcrbond_head DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PRIVATE SECTION.

    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      IMPORTING keys REQUEST requested_authorizations FOR _igcrbond_head RESULT result.
    METHODS numberrange FOR DETERMINE ON SAVE
      IMPORTING keys FOR _igcrbond_head~numberrange.
    METHODS port FOR VALIDATE ON SAVE
      IMPORTING keys FOR _igcrbond_head~port.

ENDCLASS.

CLASS lhc__igcrbond_head IMPLEMENTATION.

  METHOD get_instance_authorizations.
  ENDMETHOD.

  METHOD numberrange.

    DATA : lv_no TYPE i.

    READ ENTITIES OF zi_igcrbond_head IN LOCAL MODE
    ENTITY _igcrbond_head FIELDS ( systemno )
    WITH CORRESPONDING #( keys )
    RESULT DATA(lt_onsave).

    CHECK lt_onsave IS NOT INITIAL.

    SELECT SINGLE FROM zigcrbond_head
    FIELDS MAX( system_no )
    INTO @DATA(lv_systemno).

    lv_no = lv_systemno.

    CLEAR : lv_systemno.
    lv_systemno = lv_no + 1.

    CONDENSE lv_systemno NO-GAPS.

    MODIFY ENTITIES OF zi_igcrbond_head IN LOCAL MODE
    ENTITY _igcrbond_head UPDATE FIELDS ( systemno ) WITH
    VALUE #( FOR ls_onsave IN lt_onsave INDEX INTO lv_index ( %tky     = ls_onsave-%tky
                                                              systemno = lv_systemno ) ).

  ENDMETHOD.

  METHOD port.

    READ ENTITIES OF zi_igcrbond_head IN LOCAL MODE
      ENTITY _igcrbond_head FIELDS ( bgportcode )
  WITH CORRESPONDING #( keys )
  RESULT DATA(lt_onsave_port).

    CHECK lt_onsave_port IS NOT INITIAL.
    LOOP AT lt_onsave_port INTO DATA(ls_onsave_port).

      SELECT id,text FROM ztt_portmaster
      WHERE text = @ls_onsave_port-bgportcode
      INTO table @DATA(ls_port).
      IF sy-subrc NE 0.
        data(message) = 'Port is not valid' ##NO_TEXT.
        APPEND VALUE #(
                        %msg = new_message_with_text( severity = if_abap_behv_message=>severity-error
                                                      text = message ) ##NO_TEXT
                       ) TO reported-_igcrbond_head.
      ENDIF.

    ENDLOOP.

  ENDMETHOD.

ENDCLASS.

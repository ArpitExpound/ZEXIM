CLASS lhc_zr_advlicpo_head DEFINITION INHERITING FROM cl_abap_behavior_handler.
  PUBLIC SECTION.
    DATA : ls_final   LIKE LINE OF zbp_r_advlicpo_head03=>it_final.

  PRIVATE SECTION.

    METHODS get_instance_features FOR INSTANCE FEATURES
      IMPORTING keys REQUEST requested_features FOR zr_advlicpo_head RESULT result.

    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      IMPORTING keys REQUEST requested_authorizations FOR zr_advlicpo_head RESULT result.

    METHODS copy FOR MODIFY
      IMPORTING keys FOR ACTION zr_advlicpo_head~copy RESULT result.

    METHODS numberrange FOR DETERMINE ON SAVE
      IMPORTING keys FOR zr_advlicpo_head~numberrange.
*    METHODS submit FOR MODIFY
*      IMPORTING keys FOR ACTION zr_advlicpo_head~submit.
*    METHODS submit1 FOR MODIFY
*      IMPORTING keys FOR ACTION zr_advlicpo_head~submit1 RESULT result.
    METHODS get_global_authorizations FOR GLOBAL AUTHORIZATION
      IMPORTING REQUEST requested_authorizations FOR zr_advlicpo_head RESULT result.

ENDCLASS.

CLASS lhc_zr_advlicpo_head IMPLEMENTATION.

  METHOD get_instance_features.

    READ ENTITIES OF zr_advlicpo_head IN LOCAL MODE
              ENTITY zr_advlicpo_head
              ALL FIELDS WITH CORRESPONDING #( keys )
              RESULT DATA(data_read)
              FAILED failed.

    CHECK data_read IS NOT INITIAL.

    LOOP AT data_read INTO DATA(ls_data_read).

*      result = VALUE #( (  %action-submit1 = COND #( WHEN ls_data_read-zsub_status = 'Submitted'
*                                                     THEN if_abap_behv=>fc-o-enabled
*                                                     ELSE if_abap_behv=>fc-o-disabled ) ) ).

    ENDLOOP.

  ENDMETHOD.

  METHOD get_instance_authorizations.

    READ ENTITIES OF zr_advlicpo_head IN LOCAL MODE
            ENTITY zr_advlicpo_head
            ALL FIELDS WITH CORRESPONDING #( keys )
            RESULT DATA(data_read)
            FAILED failed.

    CHECK data_read IS NOT INITIAL.

    LOOP AT data_read INTO DATA(ls_data_read).

*      result = VALUE #( (  purchaseorder     = ls_data_read-purchaseorder
*                           purchaseorderitem = ls_data_read-purchaseorderitem
*                           %update             = COND #( WHEN ls_data_read-zsub_status = 'Submitted'
*                                                         THEN if_abap_behv=>auth-unauthorized
*                                                         ELSE if_abap_behv=>auth-allowed )
*                           %delete             = COND #( WHEN ls_data_read-zsub_status = 'Submitted'
*                                                         THEN if_abap_behv=>auth-unauthorized
*                                                         ELSE if_abap_behv=>auth-allowed )
*                                                          ) ).

    ENDLOOP..

  ENDMETHOD.

  METHOD copy.
    READ ENTITIES OF zr_advlicpo_head IN LOCAL MODE
             ENTITY zr_advlicpo_head
              ALL FIELDS WITH CORRESPONDING #( keys )
             RESULT DATA(data_read)
             FAILED failed.
    LOOP  AT data_read ASSIGNING FIELD-SYMBOL(<fs_key>).

      SELECT SINGLE * FROM ztt_advpo_adc
      WHERE purchaseorder = @<fs_key>-purchaseorder
      INTO @DATA(adc1) .
      IF sy-subrc EQ 0.
        DATA(refpo) =  <fs_key>-purchaseorder.
      ELSE.
        SELECT SINGLE * FROM ztt_epcg
        WHERE purchaseorder = @<fs_key>-purchaseorder
        INTO @adc1.
        IF sy-subrc EQ 0.
          refpo =  <fs_key>-purchaseorder.
        ELSE.
          SELECT SINGLE * FROM ztt_rodtep
        WHERE purchaseorder = @<fs_key>-purchaseorder
        INTO @adc1.
          IF sy-subrc EQ 0.
            refpo =  <fs_key>-purchaseorder.
          ELSE.
            SELECT SINGLE * FROM ztt_coo
          WHERE purchaseorder = @<fs_key>-purchaseorder
          INTO @adc1.
            IF sy-subrc EQ 0.
              refpo =  <fs_key>-purchaseorder.
            ELSE.
              SELECT SINGLE * FROM ztt_coo
            WHERE purchaseorder = @<fs_key>-purchaseorder
            INTO @adc1.
              IF sy-subrc EQ 0.
                refpo =  <fs_key>-purchaseorder.
              ENDIF.
            ENDIF.
          ENDIF.
        ENDIF.
      ENDIF.
    ENDLOOP.

    LOOP AT data_read ASSIGNING <fs_key>.
      MOVE-CORRESPONDING <fs_key> TO ls_final.
      ls_final-refpo = refpo.
      APPEND ls_final TO zbp_r_advlicpo_head03=>it_final.
      CLEAR: ls_final.
    ENDLOOP.



  ENDMETHOD.

  METHOD numberrange.
  ENDMETHOD.

*  METHOD submit.
**    DATA(lv_char) = 1.
*    READ ENTITIES OF zr_advlicpo_head IN LOCAL MODE
*           ENTITY zr_advlicpo_head
*            ALL FIELDS WITH CORRESPONDING #( keys )
*           RESULT DATA(data_read)
*           FAILED failed.
*
*    CHECK data_read IS NOT INITIAL.
*
*    LOOP AT data_read ASSIGNING FIELD-SYMBOL(<fs_key>).
**      MOVE-CORRESPONDING <fs_key> TO ls_final.
**
**      ls_final-zsub_status             = 'Submitted'.
**      APPEND ls_final TO zbp_r_advlicpo_head03=>it_final.
**      CLEAR: ls_final.
*
*    ENDLOOP.
*
*  ENDMETHOD.
*
*  METHOD submit1.
*  ENDMETHOD.

  METHOD get_global_authorizations.

  ENDMETHOD.

ENDCLASS.

CLASS lsc_zr_advlicpo_head DEFINITION INHERITING FROM cl_abap_behavior_saver.
  PROTECTED SECTION.

    METHODS save_modified REDEFINITION.

    METHODS cleanup_finalize REDEFINITION.

ENDCLASS.

CLASS lsc_zr_advlicpo_head IMPLEMENTATION.

  METHOD save_modified.
    IF zbp_r_advlicpo_head03=>it_final IS NOT INITIAL.
      LOOP AT zbp_r_advlicpo_head03=>it_final ASSIGNING FIELD-SYMBOL(<fs_final>).
        MODIFY ztt_advpo_head FROM @<fs_final>.
      ENDLOOP.
    ENDIF.
  ENDMETHOD.

  METHOD cleanup_finalize.
  ENDMETHOD.

ENDCLASS.

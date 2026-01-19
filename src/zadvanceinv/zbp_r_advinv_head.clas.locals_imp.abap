CLASS lhc__rodtep DEFINITION INHERITING FROM cl_abap_behavior_handler.

  PRIVATE SECTION.
    CLASS-DATA gv_in_determination TYPE abap_bool VALUE abap_false.
    METHODS setdefaultvalues_rodtep FOR DETERMINE ON MODIFY
      IMPORTING keys FOR _rodtep~setdefaultvalues_rodtep.

ENDCLASS.

CLASS lhc__rodtep IMPLEMENTATION.

  METHOD setdefaultvalues_rodtep.

    IF gv_in_determination = abap_true.
      RETURN.
    ENDIF.

    gv_in_determination = abap_true.

    DATA : ls_ceheck(1) TYPE c.

    READ ENTITIES OF zr_advinv_head IN LOCAL MODE
      ENTITY _rodtep
      FIELDS ( headid itemid invqty invunit invamt invcurr )
      WITH CORRESPONDING #( keys )
      RESULT DATA(lt_adv_items)
      FAILED DATA(read_failed).

    CHECK lt_adv_items IS NOT INITIAL.



    SELECT * FROM  i_billingdocumentitem
    FOR ALL ENTRIES IN @lt_adv_items
    WHERE billingdocument = @lt_adv_items-invoiceno
    INTO TABLE @DATA(custfield).
    IF custfield IS NOT INITIAL.
      SELECT *
             FROM i_mfgorderdocdgoodsmovement
             FOR ALL ENTRIES IN @custfield        "it_item
             WHERE batch = @custfield-batch       "it_item-batch
               AND   material = @custfield-material
               AND   storagelocation = @custfield-storagelocation
             AND goodsmovementtype = '101'
             INTO TABLE @DATA(it_mfgm).

      IF it_mfgm IS NOT INITIAL.
        SELECT *
                FROM  i_mfgorderconfirmation
                FOR ALL ENTRIES IN @it_mfgm
                WHERE materialdocument = @it_mfgm-goodsmovement
                INTO TABLE @DATA(li_weight).

      ENDIF.

      SELECT * FROM i_product
          FOR ALL ENTRIES IN @custfield
          WHERE product = @custfield-material
          INTO TABLE @DATA(li_product).

    ENDIF.


    SELECT     deliverydocument,
               deliverydocumentitem,
               sddocumentcategory,
               batch,
               originaldeliveryquantity,
               referencesddocument,
               referencesddocumentitem,
               yy1_grosswt_dli,
               yy1_tarewt_dli
          FROM i_deliverydocumentitem
          FOR ALL ENTRIES IN @custfield
          WHERE deliverydocument     = @custfield-referencesddocument
           AND  deliverydocumentitem = @custfield-referencesddocumentitem
          INTO TABLE @DATA(it_delivery_gross).


    SORT custfield BY batch material storagelocation referencesddocument referencesddocumentitem.
    SORT it_mfgm BY goodsmovement goodsmovementyear.
*    DELETE ADJACENT DUPLICATES FROM it_mfgm COMPARING goodsmovement goodsmovementyear.

    DATA : materialdoc     TYPE mblnr,
           materialdocyear TYPE gjahr.

    DATA : gv_sizeordimensiontext TYPE i_product-sizeordimensiontext.
    DATA : gv_sizeordimensiontext2 TYPE i_product-sizeordimensiontext.

    DATA : invqty(13)   TYPE p DECIMALS 2,
           lv_gros(13)  TYPE p DECIMALS 2,
           lv_tare(13)  TYPE p DECIMALS 2,
           lv_gros2(13) TYPE p DECIMALS 2,
           lv_tare2(13) TYPE p DECIMALS 2.

    CLEAR : lv_gros,lv_tare,invqty.

*    CLEAR ls_ceheck .

    LOOP AT lt_adv_items ASSIGNING FIELD-SYMBOL(<fs_key>).

      LOOP AT custfield ASSIGNING FIELD-SYMBOL(<fs_custf>) WHERE billingdocument = <fs_key>-invoiceno.

        <fs_key>-invunit = <fs_custf>-itemweightunit.
        CLEAR : lv_gros2,lv_tare2.

        lv_gros2  = REDUCE menge_d( INIT sum = CONV menge_d( 0 )
                                         FOR <fs_delgross> IN it_delivery_gross
                                         WHERE ( ( deliverydocument = <fs_custf>-referencesddocument )
                                         AND    ( deliverydocumentitem = <fs_custf>-referencesddocumentitem )
                                                )
                                         NEXT sum = sum + <fs_delgross>-yy1_grosswt_dli
                                       ).

        lv_tare2  = REDUCE menge_d( INIT sum = CONV menge_d( 0 )
                                         FOR <fs_delgross> IN it_delivery_gross
                                         WHERE ( ( deliverydocument = <fs_custf>-referencesddocument )
                                         AND    ( deliverydocumentitem = <fs_custf>-referencesddocumentitem )
                                                )
                                         NEXT sum = sum + <fs_delgross>-yy1_tarewt_dli
                                       ).


        IF lv_gros2 IS INITIAL AND lv_tare2 IS INITIAL AND <fs_custf>-batch IS NOT INITIAL
        AND <fs_custf>-material IS NOT INITIAL AND <fs_custf>-storagelocation IS NOT INITIAL.

          LOOP AT it_mfgm ASSIGNING FIELD-SYMBOL(<fs_mfgm>) WHERE batch = <fs_custf>-batch
          AND material = <fs_custf>-material AND storagelocation = <fs_custf>-storagelocation AND goodsmovement IS NOT INITIAL.

            TRY.
                DATA(lwa_mfoc) = li_weight[ materialdocument = <fs_mfgm>-goodsmovement ].
                lv_gros2 = lwa_mfoc-yy1_grossweight_cfm.
                lv_tare2 = lwa_mfoc-yy1_tareweight_cfm.
              CATCH cx_sy_itab_line_not_found.
                CLEAR lwa_mfoc.
            ENDTRY.

          ENDLOOP.

        ENDIF.

        lv_tare += lv_tare2.
        lv_gros += lv_gros2.

        IF <fs_custf>-batch IS NOT INITIAL.
          CLEAR gv_sizeordimensiontext.
          READ TABLE li_product INTO DATA(wa_product9) WITH KEY product = <fs_custf>-material.
          IF sy-subrc = 0.
            gv_sizeordimensiontext =  wa_product9-sizeordimensiontext.
            CONDENSE gv_sizeordimensiontext.
          ENDIF.

          gv_sizeordimensiontext2 += gv_sizeordimensiontext.
        ENDIF.
      ENDLOOP.

      invqty += lv_gros - lv_tare.

      CONDENSE gv_sizeordimensiontext2.
      IF gv_sizeordimensiontext2 IS NOT INITIAL.
        invqty    -= gv_sizeordimensiontext2.
      ENDIF.

      IF <fs_key>-invqty IS INITIAL.
        IF ls_ceheck IS NOT INITIAL.
          ls_ceheck = ''.
        ELSE.
          ls_ceheck = 'X'.
        ENDIF.
        <fs_key>-invqty =  invqty.
      ENDIF.

      IF <fs_key>-invamt IS INITIAL.

        IF ls_ceheck IS NOT INITIAL.
          ls_ceheck = ''.
        ELSE.
          ls_ceheck = 'X'.
        ENDIF.

        SELECT * FROM i_billingdocitemprcgelmntbasic
        WHERE billingdocument = @<fs_key>-invoiceno
        AND billingdocumentitem = @<fs_key>-invoiceitem
        INTO TABLE @DATA(lt_basecond).
        IF lt_basecond IS NOT INITIAL.
          LOOP AT lt_basecond ASSIGNING FIELD-SYMBOL(<fs_cond>) WHERE
          billingdocument = <fs_key>-invoiceno
          AND billingdocumentitem = <fs_key>-invoiceitem.

            CASE <fs_cond>-conditiontype.
              WHEN 'ZPR0' OR 'ZFR1' OR 'ZINS'.
*                <fs_key>-invamt += <fs_cond>-conditionamount."""""""""""""""changed by tm on 02/09/2025
*                <fs_key>-invcurr = custfield-transactioncurrency.
                <fs_key>-advamt += <fs_cond>-conditionamount.
                <fs_key>-advcurr = <fs_cond>-conditioncurrency.
            ENDCASE.

            CASE <fs_cond>-conditiontype."""""""""""added by tm on 02/09/2025""""""""""""
              WHEN 'ZPR0'.
                <fs_key>-invamt += <fs_cond>-conditionamount.
                <fs_key>-invcurr = <fs_cond>-conditioncurrency.
            ENDCASE.

          ENDLOOP.
        ENDIF.
        CLEAR lt_basecond[].

      ENDIF.

      IF <fs_key>-invcurr IS INITIAL AND <fs_key>-invamt IS INITIAL.
        <fs_key>-invamt = '0.01'.
        <fs_key>-invcurr = 'INR'.
      ENDIF.

      SELECT SINGLE * FROM i_billingdocumentbasic
      WHERE billingdocument = @<fs_key>-invoiceno
      INTO @DATA(ls_exch).

      <fs_key>-roadtep_inramt = <fs_key>-advamt * ls_exch-yy1_shippingbillexchan_bdh.
      <fs_key>-roadtep_inrcur = 'INR'.

      IF <fs_key>-roadtep_rate IS NOT INITIAL.
        <fs_key>-roadtep_value = <fs_key>-roadtep_inramt * ( <fs_key>-roadtep_rate / 100 ).
        <fs_key>-roadtep_valc = 'INR'.
      ENDIF.

    ENDLOOP.

*    CHECK ls_ceheck IS NOT INITIAL.
    MODIFY ENTITIES OF zr_advinv_head IN LOCAL MODE
          ENTITY _rodtep
            UPDATE SET FIELDS
            WITH VALUE #( FOR ls_adv_items IN lt_adv_items INDEX INTO lv_index (
                               %tky      = ls_adv_items-%tky
                                invqty = ls_adv_items-invqty
                                invunit = ls_adv_items-invunit
                                invamt = ls_adv_items-invamt
                                invcurr = ls_adv_items-invcurr
                                advamt =  ls_adv_items-advamt
                                advcurr = ls_adv_items-advcurr
                                roadtep_inrcur =  ls_adv_items-roadtep_inrcur
                                roadtep_inramt = ls_adv_items-roadtep_inramt
                                roadtep_value = ls_adv_items-roadtep_value
                                roadtep_valc = ls_adv_items-roadtep_valc
                                ) ).


  ENDMETHOD.

ENDCLASS.

CLASS lhc__ddb DEFINITION INHERITING FROM cl_abap_behavior_handler.

  PRIVATE SECTION.
    CLASS-DATA gv_in_determination TYPE abap_bool VALUE abap_false.
    METHODS setdefaultvalues_ddb FOR DETERMINE ON MODIFY
      IMPORTING keys FOR _ddb~setdefaultvalues_ddb.

ENDCLASS.

CLASS lhc__ddb IMPLEMENTATION.

  METHOD setdefaultvalues_ddb.

    IF gv_in_determination = abap_true.
      RETURN.
    ENDIF.
    gv_in_determination = abap_true.

    DATA : ls_ceheck(1) TYPE c.

    READ ENTITIES OF zr_advinv_head IN LOCAL MODE
      ENTITY _ddb
      FIELDS ( headid itemid invqty invunit invamt invcurr )
      WITH CORRESPONDING #( keys )
      RESULT DATA(lt_adv_items)
      FAILED DATA(read_failed).

    CHECK lt_adv_items IS NOT INITIAL.

    CLEAR ls_ceheck .


    SELECT * FROM  i_billingdocumentitem
    FOR ALL ENTRIES IN @lt_adv_items
    WHERE billingdocument = @lt_adv_items-invoiceno
*    AND billingdocumentitem = @lt_adv_items-invoiceitem
    INTO TABLE @DATA(custfield).
    IF custfield IS NOT INITIAL.
      SELECT *
             FROM i_mfgorderdocdgoodsmovement
             FOR ALL ENTRIES IN @custfield        "it_item
             WHERE batch = @custfield-batch       "it_item-batch
               AND   material = @custfield-material
               AND   storagelocation = @custfield-storagelocation
             AND goodsmovementtype = '101'
             INTO TABLE @DATA(it_mfgm).

      IF it_mfgm IS NOT INITIAL.
        SELECT *
                FROM  i_mfgorderconfirmation
                FOR ALL ENTRIES IN @it_mfgm
                WHERE materialdocument = @it_mfgm-goodsmovement
                INTO TABLE @DATA(li_weight).

      ENDIF.

      SELECT * FROM i_product
                FOR ALL ENTRIES IN @custfield
                WHERE product = @custfield-material
                INTO TABLE @DATA(li_product).

    ENDIF.


    SELECT     deliverydocument,
               deliverydocumentitem,
               sddocumentcategory,
               batch,
               originaldeliveryquantity,
               referencesddocument,
               referencesddocumentitem,
               yy1_grosswt_dli,
               yy1_tarewt_dli
          FROM i_deliverydocumentitem
          FOR ALL ENTRIES IN @custfield
          WHERE deliverydocument     = @custfield-referencesddocument
           AND  deliverydocumentitem = @custfield-referencesddocumentitem
          INTO TABLE @DATA(it_delivery_gross).


    SORT custfield BY batch material storagelocation referencesddocument referencesddocumentitem.

    SORT it_mfgm BY goodsmovement goodsmovementyear.
*    DELETE ADJACENT DUPLICATES FROM it_mfgm COMPARING goodsmovement goodsmovementyear.

    DATA : materialdoc     TYPE mblnr,
           materialdocyear TYPE gjahr.

    DATA : invqty(13)   TYPE p DECIMALS 2,
           lv_gros(13)  TYPE p DECIMALS 2,
           lv_tare(13)  TYPE p DECIMALS 2,
           lv_gros2(13) TYPE p DECIMALS 2,
           lv_tare2(13) TYPE p DECIMALS 2.

    DATA : gv_sizeordimensiontext TYPE i_product-sizeordimensiontext.
    DATA : gv_sizeordimensiontext2 TYPE i_product-sizeordimensiontext.

    CLEAR : lv_gros,lv_tare.

    CLEAR : invqty,materialdocyear,materialdoc.


    LOOP AT lt_adv_items ASSIGNING FIELD-SYMBOL(<fs_key>).

      LOOP AT custfield ASSIGNING FIELD-SYMBOL(<fs_custf>) WHERE billingdocument = <fs_key>-invoiceno.

        <fs_key>-invunit = <fs_custf>-itemweightunit.
        CLEAR : lv_gros2,lv_tare2.

        lv_gros2  = REDUCE menge_d( INIT sum = CONV menge_d( 0 )
                                         FOR <fs_delgross> IN it_delivery_gross
                                         WHERE ( ( deliverydocument = <fs_custf>-referencesddocument )
                                         AND    ( deliverydocumentitem = <fs_custf>-referencesddocumentitem )
                                                )
                                         NEXT sum = sum + <fs_delgross>-yy1_grosswt_dli
                                       ).

        lv_tare2  = REDUCE menge_d( INIT sum = CONV menge_d( 0 )
                                         FOR <fs_delgross> IN it_delivery_gross
                                         WHERE ( ( deliverydocument = <fs_custf>-referencesddocument )
                                         AND    ( deliverydocumentitem = <fs_custf>-referencesddocumentitem )
                                                )
                                         NEXT sum = sum + <fs_delgross>-yy1_tarewt_dli
                                       ).


        IF lv_gros2 IS INITIAL AND lv_tare2 IS INITIAL
        AND <fs_custf>-batch IS NOT INITIAL
        AND <fs_custf>-material IS NOT INITIAL AND <fs_custf>-storagelocation IS NOT INITIAL.

          LOOP AT it_mfgm ASSIGNING FIELD-SYMBOL(<fs_mfgm>) WHERE batch = <fs_custf>-batch
          AND material = <fs_custf>-material AND storagelocation = <fs_custf>-storagelocation AND goodsmovement IS NOT INITIAL.

            TRY.
                DATA(lwa_mfoc) = li_weight[ materialdocument = <fs_mfgm>-goodsmovement ].
                lv_gros2 = lwa_mfoc-yy1_grossweight_cfm.
                lv_tare2 = lwa_mfoc-yy1_tareweight_cfm.
              CATCH cx_sy_itab_line_not_found.
                CLEAR lwa_mfoc.
            ENDTRY.

          ENDLOOP.

        ENDIF.

        lv_tare += lv_tare2.
        lv_gros += lv_gros2.

        IF <fs_custf>-batch IS NOT INITIAL.
          CLEAR gv_sizeordimensiontext.
          READ TABLE li_product INTO DATA(wa_product9) WITH KEY product = <fs_custf>-material.
          IF sy-subrc = 0.
            gv_sizeordimensiontext =  wa_product9-sizeordimensiontext.
            CONDENSE gv_sizeordimensiontext.
          ENDIF.

          gv_sizeordimensiontext2 += gv_sizeordimensiontext.
        ENDIF.

      ENDLOOP.

      invqty += lv_gros - lv_tare.

      CONDENSE gv_sizeordimensiontext2.
      IF gv_sizeordimensiontext2 IS NOT INITIAL.
        invqty    -= gv_sizeordimensiontext2.
      ENDIF.

      IF <fs_key>-invqty IS INITIAL.
        IF ls_ceheck IS NOT INITIAL.
          ls_ceheck = ''.
        ELSE.
          ls_ceheck = 'X'.
        ENDIF.
        <fs_key>-invqty =  invqty.
      ENDIF.

      IF <fs_key>-invamt IS INITIAL.
        IF ls_ceheck IS NOT INITIAL.
          ls_ceheck = ''.
        ELSE.
          ls_ceheck = 'X'.
        ENDIF.
        SELECT * FROM i_billingdocitemprcgelmntbasic
        WHERE billingdocument = @<fs_key>-invoiceno
        AND billingdocumentitem = @<fs_key>-invoiceitem
        INTO TABLE @DATA(lt_basecond).
        IF lt_basecond IS NOT INITIAL.
          LOOP AT lt_basecond ASSIGNING FIELD-SYMBOL(<fs_cond>) WHERE
          billingdocument = <fs_key>-invoiceno
          AND billingdocumentitem = <fs_key>-invoiceitem.

            CASE <fs_cond>-conditiontype.
              WHEN 'ZPR0' OR 'ZFR1' OR 'ZINS'.
                <fs_key>-advamt += <fs_cond>-conditionamount. """""changed on 01/09/2025
                <fs_key>-advcurr = <fs_cond>-conditioncurrency.
            ENDCASE.

            CASE <fs_cond>-conditiontype.
              WHEN 'ZPR0' .
                <fs_key>-invamt += <fs_cond>-conditionamount.""""""""""""""""""new added on 01/09/2025"
                <fs_key>-invcurr = <fs_cond>-conditioncurrency.
*                custfield-transactioncurrency.
            ENDCASE.

          ENDLOOP.
          CLEAR lt_basecond[].
        ENDIF.

      ENDIF.


      IF <fs_key>-invcurr IS INITIAL AND <fs_key>-invamt IS INITIAL.
        <fs_key>-invamt = '0.01'.
        <fs_key>-invcurr = 'USD'.
      ENDIF.
*      <fs_key>-advamt = <fs_key>-invamt.
*      <fs_key>-advcurr = <fs_key>-invcurr.

      SELECT SINGLE * FROM i_billingdocumentbasic
      WHERE billingdocument = @<fs_key>-invoiceno
      INTO @DATA(ls_exch).

      <fs_key>-fobamt =  <fs_key>-advamt * ls_exch-yy1_shippingbillexchan_bdh.
      <fs_key>-fobamt_curr = 'INR'.

      IF <fs_key>-ddb_rate IS NOT INITIAL.
        <fs_key>-ddb_value =  <fs_key>-fobamt * ( <fs_key>-ddb_rate / 100 ).
        <fs_key>-ddb_valc = 'INR'.
      ENDIF.

    ENDLOOP.

*    CHECK ls_ceheck IS NOT INITIAL.
    MODIFY ENTITIES OF zr_advinv_head IN LOCAL MODE
          ENTITY _ddb
            UPDATE SET FIELDS
            WITH VALUE #( FOR ls_adv_items IN lt_adv_items INDEX INTO lv_index (
                               %tky      = ls_adv_items-%tky
                                invqty = ls_adv_items-invqty
                                invunit = ls_adv_items-invunit
                                invamt = ls_adv_items-invamt
                                invcurr = ls_adv_items-invcurr
                                advamt = ls_adv_items-advamt
                                advcurr = ls_adv_items-advcurr
                                fobamt = ls_adv_items-fobamt
                                fobamt_curr = ls_adv_items-fobamt_curr
                                ddb_value  = ls_adv_items-ddb_value
                                ddb_valc = ls_adv_items-ddb_valc
                                ) ).

  ENDMETHOD.

ENDCLASS.

CLASS lhc__coo DEFINITION INHERITING FROM cl_abap_behavior_handler.

  PRIVATE SECTION.

    METHODS setdefaultvalues_coo FOR DETERMINE ON MODIFY
      IMPORTING keys FOR _coo~setdefaultvalues_coo.

ENDCLASS.

CLASS lhc__coo IMPLEMENTATION.

  METHOD setdefaultvalues_coo.

    DATA : ls_ceheck(1) TYPE c.

    READ ENTITIES OF zr_advinv_head IN LOCAL MODE
      ENTITY _coo
      FIELDS ( headid itemid invqty invunit invamt invcurr )
      WITH CORRESPONDING #( keys )
      RESULT DATA(lt_adv_items)
      FAILED DATA(read_failed).

    CHECK lt_adv_items IS NOT INITIAL.

    CLEAR ls_ceheck .
    LOOP AT lt_adv_items ASSIGNING FIELD-SYMBOL(<fs_key>).

      SELECT SINGLE * FROM  i_billingdocumentitem
      WHERE billingdocument = @<fs_key>-invoiceno
      AND billingdocumentitem = @<fs_key>-invoiceitem
      INTO @DATA(custfield).

      SELECT SINGLE * FROM  i_billingdocument
      WHERE billingdocument = @<fs_key>-invoiceno
      INTO @DATA(custfieldhead).

      IF custfieldhead-soldtoparty IS NOT INITIAL.
        SELECT SINGLE * FROM i_customer
        WHERE customer = @custfieldhead-soldtoparty
        INTO @DATA(ls_customer).
        IF ls_customer-country IS NOT INITIAL.
          SELECT SINGLE * FROM i_country
          WHERE country = @ls_customer-country
          INTO @DATA(ls_country).
        ENDIF.
      ENDIF.

      IF <fs_key>-invqty IS INITIAL.
        ls_ceheck = 'X'.
        <fs_key>-invqty =  custfield-itemnetweight.
      ENDIF.

      IF <fs_key>-invamt IS INITIAL.
        ls_ceheck = 'X'.
*        <fs_key>-invamt = custfield-netamount.

        SELECT * FROM i_billingdocitemprcgelmntbasic
        WHERE billingdocument = @<fs_key>-invoiceno
        AND billingdocumentitem = @<fs_key>-invoiceitem
        INTO TABLE @DATA(lt_basecond).
        IF lt_basecond IS NOT INITIAL.
          LOOP AT lt_basecond ASSIGNING FIELD-SYMBOL(<fs_cond>) WHERE
          billingdocument = <fs_key>-invoiceno
          AND billingdocumentitem = <fs_key>-invoiceitem.

            CASE <fs_cond>-conditiontype.
              WHEN 'ZPR0' OR 'ZFR1' OR 'ZINS'.
                <fs_key>-invamt += <fs_cond>-conditionamount.
                <fs_key>-invcurr = custfield-transactioncurrency.
            ENDCASE.
          ENDLOOP.
          CLEAR lt_basecond[].
        ENDIF.

      ENDIF.

      <fs_key>-country =   ls_country-country.
      <fs_key>-invunit = custfield-itemweightunit.
      IF <fs_key>-invcurr IS INITIAL AND <fs_key>-invamt IS INITIAL.
        <fs_key>-invamt = '0.01'.
        <fs_key>-invcurr = 'INR'.
      ENDIF.

    ENDLOOP.

    CHECK ls_ceheck IS NOT INITIAL.
    MODIFY ENTITIES OF zr_advinv_head IN LOCAL MODE
          ENTITY _coo
            UPDATE SET FIELDS
            WITH VALUE #( FOR ls_adv_items IN lt_adv_items INDEX INTO lv_index (
                               %tky      = ls_adv_items-%tky
                                invqty = ls_adv_items-invqty
                                invunit = ls_adv_items-invunit
                                invamt = ls_adv_items-invamt
                                invcurr = ls_adv_items-invcurr
                                country = ls_adv_items-country ) ).

  ENDMETHOD.

ENDCLASS.

CLASS lhc__epcg DEFINITION INHERITING FROM cl_abap_behavior_handler.

  PRIVATE SECTION.

    METHODS setdefaultvalues_epcg FOR DETERMINE ON MODIFY
      IMPORTING keys FOR _epcg~setdefaultvalues_epcg.

ENDCLASS.

CLASS lhc__epcg IMPLEMENTATION.

  METHOD setdefaultvalues_epcg.

    DATA : ls_ceheck(1) TYPE c.

    READ ENTITIES OF zr_advinv_head IN LOCAL MODE
      ENTITY _epcg
      FIELDS ( headid itemid invqty invunit invamt invcurr )
      WITH CORRESPONDING #( keys )
      RESULT DATA(lt_adv_items)
      FAILED DATA(read_failed).

    CHECK lt_adv_items IS NOT INITIAL.

    CLEAR ls_ceheck .
    LOOP AT lt_adv_items ASSIGNING FIELD-SYMBOL(<fs_key>).

      SELECT SINGLE * FROM  i_billingdocumentitem
      WHERE billingdocument = @<fs_key>-invoiceno
      AND billingdocumentitem = @<fs_key>-invoiceitem
      INTO @DATA(custfield).

      IF <fs_key>-invqty IS INITIAL.
        ls_ceheck = 'X'.
        <fs_key>-invqty =  custfield-itemnetweight.
      ENDIF.

      IF <fs_key>-invamt IS INITIAL.
        ls_ceheck = 'X'.
*        <fs_key>-invamt = custfield-netamount.

        SELECT * FROM i_billingdocitemprcgelmntbasic
        WHERE billingdocument = @<fs_key>-invoiceno
        AND billingdocumentitem = @<fs_key>-invoiceitem
        INTO TABLE @DATA(lt_basecond).
        IF lt_basecond IS NOT INITIAL.
          LOOP AT lt_basecond ASSIGNING FIELD-SYMBOL(<fs_cond>) WHERE
          billingdocument = <fs_key>-invoiceno
          AND billingdocumentitem = <fs_key>-invoiceitem.

            CASE <fs_cond>-conditiontype.
              WHEN 'ZPR0' OR 'ZFR1' OR 'ZINS'.
                <fs_key>-invamt += <fs_cond>-conditionamount.
                <fs_key>-invcurr = custfield-transactioncurrency.
                <fs_key>-advamt += <fs_cond>-conditionamount.
                <fs_key>-advcurr = custfield-transactioncurrency.
            ENDCASE.
          ENDLOOP.
          CLEAR lt_basecond[].
        ENDIF.
      ENDIF.


      <fs_key>-invunit = custfield-itemweightunit.
      IF <fs_key>-invcurr IS INITIAL AND <fs_key>-invamt IS INITIAL.
        <fs_key>-invamt = '0.01'.
        <fs_key>-invcurr = 'USD'.
      ENDIF.
      <fs_key>-invamtfc = <fs_key>-invamt.
      <fs_key>-invcurrfc = <fs_key>-invcurr.

      SELECT SINGLE * FROM i_billingdocumentbasic
      WHERE billingdocument = @<fs_key>-invoiceno
      INTO @DATA(ls_exch).

      <fs_key>-invamt_inr = <fs_key>-invamt * ls_exch-yy1_shippingbillexchan_bdh.
      <fs_key>-invamt_inrc  = 'INR'.
    ENDLOOP.

    CHECK ls_ceheck IS NOT INITIAL.
    MODIFY ENTITIES OF zr_advinv_head IN LOCAL MODE
          ENTITY _epcg
            UPDATE SET FIELDS
            WITH VALUE #( FOR ls_adv_items IN lt_adv_items INDEX INTO lv_index (
                               %tky      = ls_adv_items-%tky
                                invqty = ls_adv_items-invqty
                                invunit = ls_adv_items-invunit
                                invamt = ls_adv_items-invamt
                                invcurr = ls_adv_items-invcurr
                                advamt = ls_adv_items-advamt
                                advcurr = ls_adv_items-advcurr
                                invamt_inrc = ls_adv_items-invamt_inrc
                                invamt_inr = ls_adv_items-invamt_inr
                                invcurrfc = ls_adv_items-invcurrfc
                                invamtfc = ls_adv_items-invamtfc
                                 ) ).

  ENDMETHOD.

ENDCLASS.

CLASS lhc__adv_item DEFINITION INHERITING FROM cl_abap_behavior_handler.

  PRIVATE SECTION.
    DATA : ls_final   LIKE LINE OF zbp_r_advinv_head=>it_final.

    METHODS setdefaultvalues FOR DETERMINE ON MODIFY
      IMPORTING keys FOR _adv_item~setdefaultvalues.

ENDCLASS.

CLASS lhc__adv_item IMPLEMENTATION.

  METHOD setdefaultvalues.
    DATA : ls_ceheck(1) TYPE c.

    READ ENTITIES OF zr_advinv_head IN LOCAL MODE
      ENTITY _adv_item
      FIELDS ( headid itemid invqty invunit invamt invcurr )
      WITH CORRESPONDING #( keys )
      RESULT DATA(lt_adv_items)
      FAILED DATA(read_failed).

    CHECK lt_adv_items IS NOT INITIAL.

    CLEAR ls_ceheck .
    LOOP AT lt_adv_items ASSIGNING FIELD-SYMBOL(<fs_key>).

      SELECT SINGLE * FROM  i_billingdocumentitem
      WHERE billingdocument = @<fs_key>-invoiceno
      AND billingdocumentitem = @<fs_key>-invoiceitem
      INTO @DATA(custfield).

      IF <fs_key>-invqty IS INITIAL.
        ls_ceheck = 'X'.
        <fs_key>-invqty =  custfield-itemnetweight.
        <fs_key>-advqty = custfield-itemnetweight.
      ENDIF.

      IF <fs_key>-invamt IS INITIAL.
        ls_ceheck = 'X'.
        SELECT * FROM i_billingdocitemprcgelmntbasic
        WHERE billingdocument = @<fs_key>-invoiceno
        AND billingdocumentitem = @<fs_key>-invoiceitem
        INTO TABLE @DATA(lt_basecond).
        IF lt_basecond IS NOT INITIAL.
          LOOP AT lt_basecond ASSIGNING FIELD-SYMBOL(<fs_cond>) WHERE
          billingdocument = <fs_key>-invoiceno
          AND billingdocumentitem = <fs_key>-invoiceitem.
            CASE <fs_cond>-conditiontype.
              WHEN 'ZPR0' OR 'ZFR1' OR 'ZINS'.
                <fs_key>-invamt += <fs_cond>-conditionamount.
                <fs_key>-invcurr = custfield-transactioncurrency.
            ENDCASE.
          ENDLOOP.
          CLEAR lt_basecond[].
        ENDIF.
      ENDIF.

      IF  <fs_key>-invamt IS INITIAL.
        <fs_key>-invcurr = ''.
      ENDIF.

      IF <fs_key>-invcurr IS INITIAL AND <fs_key>-invamt IS INITIAL.
        <fs_key>-invamt = '0.01'.
        <fs_key>-invcurr = 'USD'.
      ENDIF.

      SELECT SINGLE * FROM i_billingdocumentbasic
      WHERE billingdocument = @<fs_key>-invoiceno
      INTO @DATA(ls_exch).

      <fs_key>-invamtfc = <fs_key>-invamt.
      <fs_key>-invcurrfc = <fs_key>-invcurr.
      <fs_key>-advamt = <fs_key>-invamt * ls_exch-yy1_shippingbillexchan_bdh.
      <fs_key>-advcurr = 'INR'.
      <fs_key>-invunit = custfield-itemweightunit.
      <fs_key>-advunit = custfield-itemweightunit.

*** BOC HC Recommended Madan sir 01.07.2025
      <fs_key>-invamt  = custfield-netamount.
      <fs_key>-invcurr = custfield-transactioncurrency.
*** EOC HC Recommended Madan sir 01.07.2025

    ENDLOOP.

    CHECK ls_ceheck IS NOT INITIAL.
    MODIFY ENTITIES OF zr_advinv_head IN LOCAL MODE
          ENTITY _adv_item
            UPDATE SET FIELDS
            WITH VALUE #( FOR ls_adv_items IN lt_adv_items INDEX INTO lv_index (
                               %tky      = ls_adv_items-%tky
                                invqty = ls_adv_items-invqty
                                invunit = ls_adv_items-invunit
                                invamt = ls_adv_items-invamt
                                invcurr = ls_adv_items-invcurr
                                advunit = ls_adv_items-advunit
                                advqty =  ls_adv_items-advqty
                                advcurr = ls_adv_items-advcurr
                                advamt = ls_adv_items-advamt
                                invcurrfc = ls_adv_items-invcurrfc
                                invamtfc  = ls_adv_items-invamtfc
                                ) ).



    CHECK sy-subrc IS INITIAL.

  ENDMETHOD.

ENDCLASS.

CLASS lhc_zr_advinv_head DEFINITION INHERITING FROM cl_abap_behavior_handler.

  PUBLIC SECTION.
    DATA : ls_final   LIKE LINE OF zbp_r_advinv_head=>it_final.

  PRIVATE SECTION.

    METHODS get_instance_authorizations FOR INSTANCE AUTHORIZATION
      IMPORTING keys REQUEST requested_authorizations FOR zr_advinv_head RESULT result.

    METHODS get_instance_features FOR INSTANCE FEATURES
      IMPORTING keys REQUEST requested_features FOR zr_advinv_head RESULT result.

    METHODS submit FOR MODIFY
      IMPORTING keys FOR ACTION zr_advinv_head~submit RESULT result.

    METHODS numberrange FOR DETERMINE ON SAVE
      IMPORTING keys FOR zr_advinv_head~numberrange.
    METHODS submit1 FOR MODIFY
      IMPORTING keys FOR ACTION zr_advinv_head~submit1.

    METHODS get_global_authorizations FOR GLOBAL AUTHORIZATION
      IMPORTING REQUEST requested_authorizations FOR zr_advinv_head RESULT result.
    METHODS unsubmit FOR MODIFY
      IMPORTING keys FOR ACTION _adv_head~unsubmit RESULT result.


ENDCLASS.

CLASS lhc_zr_advinv_head IMPLEMENTATION.

  METHOD get_instance_authorizations.

    READ ENTITIES OF zr_advinv_head IN LOCAL MODE
            ENTITY zr_advinv_head
            ALL FIELDS WITH CORRESPONDING #( keys )
            RESULT DATA(data_read)
            FAILED failed.

    CHECK data_read IS NOT INITIAL.

    LOOP AT data_read INTO DATA(ls_data_read).

      result = VALUE #( (  billingdocument     = ls_data_read-billingdocument
                           billingdocumentitem = ls_data_read-billingdocumentitem
                           %update             = COND #( WHEN ls_data_read-status = 'Submitted'
                                                         THEN if_abap_behv=>auth-unauthorized
                                                         ELSE if_abap_behv=>auth-allowed )
                           %delete             = COND #( WHEN ls_data_read-status = 'Submitted'
                                                         THEN if_abap_behv=>auth-unauthorized
                                                         ELSE if_abap_behv=>auth-allowed )
                                                          ) ).

      result = VALUE #( (  billingdocument     = ls_data_read-billingdocument
                           billingdocumentitem = ls_data_read-billingdocumentitem
                           %action-unsubmit             = COND #( WHEN ls_data_read-status = 'Submitted'
                                                         THEN if_abap_behv=>auth-allowed
                                                         ELSE if_abap_behv=>auth-unauthorized ) ) ).

    ENDLOOP..

  ENDMETHOD.

  METHOD get_instance_features.

    READ ENTITIES OF zr_advinv_head IN LOCAL MODE
              ENTITY zr_advinv_head
              ALL FIELDS WITH CORRESPONDING #( keys )
              RESULT DATA(data_read)
              FAILED failed.

    CHECK data_read IS NOT INITIAL.

    LOOP AT data_read INTO DATA(ls_data_read).

      result = VALUE #( (  %action-submit = COND #( WHEN ls_data_read-status = 'Submitted'
                                                     THEN if_abap_behv=>fc-o-enabled
                                                     ELSE if_abap_behv=>fc-o-disabled ) ) ).
    ENDLOOP.

  ENDMETHOD.

  METHOD submit.

  ENDMETHOD.

  METHOD numberrange.
  ENDMETHOD.

  METHOD submit1.

    READ ENTITIES OF zr_advinv_head IN LOCAL MODE
              ENTITY zr_advinv_head
               ALL FIELDS WITH CORRESPONDING #( keys )
              RESULT DATA(data_read)
              FAILED failed.

    LOOP AT data_read ASSIGNING FIELD-SYMBOL(<fs_key>).
      ls_final-invoice_no         = <fs_key>-billingdocument.
      ls_final-invoice_item       = <fs_key>-billingdocumentitem.
      ls_final-status             = 'Submitted'.
      ls_final-invamtinr          = <fs_key>-billingamountinr.
      ls_final-invamtusd          = <fs_key>-billingamount.
      ls_final-documentcurrency   = <fs_key>-billingamountcurrency.
      ls_final-orderquantity      = <fs_key>-billingquantity.
      ls_final-headid             = <fs_key>-headid.
      ls_final-orderquantityunit  = <fs_key>-billingquantityunit.
      APPEND ls_final TO zbp_r_advinv_head=>it_final.
      CLEAR: ls_final.
    ENDLOOP.

  ENDMETHOD.

  METHOD get_global_authorizations.
*    IF sy-uname NE 'CB9980000010'.
*      IF requested_authorizations-%update =  if_abap_behv=>mk-on.
*        result-%action-unsubmit = if_abap_behv=>auth-unauthorized.
*      ENDIF.
*    ENDIF.
  ENDMETHOD.


  METHOD unsubmit.

    READ ENTITIES OF zr_advinv_head IN LOCAL MODE
              ENTITY zr_advinv_head
               ALL FIELDS WITH CORRESPONDING #( keys )
              RESULT DATA(data_read)
              FAILED failed.

    LOOP AT data_read ASSIGNING FIELD-SYMBOL(<fs_key>).
      ls_final-invoice_no         = <fs_key>-billingdocument.
      ls_final-invoice_item       = <fs_key>-billingdocumentitem.
      ls_final-status             = ''.
      ls_final-invamtinr          = <fs_key>-billingamountinr.
      ls_final-invamtusd          = <fs_key>-billingamount.
      ls_final-documentcurrency   = <fs_key>-billingamountcurrency.
      ls_final-orderquantity      = <fs_key>-billingquantity.
      ls_final-headid             = <fs_key>-headid.
      ls_final-orderquantityunit  = <fs_key>-billingquantityunit.
      APPEND ls_final TO zbp_r_advinv_head=>it_final.
      CLEAR: ls_final.
    ENDLOOP.

  ENDMETHOD.

ENDCLASS.

CLASS lsc_zr_advinv_head DEFINITION INHERITING FROM cl_abap_behavior_saver.
  PROTECTED SECTION.

    METHODS save_modified REDEFINITION.

    METHODS cleanup_finalize REDEFINITION.

ENDCLASS.

CLASS lsc_zr_advinv_head IMPLEMENTATION.

  METHOD save_modified.

    IF zbp_r_advinv_head=>it_final IS NOT INITIAL.
      LOOP AT zbp_r_advinv_head=>it_final ASSIGNING FIELD-SYMBOL(<fs_final>).
        MODIFY ztt_advinv_head FROM @<fs_final>.
      ENDLOOP.
    ENDIF.
  ENDMETHOD.

  METHOD cleanup_finalize.
  ENDMETHOD.

ENDCLASS.

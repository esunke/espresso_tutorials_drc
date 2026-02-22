class ZCL_EDOC_ADAPTOR_HU_ADD_MAIL definition
  public
  final
  create public .

public section.

  interfaces IF_BADI_INTERFACE .
  interfaces IF_EDOC_ADAPTOR .
protected section.
private section.
ENDCLASS.



CLASS ZCL_EDOC_ADAPTOR_HU_ADD_MAIL IMPLEMENTATION.


  method IF_EDOC_ADAPTOR~CHANGE_EDOCUMENT_TYPE.
  endmethod.


  method IF_EDOC_ADAPTOR~GET_VARIABLE_KEY.
  endmethod.


  METHOD if_edoc_adaptor~is_relevant.

    DATA: ls_fi_invoice TYPE edoc_src_data_fi_invoice,
          ls_sd_invoice TYPE edoc_src_data_sd_invoice.

    FIELD-SYMBOLS: <ls_source_data> TYPE any.

    CASE io_source->mv_source_type.

      WHEN 'FI_INVOICE'.
        ASSIGN ls_fi_invoice TO <ls_source_data>.
        io_source->get_data( IMPORTING es_data = <ls_source_data> ).

        IF ls_fi_invoice-document_header-blart = 'RV'.
          cx_relevant = abap_true.
        ELSE.
          cx_relevant = abap_true.
        ENDIF.

      WHEN 'SD_INVOICE'.
        ASSIGN ls_sd_invoice TO <ls_source_data>.
        io_source->get_data( IMPORTING es_data = <ls_source_data> ).

        IF ls_sd_invoice-document_header-blart = 'RV'.
          cx_relevant = abap_true.
        ELSE.
          cx_relevant = abap_true.
        ENDIF.

    ENDCASE.
  ENDMETHOD.


  method IF_EDOC_ADAPTOR~SET_FIX_VALUES.
  endmethod.


  METHOD if_edoc_adaptor~set_output_data.
    DATA output_hu TYPE edo_hu_i30_manage_invoice_requ.
    DATA output_ro TYPE edo_ro_invoice_type.
    DATA ls_add_data TYPE edo_hu_i30_additional_data_typ.
    DATA lt_add_data TYPE edo_hu_i30_additional_data_tab.

    DATA: lv_vbeln TYPE vbrk-vbeln,
          lv_xblnr TYPE vbrk-xblnr.


    " Ticket: SAPDEV-11001
    DATA : lv_vbrk TYPE vbrk,
           gt_komv TYPE TABLE OF komv,
           gt_vbpa TYPE TABLE OF vbpavb,
           gt_vbrk TYPE TABLE OF vbrkvb,
           gt_vbrp TYPE TABLE OF vbrpvb.

    DATA ls_vbrk TYPE vbrk.   " Header-Struktur




    IF iv_interface_id = 'HU_INV_MANAGE_REQUEST'.
      " Load output_hu data
      output_hu = cs_output_data.
      " set the additional mail field
      ls_add_data-data_name            = 'Z00001_EMAIL'.
      ls_add_data-data_description     = 'Zusätzliche E-Mailadresse'.
      ls_add_data-data_value           = 'name@domain.de'.

      APPEND ls_add_data TO lt_add_data.

      output_hu-invoice_data-invoice_main-choice-invoice-invoice_head-invoice_detail-additional_invoice_data = lt_add_data.

      cs_output_data = output_hu.
    ENDIF.




    IF iv_interface_id = 'RO_SENDUBL_REQUEST'.
      " Load output data
      output_ro = cs_output_data.

      lv_vbrk-vbeln =  output_ro-id-base-base-content.

      CALL FUNCTION 'RV_INVOICE_DOCUMENT_READ'
        EXPORTING
          konv_read = ' '
          vbrk_i    = lv_vbrk
        TABLES
          xkomv     = gt_komv
          xvbpa     = gt_vbpa
          xvbrk     = gt_vbrk
          xvbrp     = gt_vbrp.
      IF sy-subrc <> 0.
        RETURN.
      ENDIF.

      DATA: wa_vbrk_ro TYPE vbrk.
      LOOP AT gt_vbrk INTO wa_vbrk_ro.
        IF wa_vbrk_ro-xblnr IS NOT INITIAL.
          output_ro-id-base-base-content = wa_vbrk_ro-xblnr.
        ELSE.
          output_ro-id-base-base-content = ' '.
        ENDIF.
      ENDLOOP.

      cs_output_data = output_ro.
    ENDIF.

  ENDMETHOD.


  method IF_EDOC_ADAPTOR~SET_VALUE_MAPPING.
  endmethod.
ENDCLASS.

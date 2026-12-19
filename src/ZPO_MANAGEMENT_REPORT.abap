
REPORT ZPO_MANAGEMENT_REPORT NO STANDARD PAGE HEADING.

TYPE-POOLS: slis.

TYPES: BEGIN OF ty_po,
         ebeln TYPE ekko-ebeln,
         ebelp TYPE ekpo-ebelp,
         lifnr TYPE ekko-lifnr,
         name1 TYPE lfa1-name1,
         bukrs TYPE ekko-bukrs,
         bedat TYPE ekko-bedat,
         matnr TYPE ekpo-matnr,
         txz01 TYPE ekpo-txz01,
         menge TYPE ekpo-menge,
         meins TYPE ekpo-meins,
         netpr TYPE ekpo-netpr,
         netwr TYPE ekpo-netwr,
         waers TYPE ekko-waers,
         peinh TYPE ekpo-peinh,
       END OF ty_po.

DATA: gt_po TYPE STANDARD TABLE OF ty_po,
      gs_po TYPE ty_po.

DATA: gt_fieldcat TYPE slis_t_fieldcat_alv,
      gs_fieldcat TYPE slis_fieldcat_alv,
      gs_layout   TYPE slis_layout_alv.

DATA: gt_sort TYPE slis_t_sortinfo_alv,
      gs_sort TYPE slis_sortinfo_alv.

DATA: gv_ebeln TYPE ekko-ebeln,
      gv_lifnr TYPE ekko-lifnr.

SELECT-OPTIONS:
  s_ebeln FOR gv_ebeln,
  s_lifnr FOR gv_lifnr.

START-OF-SELECTION.

  PERFORM get_po_data.

PERFORM build_fieldcat.

IF gt_po IS NOT INITIAL.

  gs_layout-zebra = 'X'.
  gs_layout-colwidth_optimize = 'X'.

  CLEAR gs_sort.
  gs_sort-fieldname = 'EBELN'.
  gs_sort-up = 'X'.
  APPEND gs_sort TO gt_sort.

  CLEAR gs_sort.
  gs_sort-fieldname = 'EBELP'.
  gs_sort-up = 'X'.
  APPEND gs_sort TO gt_sort.

  CALL FUNCTION 'REUSE_ALV_GRID_DISPLAY'
    EXPORTING
      i_callback_program = sy-repid
      is_layout           = gs_layout
      it_fieldcat         = gt_fieldcat
      it_sort             = gt_sort
    TABLES
      t_outtab            = gt_po
    EXCEPTIONS
      program_error       = 1
      OTHERS              = 2.

  IF sy-subrc <> 0.
    MESSAGE 'Error displaying ALV report' TYPE 'I'.
  ENDIF.

ELSE.

  WRITE: / 'No purchase orders found'.

ENDIF.

FORM get_po_data.

  SELECT h~ebeln
         i~ebelp
         h~lifnr
         v~name1
         h~bukrs
         h~bedat
         i~matnr
         i~txz01
         i~menge
         i~meins
         i~netpr
         i~netwr
         h~waers
         i~peinh
    INTO TABLE gt_po
    FROM ekko AS h
    INNER JOIN ekpo AS i
      ON h~ebeln = i~ebeln
    INNER JOIN lfa1 AS v
      ON h~lifnr = v~lifnr
    WHERE h~ebeln IN s_ebeln
      AND h~lifnr IN s_lifnr.

ENDFORM.

FORM build_fieldcat.

  REFRESH gt_fieldcat.

  PERFORM add_fieldcat USING 'EBELN' 'Purchase Order'.
  PERFORM add_fieldcat USING 'EBELP' 'Item'.
  PERFORM add_fieldcat USING 'LIFNR' 'Supplier Number'.
  PERFORM add_fieldcat USING 'NAME1' 'Supplier Name'.
  PERFORM add_fieldcat USING 'BUKRS' 'Company Code'.
  PERFORM add_fieldcat USING 'BEDAT' 'PO Date'.
  PERFORM add_fieldcat USING 'MATNR' 'Material'.
  PERFORM add_fieldcat USING 'TXZ01' 'Material Description'.
  PERFORM add_fieldcat USING 'MENGE' 'Quantity'.
  PERFORM add_fieldcat USING 'MEINS' 'Unit'.
  PERFORM add_fieldcat USING 'NETPR' 'Net Price'.
  PERFORM add_fieldcat USING 'NETWR' 'Total Item Value'.
  PERFORM add_fieldcat USING 'WAERS' 'Currency'.
  PERFORM add_fieldcat USING 'PEINH' 'Pricing Unit'.

ENDFORM.


FORM add_fieldcat USING p_fieldname LIKE gs_fieldcat-fieldname
                        p_text      LIKE gs_fieldcat-seltext_m.

  CLEAR gs_fieldcat.

  gs_fieldcat-fieldname = p_fieldname.
  gs_fieldcat-seltext_m = p_text.
  gs_fieldcat-outputlen = 20.

  APPEND gs_fieldcat TO gt_fieldcat.

ENDFORM.
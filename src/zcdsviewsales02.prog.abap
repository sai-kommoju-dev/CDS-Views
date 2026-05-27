
REPORT zcdsviewsales02.

PARAMETERS p_vb TYPE vbeln_va.

START-OF-SELECTION.
  SELECT FROM zcdsviewdemo04( p_vbeln = @p_vb )
         FIELDS vbeln,
                erdat,
                vkorg
  INTO TABLE @DATA(lt_sales).
  IF sy-subrc EQ 0.
    cl_demo_output=>display( lt_sales ).
  ELSE.
    MESSAGE 'No data found' TYPE 'I'.
  ENDIF.

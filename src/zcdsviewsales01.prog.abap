REPORT ZCDSVIEWSALES01.

SELECT FROM zcdsviewdemo03
       FIELDS vbeln,
              erdat,
              vkorg,
              posnr,
              matnr
        INTO TABLE @DATA(lt_sales).
  IF sy-subrc EQ 0.
    cl_demo_output=>display( lt_sales ).
   ELSE.
     Message 'NO Data found' TYPE 'I'.
  ENDIF.

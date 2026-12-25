CLASS zcl_trvrev_reader_ma DEFINITION
  PUBLIC
  FINAL
  CREATE PUBLIC.

  PUBLIC SECTION.

    TYPES:
      tt_review TYPE STANDARD TABLE OF zi_travel_review_ma
        WITH EMPTY KEY,

      tt_summary TYPE STANDARD TABLE OF zi_travel_review_sum_ma
        WITH EMPTY KEY.

    METHODS get_all
      RETURNING VALUE(rt_reviews) TYPE tt_review.

    METHODS get_by_status
      IMPORTING
        iv_status TYPE zde_trvstat_ma
      RETURNING
        VALUE(rt_reviews) TYPE tt_review.

    METHODS get_over_budget
      RETURNING VALUE(rt_reviews) TYPE tt_review.

    METHODS get_summary
      RETURNING VALUE(rt_summary) TYPE tt_summary.

ENDCLASS.

CLASS zcl_trvrev_reader_ma IMPLEMENTATION.

  METHOD get_all.

    SELECT FROM zi_travel_review_ma
      FIELDS *
      ORDER BY ReviewNo
      INTO TABLE @rt_reviews.

  ENDMETHOD.


  METHOD get_by_status.

    SELECT FROM zi_travel_review_ma
      FIELDS *
      WHERE Status = @iv_status
      ORDER BY ReviewNo
      INTO TABLE @rt_reviews.

  ENDMETHOD.


  METHOD get_over_budget.

    SELECT FROM zi_travel_review_ma
      FIELDS *
      WHERE BudgetLimitControl = 'OVER_BUDGET'
      ORDER BY ReviewNo
      INTO TABLE @rt_reviews.

  ENDMETHOD.


  METHOD get_summary.

    SELECT FROM zi_travel_review_sum_ma
      FIELDS *
      ORDER BY TrvSumStatus, TrvSumCurrencyCode
      INTO TABLE @rt_summary.

  ENDMETHOD.

ENDCLASS.

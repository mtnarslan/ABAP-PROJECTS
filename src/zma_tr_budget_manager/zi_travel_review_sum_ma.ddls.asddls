@AccessControl.authorizationCheck: #NOT_REQUIRED
@EndUserText.label: 'Travel Review Sum CDS view entity'

define view entity ZI_TRAVEL_REVIEW_SUM_MA
  as select from ZI_TRAVEL_REVIEW_MA as TrvReviewSum
{
  key  TrvReviewSum.Status       as TrvSumStatus,
  key  TrvReviewSum.CurrencyCode as TrvSumCurrencyCode,
     
      
      count(*) as  ReviewCount,
      @Semantics.amount.currencyCode: 'TrvSumCurrencyCode'
      sum(TrvReviewSum.BudgetLimit) as TotalBudgetLimit,
      
      @Semantics.amount.currencyCode: 'TrvSumCurrencyCode'
      sum(TrvReviewSum.TravelTotalPrice) as TotalTravelValue,
      
      @Semantics.amount.currencyCode: 'TrvSumCurrencyCode'
      min(TrvReviewSum.BudgetLimit) as  LowestBudgetLimit,
      
      @Semantics.amount.currencyCode: 'TrvSumCurrencyCode'
      max(TrvReviewSum.BudgetLimit) as HighestBudgetLimit
     

}

group by TrvReviewSum.Status,
         TrvReviewSum.CurrencyCode
         
having count( * ) >= 2
        

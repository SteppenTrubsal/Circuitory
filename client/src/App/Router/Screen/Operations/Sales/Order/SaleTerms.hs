module App.Router.Screen.Operations.Sales.Order.SaleTerms (saleTerms) where

import           App.Router.Screen.Operations.Sales.Order.Props
import           App.Router.Screen.Operations.Sales.Order.SaleTerms.Action
import           App.Router.Screen.Operations.Sales.Order.SaleTerms.Model  (SaleTermsModel, initSaleTermsModel)
import           App.Router.Screen.Operations.Sales.Order.SaleTerms.Update (updateSaleTerms)
import           App.Router.Screen.Operations.Sales.Order.SaleTerms.View   (viewSaleTerms)
import           App.Type

import           Miso.Types                                                (Component (..), component)


saleTerms :: C OrderSectionProps SaleTermsModel SaleTermsAct
saleTerms = (component initSaleTermsModel updateSaleTerms viewSaleTerms)
  { mount = Just Load
  , onPropsChanged = Just (\_ _ -> Load)
  }

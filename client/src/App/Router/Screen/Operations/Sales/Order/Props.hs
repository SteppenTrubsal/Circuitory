module App.Router.Screen.Operations.Sales.Order.Props where

import           Protocol         (DocumentNumber)
import           Protocol.Session (Me)


data OrderProps = OrderProps
  { orderNumber :: DocumentNumber
  , viewer      :: Me
  }
  deriving (Eq)

data OrderSectionProps = OrderSectionProps
  { sectionNumber  :: DocumentNumber
  , actionsEnabled :: Bool
  }
  deriving (Eq)

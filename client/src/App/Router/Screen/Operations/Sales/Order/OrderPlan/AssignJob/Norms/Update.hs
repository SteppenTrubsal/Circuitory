module App.Router.Screen.Operations.Sales.Order.OrderPlan.AssignJob.Norms.Update where

import           App.Router.Screen.Operations.Sales.Order.OrderPlan.AssignJob.Norms.Action
import           App.Router.Screen.Operations.Sales.Order.OrderPlan.AssignJob.Norms.Model
import           App.Type
import           App.Utility

import           Control.Lens                                                              ((.=))

import           Miso.Effect                                                               (getProps, io)


updateNorms :: NormsAct -> E BomAddress NormsModel NormsAct
updateNorms Load = do
  address <- getProps
  norms .= Loading
  io (Received <$> readApi (bomPath address))

updateNorms (Received reply) = do
  handleAccess reply
  norms .= either Failed Loaded reply

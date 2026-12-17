module App.Router.Screen.Operations.Check.CheckTarget.Update where

import           App.Router.Screen.Operations.Check.CheckTarget.Action
import           App.Router.Screen.Operations.Check.CheckTarget.Model
import           App.Type
import           App.Utility

import           Control.Lens                                          ((.=))

import           Miso.Effect                                           (getProps, io)


updateCheckTarget :: CheckTargetAct -> E WorkRoute CheckTargetModel CheckTargetAct
updateCheckTarget Load = do
  target <- getProps
  checkTarget .= Loading
  io (Received <$> readApi (checkUrl target))

updateCheckTarget (Received reply) = do
  handleAccess reply
  checkTarget .= either Failed Loaded reply

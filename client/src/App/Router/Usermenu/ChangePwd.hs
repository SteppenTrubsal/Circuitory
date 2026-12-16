module App.Router.Usermenu.ChangePwd where

import           App.Router.Usermenu.ChangePwd.Action
import           App.Router.Usermenu.ChangePwd.Model
import           App.Router.Usermenu.ChangePwd.Update
import           App.Router.Usermenu.ChangePwd.View
import           App.Type.Miso

import           Miso.Types

changePasswd :: C () ChangePwdModel PasswordChangeAction
changePasswd = component initChangePwdModel updatePassword viewChangePwd

module Class where
import           Network.Wai

class HasHttp env where
  getApplication :: env -> Application

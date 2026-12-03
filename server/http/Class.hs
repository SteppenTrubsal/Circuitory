module Class where
import           Network.Wai

class Monad m => HasHttp m where
  getApplication :: m Application

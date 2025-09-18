#!groovy
import jenkins.model.*
import hudson.security.*

def instance = Jenkins.getInstance()

println "--> creating local user 'admin'"

// create admin user (change these values for production)
def hudsonRealm = new HudsonPrivateSecurityRealm(false)
hudsonRealm.createAccount("admin","Admin@123")
instance.setSecurityRealm(hudsonRealm)

// set authorization strategy (Full control for logged in users)
def strategy = new FullControlOnceLoggedInAuthorizationStrategy()
instance.setAuthorizationStrategy(strategy)

instance.save()
println "--> admin user created (username: admin, password: Admin@123)"


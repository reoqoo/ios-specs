Pod::Spec.new do |spec|
  spec.name                  = 'GWIoTApi'
  spec.version               = '2.0.0.11-OEM'
  spec.summary               = 'GWIoT cross-platform unified API framework for iOS'
  spec.homepage              = 'https://github.com/reoqoo/gwiotapi.git'
  spec.license               = { :type => 'Commercial', :text => 'Copyright Gwell. All rights reserved.' }
  spec.authors               = { 'Gwell' => 'ios@gwell.cc' }
  spec.source                = {
    :http => 'https://nexus-repo1.gwell.cc/repository/ios/GWIoTApi/GWIoTApi-2.0.0.11-OEM.zip',
    :type => 'zip',
    :sha256 => '2b8dcf4a323864f636ec83b168621165788cbc6047f59a4f5f31e01490bbb407'
  }
  spec.ios.deployment_target = '15.0'
  spec.static_framework      = true
  spec.vendored_frameworks   = 'GWIoTApi.xcframework'
  spec.resources             = ['compose-resources']
  spec.libraries             = 'c++', 'sqlite3'
end

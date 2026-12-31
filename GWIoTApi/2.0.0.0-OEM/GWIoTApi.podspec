Pod::Spec.new do |spec|
  spec.name                  = 'GWIoTApi'
  spec.version               = '2.0.0.0-OEM'
  spec.summary               = 'GWIoT cross-platform unified API framework for iOS'
  spec.homepage              = 'https://github.com/reoqoo/gwiotapi.git'
  spec.license               = { :type => 'Commercial', :text => 'Copyright Gwell. All rights reserved.' }
  spec.authors               = { 'Gwell' => 'ios@gwell.cc' }
  spec.source                = {
    :http => 'https://nexus-repo1.gwell.cc/repository/ios/GWIoTApi/GWIoTApi-2.0.0.0-OEM.zip',
    :type => 'zip',
    :sha256 => 'f4469e2609141284835cbe5c2d243871b512ad8c32110a6ced4d146ff569d9f7'
  }
  spec.ios.deployment_target = '15.0'
  spec.static_framework      = true
  spec.vendored_frameworks   = 'GWIoTApi.xcframework'
  spec.resources             = ['compose-resources']
  spec.libraries             = 'c++', 'sqlite3'
end

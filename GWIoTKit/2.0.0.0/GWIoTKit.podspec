Pod::Spec.new do |s|
    s.name             = 'GWIoTKit'
    s.version          = '2.0.0.0'
    s.summary          = 'Frameworks of Gwell surveillances functions packaging'

    s.description      = 'Gwell surveillances functions packaging'
    s.homepage         = 'https://github.com/reoqoo/gwiotapi.git'
    s.author           = { 'Gwell' => 'ios@gwell.cc' }
    s.source           = {
        :http => "https://nexus-repo1.gwell.cc/repository/ios/GWIoTKit/Frameworks-#{s.version}.zip",
        :type => 'zip',
        :sha256 => '62ee35a3fd024d17339f9493142cf9a174852e686ee4cd360148a44f268e45c9'
    }
    s.ios.deployment_target = '15.0'
    s.static_framework = true
    s.libraries        = 'c++', 'xml2'
    s.pod_target_xcconfig = { 'EXCLUDED_ARCHS[sdk=iphonesimulator*]' => 'arm64' }
    s.user_target_xcconfig = { 'EXCLUDED_ARCHS[sdk=iphonesimulator*]' => 'arm64' }
    s.swift_versions = "5.1"

    s.frameworks = 'CoreAudio', 'AudioToolbox', 'VideoToolbox', 'CoreBluetooth', 'Combine'

    # 2.0+ 拆分后独立依赖 GWIoTApi（含 Umbrella XCFramework 与 Compose 资源）
    s.dependency 'GWIoTApi', '= 2.0.0.11-OEM'

    s.dependency 'SDWebImage', '~> 5.18.12'
    s.dependency 'lottie-ios', '~> 4.5.2'
    s.dependency 'SnapKit', '~> 5.7.1'
    s.dependency 'AFNetworking', '~> 4.0'
    s.dependency 'SSZipArchive', '~> 2.4.3'
    s.dependency 'Then', '~> 3.0.0'
    s.dependency 'R.swift', '~> 7.8.0'
    s.dependency 'CombineCocoa', '~> 0.4.1'
    s.dependency 'CombineExt', '~> 1.8.0'
    s.dependency 'Kingfisher', '~> 8'
    s.dependency 'CryptoSwift', '~> 1.8.3'
    s.dependency 'EmptyDataSet-Swift', '~> 5.0.0'
    s.dependency 'Codextended', '~> 0.3.0'
    s.dependency 'MJRefresh', '~> 3.7.9'
    s.dependency 'MBProgressHUD', '~> 1.2.0'
    s.dependency 'RTRootNavigationController', '~> 0.8.1'
    s.dependency 'Popover', '~> 1.3.0'
    s.dependency 'SwiftyJSON', '~> 5.0.2'
    s.dependency 'QCloudCore', '~> 6.5.1'
    s.dependency 'QCloudCOSXML', '~> 6.5.1'
    s.dependency 'QTEventBus', '~> 0.4.1'
    s.dependency 'ReactiveCocoa', '~> 12.0.0'
    s.dependency 'ReactiveSwift', '~> 7.2.1'
    s.dependency 'CZImagePreviewer'
    s.dependency 'FMDB', '~> 2.7.12'
    s.dependency 'Realm', '~> 20.0.3' # 数据库
    s.dependency 'RealmSwift', '~> 20.0.3' # 数据库
    s.dependency 'MMKV', '~> 2.2.4'
    s.dependency 'DeviceKit', '~> 5.10'

    s.subspec 'Core' do |ss|
        # 静态库统一用 xcframework 引入：由 CocoaPods 按 SupportedPlatform /
        # SupportedPlatformVariant 自动选切片。若改用 vendored_libraries 指向
        # **/*.a，会把 ios-arm64 与 ios-arm64-simulator 两份同名同架构(.a)
        # 同时收进来，触发 "libraries with conflicting names" 且可能静默链错平台。
        ss.vendored_frameworks = 'Frameworks/required_frameworks/**/*.framework', 
                                 'Frameworks/GWStatistics/**/*.xcframework',
                                 'Frameworks/gwxlog/**/*.xcframework',
                                 'Frameworks/xt-GWWebrtc/**/*.framework',
                                 'Frameworks/ASAisr/**/*.framework',
                                 'Frameworks/GWFFmpeg/**/*.xcframework',
                                 'Frameworks/curl/**/*.xcframework'

        # 仅 libp2p 是裸静态库（无 xcframework 包装）。
        # 不再声明：gw_openssl / gw-opencore-amr（1.14 起已合入 GWFFmpeg），
        #          IoTVideo（符号已内嵌进 required_frameworks/IoTVideo framework）
        ss.vendored_libraries = 'Frameworks/libp2p/**/*.a'

        ss.resource = 'Frameworks/**/*.bundle'
    end

    s.subspec 'RQIAPKit' do |ss|
        ss.vendored_frameworks = 'Frameworks/optional_frameworks/RQIAPKit/**/*.framework'
    end

    s.subspec 'ReoqooKit' do |ss|
        ss.vendored_frameworks = 'Frameworks/optional_frameworks/ReoqooKit/**/*.framework'
    end

    s.default_subspec = 'Core'

  end



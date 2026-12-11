Pod::Spec.new do |s|
  plugin_source = "ffmpeg_kit_flutter_min_gpl/Sources/ffmpeg_kit_flutter_min_gpl"

  s.name             = 'ffmpeg_kit_flutter_min_gpl'
  s.version          = '6.0.3'
  s.summary          = 'FFmpeg Kit for Flutter'
  s.description      = 'A Flutter plugin for running FFmpeg and FFprobe commands.'
  s.homepage         = 'https://github.com/arthenica/ffmpeg-kit'
  s.license          = { :file => '../LICENSE' }
  s.author           = { 'ARTHENICA' => 'open-source@arthenica.com' }

  s.platform            = :ios
  s.requires_arc        = true
  s.static_framework    = true

  s.source              = { :path => '.' }
  s.source_files        = "#{plugin_source}/**/*.{h,m}"
  s.public_header_files = "#{plugin_source}/include/**/*.h"

  # s.default_subspec = 'min-gpl'
  s.default_subspec = 'min-gpl-local'

  s.dependency          'Flutter'
  s.pod_target_xcconfig = {
    'DEFINES_MODULE' => 'YES',
    'EXCLUDED_ARCHS[sdk=iphonesimulator*]' => 'i386',
    'OTHER_CFLAGS' => '$(inherited) -ffile-prefix-map=$(PODS_ROOT)=. -ffile-prefix-map=$(SRCROOT)=.'
  }

  s.subspec 'min' do |ss|
    ss.source_files         = "#{plugin_source}/**/*.{h,m}"
    ss.public_header_files  = "#{plugin_source}/include/**/*.h"
    ss.dependency 'ffmpeg-kit-ios-min', "6.0"
    ss.ios.deployment_target = '12.1'
  end

  s.subspec 'min-lts' do |ss|
    ss.source_files         = "#{plugin_source}/**/*.{h,m}"
    ss.public_header_files  = "#{plugin_source}/include/**/*.h"
    ss.dependency 'ffmpeg-kit-ios-min', "6.0.LTS"
    ss.ios.deployment_target = '10'
  end

  s.subspec 'min-gpl' do |ss|
    ss.source_files         = "#{plugin_source}/**/*.{h,m}"
    ss.public_header_files  = "#{plugin_source}/include/**/*.h"
    ss.dependency 'ffmpeg-kit-ios-min-gpl', "6.0"
    ss.ios.deployment_target = '12.1'
  end

  s.subspec 'min-gpl-local' do |ss|
    ss.source_files         = "#{plugin_source}/**/*.{h,m}"
    ss.public_header_files  = "#{plugin_source}/include/**/*.h"
    # ss.dependency 'ffmpeg-kit-ios-min-gpl', "6.0"
    ss.ios.deployment_target = '12.1'
    ss.vendored_frameworks = 'ffmpeg_kit_flutter_min_gpl/Frameworks/ffmpeg-kit-ios-min-gpl/ffmpegkit.xcframework', 'ffmpeg_kit_flutter_min_gpl/Frameworks/ffmpeg-kit-ios-min-gpl/libavdevice.xcframework', 'ffmpeg_kit_flutter_min_gpl/Frameworks/ffmpeg-kit-ios-min-gpl/libavcodec.xcframework', 'ffmpeg_kit_flutter_min_gpl/Frameworks/ffmpeg-kit-ios-min-gpl/libavfilter.xcframework', 'ffmpeg_kit_flutter_min_gpl/Frameworks/ffmpeg-kit-ios-min-gpl/libavformat.xcframework', 'ffmpeg_kit_flutter_min_gpl/Frameworks/ffmpeg-kit-ios-min-gpl/libavutil.xcframework', 'ffmpeg_kit_flutter_min_gpl/Frameworks/ffmpeg-kit-ios-min-gpl/libswresample.xcframework', 'ffmpeg_kit_flutter_min_gpl/Frameworks/ffmpeg-kit-ios-min-gpl/libswscale.xcframework'
  end

  s.subspec 'min-gpl-lts' do |ss|
    ss.source_files         = "#{plugin_source}/**/*.{h,m}"
    ss.public_header_files  = "#{plugin_source}/include/**/*.h"
    ss.dependency 'ffmpeg-kit-ios-min-gpl', "6.0.LTS"
    ss.ios.deployment_target = '10'
  end

  s.subspec 'https' do |ss|
    ss.source_files         = "#{plugin_source}/**/*.{h,m}"
    ss.public_header_files  = "#{plugin_source}/include/**/*.h"
    ss.dependency 'ffmpeg-kit-ios-https', "6.0"
    ss.ios.deployment_target = '12.1'
  end

  s.subspec 'https-lts' do |ss|
    ss.source_files         = "#{plugin_source}/**/*.{h,m}"
    ss.public_header_files  = "#{plugin_source}/include/**/*.h"
    ss.dependency 'ffmpeg-kit-ios-https', "6.0.LTS"
    ss.ios.deployment_target = '10'
  end

  s.subspec 'https-gpl' do |ss|
    ss.source_files         = "#{plugin_source}/**/*.{h,m}"
    ss.public_header_files  = "#{plugin_source}/include/**/*.h"
    ss.dependency 'ffmpeg-kit-ios-https-gpl', "6.0"
    ss.ios.deployment_target = '12.1'
  end

  s.subspec 'https-gpl-lts' do |ss|
    ss.source_files         = "#{plugin_source}/**/*.{h,m}"
    ss.public_header_files  = "#{plugin_source}/include/**/*.h"
    ss.dependency 'ffmpeg-kit-ios-https-gpl', "6.0.LTS"
    ss.ios.deployment_target = '10'
  end

  s.subspec 'audio' do |ss|
    ss.source_files         = "#{plugin_source}/**/*.{h,m}"
    ss.public_header_files  = "#{plugin_source}/include/**/*.h"
    ss.dependency 'ffmpeg-kit-ios-audio', "6.0"
    ss.ios.deployment_target = '12.1'
  end

  s.subspec 'audio-lts' do |ss|
    ss.source_files         = "#{plugin_source}/**/*.{h,m}"
    ss.public_header_files  = "#{plugin_source}/include/**/*.h"
    ss.dependency 'ffmpeg-kit-ios-audio', "6.0.LTS"
    ss.ios.deployment_target = '10'
  end

  s.subspec 'video' do |ss|
    ss.source_files         = "#{plugin_source}/**/*.{h,m}"
    ss.public_header_files  = "#{plugin_source}/include/**/*.h"
    ss.dependency 'ffmpeg-kit-ios-video', "6.0"
    ss.ios.deployment_target = '12.1'
  end

  s.subspec 'video-lts' do |ss|
    ss.source_files         = "#{plugin_source}/**/*.{h,m}"
    ss.public_header_files  = "#{plugin_source}/include/**/*.h"
    ss.dependency 'ffmpeg-kit-ios-video', "6.0.LTS"
    ss.ios.deployment_target = '10'
  end

  s.subspec 'full' do |ss|
    ss.source_files         = "#{plugin_source}/**/*.{h,m}"
    ss.public_header_files  = "#{plugin_source}/include/**/*.h"
    ss.dependency 'ffmpeg-kit-ios-full', "6.0"
    ss.ios.deployment_target = '12.1'
  end

  s.subspec 'full-lts' do |ss|
    ss.source_files         = "#{plugin_source}/**/*.{h,m}"
    ss.public_header_files  = "#{plugin_source}/include/**/*.h"
    ss.dependency 'ffmpeg-kit-ios-full', "6.0.LTS"
    ss.ios.deployment_target = '10'
  end

  s.subspec 'full-gpl' do |ss|
    ss.source_files         = "#{plugin_source}/**/*.{h,m}"
    ss.public_header_files  = "#{plugin_source}/include/**/*.h"
    ss.dependency 'ffmpeg-kit-ios-full-gpl', "6.0"
    ss.ios.deployment_target = '12.1'
  end

  s.subspec 'full-gpl-lts' do |ss|
    ss.source_files         = "#{plugin_source}/**/*.{h,m}"
    ss.public_header_files  = "#{plugin_source}/include/**/*.h"
    ss.dependency 'ffmpeg-kit-ios-full-gpl', "6.0.LTS"
    ss.ios.deployment_target = '10'
  end

end

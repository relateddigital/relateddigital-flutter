#
# To learn more about a Podspec see http://guides.cocoapods.org/syntax/podspec.html.
# Run `pod lib lint relateddigital_flutter.podspec` to validate before publishing.
#
Pod::Spec.new do |s|
  s.name             = 'relateddigital_flutter'
  s.version          = '0.9.0'
  s.summary          = 'Related Digital Flutter SDK'
  s.description      = 'Related Digital Flutter SDK'
  s.homepage         = 'https://relateddigital.com'
  s.license          = { :file => '../LICENSE' }
  s.author           = { 'Related Digital' => 'developer@relateddigital.com' }
  s.source           = { :path => '.' }
  s.source_files = 'relateddigital_flutter/Sources/relateddigital_flutter/**/*.swift'
  s.dependency 'Flutter'
  # Keep these versions in sync with relateddigital_flutter/Package.swift.
  # VisilabsIOS 4.5.8 is not on CocoaPods trunk (read-only since 2 December 2026): apps that
  # still use CocoaPods must point to the Git tag in their Podfile. See README.
  s.dependency 'Euromsg', '2.8.8'
  s.dependency 'VisilabsIOS', '4.5.8'
  s.platform = :ios, '15.0'
  s.pod_target_xcconfig = { 'DEFINES_MODULE' => 'YES' }
  s.swift_version = '5.0'
end

Pod::Spec.new do |spec|
  spec.name             = 'UberSignature-Swift'
  spec.version          = '1.0.3'
  spec.license          = { :type => 'BSD' }
  spec.homepage         = 'https://github.com/uber/UberSignature'
  spec.author           = 'Uber'
  spec.summary          = 'Draw signatures in Swift.'
  spec.source           = { :git => 'https://github.com/uber/UberSignature.git', :tag => spec.version.to_s }
  spec.source_files     = 'Sources/Swift/**/*.swift'
  spec.framework        = 'CoreGraphics', 'Foundation', 'UIKit'
  spec.requires_arc     = true
  spec.ios.deployment_target = '13.0'
  spec.swift_version    = '5.0'
end

# Run with the CocoaPods Ruby environment (gem: xcodeproj).
# Adds SAF-155's two app-extension targets without hand-editing project.pbxproj.
require 'xcodeproj'

project = Xcodeproj::Project.open(File.expand_path('../../ios/Runner.xcodeproj', __dir__))
runner = project.targets.find { |target| target.name == 'Runner' }
monitor = project.targets.find { |target| target.name == 'ScreenTimeMonitor' }
embed = runner.copy_files_build_phases.find { |phase| phase.name == 'Embed App Extensions' }
raise 'Runner / ScreenTimeMonitor / embed phase missing' unless runner && monitor && embed

%w[ShieldConfiguration ShieldAction].each do |name|
  target = project.targets.find { |item| item.name == name }
  group = project.main_group.groups.find { |item| item.path == name }
  unless target
    group = project.main_group.new_group(name, name)
    source = group.new_file("#{name}Extension.swift")
    group.new_file('Info.plist')
    group.new_file("#{name}.entitlements")
    target = project.new_target(:app_extension, name, :ios, '17.4')
    target.source_build_phase.add_file_reference(source)
    target.build_configurations.each do |config|
      template = monitor.build_configurations.find { |item| item.name == config.name }
      config.base_configuration_reference = template.base_configuration_reference
      config.build_settings = Marshal.load(Marshal.dump(template.build_settings))
      config.build_settings.merge!(
        'PRODUCT_BUNDLE_IDENTIFIER' => "com.safini.app.#{name}",
        'PRODUCT_NAME' => name,
        'PRODUCT_MODULE_NAME' => name,
        'INFOPLIST_FILE' => "#{name}/Info.plist",
        'CODE_SIGN_ENTITLEMENTS' => "#{name}/#{name}.entitlements"
      )
    end
    runner.add_dependency(target)
    embed.add_file_reference(target.product_reference).settings = {
      'ATTRIBUTES' => ['RemoveHeadersOnCopy']
    }
  end
  if name == 'ShieldConfiguration'
    strings = group.children.find { |item| item.display_name == 'Localizable.strings' }
    strings ||= group.new_variant_group('Localizable.strings')
    %w[en ru uz ky kk].each do |locale|
      next if strings.children.any? { |item| item.name == locale }
      ref = strings.new_file("#{locale}.lproj/Localizable.strings")
      ref.name = locale
      project.root_object.known_regions |= [locale]
    end
    unless target.resources_build_phase.files_references.include?(strings)
      target.resources_build_phase.add_file_reference(strings)
    end
  end
end
project.save

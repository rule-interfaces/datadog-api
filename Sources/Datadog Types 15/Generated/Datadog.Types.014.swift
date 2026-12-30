public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TestOptimizationUpdateServiceSettingsRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.TestOptimizationUpdateServiceSettingsRequestAttributes
        public let type: Datadog.TestOptimizationUpdateServiceSettingsRequestData.TypeValue

        public init(attributes: Datadog.TestOptimizationUpdateServiceSettingsRequestAttributes) {
            self.attributes = attributes
            self.type = .testOptimizationUpdateServiceSettingsRequest
        }

        private init(attributes: Datadog.TestOptimizationUpdateServiceSettingsRequestAttributes, type: Datadog.TestOptimizationUpdateServiceSettingsRequestData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.TestOptimizationUpdateServiceSettingsRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.TestOptimizationUpdateServiceSettingsRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case testOptimizationUpdateServiceSettingsRequest = "test_optimization_update_service_settings_request"
    }
}

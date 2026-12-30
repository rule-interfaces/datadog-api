public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TestOptimizationGetServiceSettingsRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.TestOptimizationGetServiceSettingsRequestAttributes
        public let type: Datadog.TestOptimizationGetServiceSettingsRequestData.TypeValue

        public init(attributes: Datadog.TestOptimizationGetServiceSettingsRequestAttributes) {
            self.attributes = attributes
            self.type = .testOptimizationGetServiceSettingsRequest
        }

        private init(attributes: Datadog.TestOptimizationGetServiceSettingsRequestAttributes, type: Datadog.TestOptimizationGetServiceSettingsRequestData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.TestOptimizationGetServiceSettingsRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.TestOptimizationGetServiceSettingsRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case testOptimizationGetServiceSettingsRequest = "test_optimization_get_service_settings_request"
    }
}

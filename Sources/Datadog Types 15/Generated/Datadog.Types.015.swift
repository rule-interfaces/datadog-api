public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TestOptimizationDeleteServiceSettingsRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.TestOptimizationDeleteServiceSettingsRequestAttributes
        public let type: Datadog.TestOptimizationDeleteServiceSettingsRequestData.TypeValue

        public init(attributes: Datadog.TestOptimizationDeleteServiceSettingsRequestAttributes) {
            self.attributes = attributes
            self.type = .testOptimizationDeleteServiceSettingsRequest
        }

        private init(attributes: Datadog.TestOptimizationDeleteServiceSettingsRequestAttributes, type: Datadog.TestOptimizationDeleteServiceSettingsRequestData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.TestOptimizationDeleteServiceSettingsRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.TestOptimizationDeleteServiceSettingsRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case testOptimizationDeleteServiceSettingsRequest = "test_optimization_delete_service_settings_request"
    }
}

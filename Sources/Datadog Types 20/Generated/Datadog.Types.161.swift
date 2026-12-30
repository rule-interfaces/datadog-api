public import Datadog_Types_1
public import Datadog_Types_15
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayCaptureConfigurationResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.AiGatewayCaptureConfigurationResponseDataAttributes
        public var id: String
        public let type: Datadog.AiGatewayCaptureConfigurationResponseData.TypeValue

        public init(attributes: Datadog.AiGatewayCaptureConfigurationResponseDataAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .dataCaptureConfigurations
        }

        private init(attributes: Datadog.AiGatewayCaptureConfigurationResponseDataAttributes, id: String, type: Datadog.AiGatewayCaptureConfigurationResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.AiGatewayCaptureConfigurationResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AiGatewayCaptureConfigurationResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case dataCaptureConfigurations = "data-capture-configurations"
    }
}

public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayProviderCreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.AiGatewayProviderCreateAttributes
        public let type: Datadog.AiGatewayProviderCreateData.TypeValue

        public init(attributes: Datadog.AiGatewayProviderCreateAttributes) {
            self.attributes = attributes
            self.type = .providers
        }

        private init(attributes: Datadog.AiGatewayProviderCreateAttributes, type: Datadog.AiGatewayProviderCreateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.AiGatewayProviderCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AiGatewayProviderCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case providers
    }
}

public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayProviderUpdateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.AiGatewayProviderUpdateAttributes
        public var id: String
        public let type: Datadog.AiGatewayProviderUpdateData.TypeValue

        public init(attributes: Datadog.AiGatewayProviderUpdateAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .providers
        }

        private init(attributes: Datadog.AiGatewayProviderUpdateAttributes, id: String, type: Datadog.AiGatewayProviderUpdateData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.AiGatewayProviderUpdateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AiGatewayProviderUpdateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case providers
    }
}

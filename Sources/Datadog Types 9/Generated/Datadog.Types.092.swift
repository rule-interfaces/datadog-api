public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayGovernanceResource: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.AiGatewayGovernanceAttributes
        public var id: String
        public let type: Datadog.AiGatewayGovernanceResource.TypeValue

        public init(attributes: Datadog.AiGatewayGovernanceAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .governance
        }

        private init(attributes: Datadog.AiGatewayGovernanceAttributes, id: String, type: Datadog.AiGatewayGovernanceResource.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.AiGatewayGovernanceResource.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AiGatewayGovernanceResource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case governance
    }
}

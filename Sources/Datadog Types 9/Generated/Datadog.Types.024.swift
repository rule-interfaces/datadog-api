public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AiGatewayGovernanceReplaceData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.AiGatewayGovernanceReplaceAttributes
        public let type: Datadog.AiGatewayGovernanceReplaceData.TypeValue
        public var id: String?

        public init(attributes: Datadog.AiGatewayGovernanceReplaceAttributes, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .governance
        }

        private init(attributes: Datadog.AiGatewayGovernanceReplaceAttributes, type: Datadog.AiGatewayGovernanceReplaceData.TypeValue, id: String?) {
            self.attributes = attributes
            self.type = type
            self.id = id
        }
    }
}

extension Datadog.AiGatewayGovernanceReplaceData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.AiGatewayGovernanceReplaceData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case governance
    }
}

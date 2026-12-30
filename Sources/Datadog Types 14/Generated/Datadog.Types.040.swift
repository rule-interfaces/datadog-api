public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityAgentInvestigationCreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SecurityAgentInvestigationCreateAttributes
        public let type: Datadog.SecurityAgentInvestigationCreateData.TypeValue

        public init(attributes: Datadog.SecurityAgentInvestigationCreateAttributes) {
            self.attributes = attributes
            self.type = .investigations
        }

        private init(attributes: Datadog.SecurityAgentInvestigationCreateAttributes, type: Datadog.SecurityAgentInvestigationCreateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.SecurityAgentInvestigationCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SecurityAgentInvestigationCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case investigations
    }
}

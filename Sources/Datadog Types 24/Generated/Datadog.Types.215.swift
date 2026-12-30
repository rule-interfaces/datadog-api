public import Datadog_Types_1
public import Datadog_Types_23
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityAgentInvestigationData: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.SecurityAgentInvestigationData.TypeValue
        public var attributes: Datadog.SecurityAgentInvestigationAttributes?

        public init(id: String, attributes: Datadog.SecurityAgentInvestigationAttributes? = nil) {
            self.id = id
            self.attributes = attributes
            self.type = .investigations
        }

        private init(id: String, type: Datadog.SecurityAgentInvestigationData.TypeValue, attributes: Datadog.SecurityAgentInvestigationAttributes?) {
            self.id = id
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.SecurityAgentInvestigationData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SecurityAgentInvestigationData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case investigations
    }
}

public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityAgentInvestigationCountsData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SecurityAgentInvestigationCountsAttributes
        public var id: String
        public let type: Datadog.SecurityAgentInvestigationCountsData.TypeValue

        public init(attributes: Datadog.SecurityAgentInvestigationCountsAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .investigationCounts
        }

        private init(attributes: Datadog.SecurityAgentInvestigationCountsAttributes, id: String, type: Datadog.SecurityAgentInvestigationCountsData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.SecurityAgentInvestigationCountsData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SecurityAgentInvestigationCountsData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case investigationCounts = "investigation_counts"
    }
}

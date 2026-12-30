public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityAgentInvestigationListItem: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SecurityAgentInvestigationListItemAttributes
        public var id: String
        public let type: Datadog.SecurityAgentInvestigationListItem.TypeValue

        public init(attributes: Datadog.SecurityAgentInvestigationListItemAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .investigations
        }

        private init(attributes: Datadog.SecurityAgentInvestigationListItemAttributes, id: String, type: Datadog.SecurityAgentInvestigationListItem.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.SecurityAgentInvestigationListItem.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SecurityAgentInvestigationListItem {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case investigations
    }
}

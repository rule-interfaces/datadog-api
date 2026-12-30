public import Datadog_Types_1
public import Datadog_Types_15
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamsOwnershipRuleResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.TeamsOwnershipRuleResponseAttributes
        public var id: String
        public let type: Datadog.TeamsOwnershipRuleResponseData.TypeValue

        public init(attributes: Datadog.TeamsOwnershipRuleResponseAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .teamsOwnershipGroupedMappings
        }

        private init(attributes: Datadog.TeamsOwnershipRuleResponseAttributes, id: String, type: Datadog.TeamsOwnershipRuleResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.TeamsOwnershipRuleResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.TeamsOwnershipRuleResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamsOwnershipGroupedMappings = "teams_ownership_grouped_mappings"
    }
}

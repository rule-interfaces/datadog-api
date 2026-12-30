public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamsOwnershipMappingCreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.TeamsOwnershipMappingCreateDataAttributes
        public let type: Datadog.TeamsOwnershipMappingCreateData.TypeValue

        public init(attributes: Datadog.TeamsOwnershipMappingCreateDataAttributes) {
            self.attributes = attributes
            self.type = .teamsOwnershipMappings
        }

        private init(attributes: Datadog.TeamsOwnershipMappingCreateDataAttributes, type: Datadog.TeamsOwnershipMappingCreateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.TeamsOwnershipMappingCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.TeamsOwnershipMappingCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamsOwnershipMappings = "teams_ownership_mappings"
    }
}

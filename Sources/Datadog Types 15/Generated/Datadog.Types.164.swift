public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamsOwnershipMappingBatchResultData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.TeamsOwnershipMappingBatchResultDataAttributes
        public var id: String
        public let type: Datadog.TeamsOwnershipMappingBatchResultData.TypeValue

        public init(attributes: Datadog.TeamsOwnershipMappingBatchResultDataAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .teamsOwnershipMappings
        }

        private init(attributes: Datadog.TeamsOwnershipMappingBatchResultDataAttributes, id: String, type: Datadog.TeamsOwnershipMappingBatchResultData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.TeamsOwnershipMappingBatchResultData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.TeamsOwnershipMappingBatchResultData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamsOwnershipMappings = "teams_ownership_mappings"
    }
}

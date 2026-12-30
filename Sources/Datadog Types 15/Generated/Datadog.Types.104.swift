public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamsOwnershipMappingResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.TeamsOwnershipMappingResponseAttributes
        public var id: String
        public let type: Datadog.TeamsOwnershipMappingResponseData.TypeValue

        public init(attributes: Datadog.TeamsOwnershipMappingResponseAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .teamsOwnershipMappings
        }

        private init(attributes: Datadog.TeamsOwnershipMappingResponseAttributes, id: String, type: Datadog.TeamsOwnershipMappingResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.TeamsOwnershipMappingResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.TeamsOwnershipMappingResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamsOwnershipMappings = "teams_ownership_mappings"
    }
}

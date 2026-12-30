public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TeamsOwnershipMappingBatchOperationData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.TeamsOwnershipMappingBatchOperationDataAttributes
        public let type: Datadog.TeamsOwnershipMappingBatchOperationData.TypeValue

        public init(attributes: Datadog.TeamsOwnershipMappingBatchOperationDataAttributes) {
            self.attributes = attributes
            self.type = .teamsOwnershipMappings
        }

        private init(attributes: Datadog.TeamsOwnershipMappingBatchOperationDataAttributes, type: Datadog.TeamsOwnershipMappingBatchOperationData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.TeamsOwnershipMappingBatchOperationData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.TeamsOwnershipMappingBatchOperationData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case teamsOwnershipMappings = "teams_ownership_mappings"
    }
}

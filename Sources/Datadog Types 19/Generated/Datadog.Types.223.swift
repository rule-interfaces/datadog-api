import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_14
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake)
    public struct SecurityMonitoringDatasetAttributesResponse: Hashable, Sendable, JSON.Coded {
        @Named("createdAt")
        public var createdAt: String
        @Named("createdByHandle")
        public var createdByHandle: String
        @Named("createdByName")
        public var createdByName: String
        public var definition: Datadog.SecurityMonitoringDatasetDefinition
        public var description: String
        public var id: String
        @Named("isDefault")
        public var isDefault: Bool
        @Named("isDeprecated")
        public var isDeprecated: Bool
        @Named("modifiedAt")
        public var modifiedAt: String
        public var name: String
        public var version: Int64
        @Named("updatedByHandle")
        public var updatedByHandle: String?
        @Named("updatedByName")
        public var updatedByName: String?

        public init(
            createdAt: String,
            createdByHandle: String,
            createdByName: String,
            definition: Datadog.SecurityMonitoringDatasetDefinition,
            description: String,
            id: String,
            isDefault: Bool,
            isDeprecated: Bool,
            modifiedAt: String,
            name: String,
            version: Int64,
            updatedByHandle: String? = nil,
            updatedByName: String? = nil
        ) {
            self.createdAt = createdAt
            self.createdByHandle = createdByHandle
            self.createdByName = createdByName
            self.definition = definition
            self.description = description
            self.id = id
            self.isDefault = isDefault
            self.isDeprecated = isDeprecated
            self.modifiedAt = modifiedAt
            self.name = name
            self.version = version
            self.updatedByHandle = updatedByHandle
            self.updatedByName = updatedByName
        }
    }
}

public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateTableRequestDataAttributesFileMetadataCloudStorage: Hashable, Sendable, JSON.Coded {
        public var accessDetails: Datadog.CreateTableRequestDataAttributesFileMetadataOneOfAccessDetails
        public var syncEnabled: Bool

        public init(accessDetails: Datadog.CreateTableRequestDataAttributesFileMetadataOneOfAccessDetails, syncEnabled: Bool) {
            self.accessDetails = accessDetails
            self.syncEnabled = syncEnabled
        }
    }
}

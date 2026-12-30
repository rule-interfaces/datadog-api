public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PatchTableRequestDataAttributesFileMetadataCloudStorage: Hashable, Sendable, JSON.Coded {
        public var accessDetails: Datadog.PatchTableRequestDataAttributesFileMetadataOneOfAccessDetails?
        public var syncEnabled: Bool?

        public init(accessDetails: Datadog.PatchTableRequestDataAttributesFileMetadataOneOfAccessDetails? = nil, syncEnabled: Bool? = nil) {
            self.accessDetails = accessDetails
            self.syncEnabled = syncEnabled
        }
    }
}

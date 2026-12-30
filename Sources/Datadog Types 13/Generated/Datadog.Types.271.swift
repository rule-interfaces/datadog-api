public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PatchTableRequestDataAttributesFileMetadataOneOfAccessDetails: Hashable, Sendable, JSON.Coded {
        public var awsDetail: Datadog.PatchTableRequestDataAttributesFileMetadataOneOfAccessDetailsAwsDetail?
        public var azureDetail: Datadog.PatchTableRequestDataAttributesFileMetadataOneOfAccessDetailsAzureDetail?
        public var gcpDetail: Datadog.PatchTableRequestDataAttributesFileMetadataOneOfAccessDetailsGcpDetail?

        public init(
            awsDetail: Datadog.PatchTableRequestDataAttributesFileMetadataOneOfAccessDetailsAwsDetail? = nil,
            azureDetail: Datadog.PatchTableRequestDataAttributesFileMetadataOneOfAccessDetailsAzureDetail? = nil,
            gcpDetail: Datadog.PatchTableRequestDataAttributesFileMetadataOneOfAccessDetailsGcpDetail? = nil
        ) {
            self.awsDetail = awsDetail
            self.azureDetail = azureDetail
            self.gcpDetail = gcpDetail
        }
    }
}

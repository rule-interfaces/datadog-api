public import Datadog_Types_1
public import Datadog_Types_2
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateTableRequestDataAttributesFileMetadataOneOfAccessDetails: Hashable, Sendable, JSON.Coded {
        public var awsDetail: Datadog.CreateTableRequestDataAttributesFileMetadataOneOfAccessDetailsAwsDetail?
        public var azureDetail: Datadog.CreateTableRequestDataAttributesFileMetadataOneOfAccessDetailsAzureDetail?
        public var gcpDetail: Datadog.CreateTableRequestDataAttributesFileMetadataOneOfAccessDetailsGcpDetail?

        public init(
            awsDetail: Datadog.CreateTableRequestDataAttributesFileMetadataOneOfAccessDetailsAwsDetail? = nil,
            azureDetail: Datadog.CreateTableRequestDataAttributesFileMetadataOneOfAccessDetailsAzureDetail? = nil,
            gcpDetail: Datadog.CreateTableRequestDataAttributesFileMetadataOneOfAccessDetailsGcpDetail? = nil
        ) {
            self.awsDetail = awsDetail
            self.azureDetail = azureDetail
            self.gcpDetail = gcpDetail
        }
    }
}

public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TableResultV2DataAttributesFileMetadataOneOfAccessDetails: Hashable, Sendable, JSON.Coded {
        public var awsDetail: Datadog.TableResultV2DataAttributesFileMetadataOneOfAccessDetailsAwsDetail?
        public var azureDetail: Datadog.TableResultV2DataAttributesFileMetadataOneOfAccessDetailsAzureDetail?
        public var gcpDetail: Datadog.TableResultV2DataAttributesFileMetadataOneOfAccessDetailsGcpDetail?

        public init(
            awsDetail: Datadog.TableResultV2DataAttributesFileMetadataOneOfAccessDetailsAwsDetail? = nil,
            azureDetail: Datadog.TableResultV2DataAttributesFileMetadataOneOfAccessDetailsAzureDetail? = nil,
            gcpDetail: Datadog.TableResultV2DataAttributesFileMetadataOneOfAccessDetailsGcpDetail? = nil
        ) {
            self.awsDetail = awsDetail
            self.azureDetail = azureDetail
            self.gcpDetail = gcpDetail
        }
    }
}

public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateTableRequestDataAttributesFileMetadataLocalFile: Hashable, Sendable, JSON.Coded {
        public var uploadId: String

        public init(uploadId: String) {
            self.uploadId = uploadId
        }
    }
}

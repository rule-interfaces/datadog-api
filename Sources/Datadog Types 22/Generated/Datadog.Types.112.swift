public import Datadog_Types_1
public import Datadog_Types_19
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsTriggerTest: Hashable, Sendable, JSON.Coded {
        public var publicId: String
        public var metadata: Datadog.SyntheticsCIBatchMetadata?

        public init(publicId: String, metadata: Datadog.SyntheticsCIBatchMetadata? = nil) {
            self.publicId = publicId
            self.metadata = metadata
        }
    }
}

public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsCIBatchMetadataCI: Hashable, Sendable, JSON.Coded {
        public var pipeline: Datadog.SyntheticsCIBatchMetadataPipeline?
        public var provider: Datadog.SyntheticsCIBatchMetadataProvider?

        public init(pipeline: Datadog.SyntheticsCIBatchMetadataPipeline? = nil, provider: Datadog.SyntheticsCIBatchMetadataProvider? = nil) {
            self.pipeline = pipeline
            self.provider = provider
        }
    }
}

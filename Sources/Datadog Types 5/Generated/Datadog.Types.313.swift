public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineRenameMetricTagsProcessorTag: Hashable, Sendable, JSON.Coded {
        public var renameTo: String
        public var tag: String

        public init(renameTo: String, tag: String) {
            self.renameTo = renameTo
            self.tag = tag
        }
    }
}

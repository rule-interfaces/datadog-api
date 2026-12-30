public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineRenameFieldsProcessorField: Hashable, Sendable, JSON.Coded {
        public var destination: String
        public var preserveSource: Bool
        public var source: String

        public init(destination: String, preserveSource: Bool, source: String) {
            self.destination = destination
            self.preserveSource = preserveSource
            self.source = source
        }
    }
}

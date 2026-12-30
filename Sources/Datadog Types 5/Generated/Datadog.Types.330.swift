public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ObservabilityPipelineHttpServerSourceValidTokenPathToTokenHeader: Hashable, Sendable, JSON.Coded {
        public var header: String

        public init(header: String) {
            self.header = header
        }
    }
}

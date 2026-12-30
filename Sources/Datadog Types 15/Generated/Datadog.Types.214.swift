import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SummarizedTrace: Hashable, Sendable, JSON.Coded {
        public var root: Datadog.SummarizedSpan
        @Named("traceId")
        public var traceId: String

        public init(root: Datadog.SummarizedSpan, traceId: String) {
            self.root = root
            self.traceId = traceId
        }
    }
}

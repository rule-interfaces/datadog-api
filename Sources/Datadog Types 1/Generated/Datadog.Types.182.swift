public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalysisRequestOptions: Hashable, Sendable, JSON.Coded {
        public var logOutput: Bool?
        public var useTreeSitter: Bool?

        public init(logOutput: Bool? = nil, useTreeSitter: Bool? = nil) {
            self.logOutput = logOutput
            self.useTreeSitter = useTreeSitter
        }
    }
}

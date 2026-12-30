public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct AnalysisPosition: Hashable, Sendable, JSON.Coded {
        public var col: Int64
        public var line: Int64

        public init(col: Int64, line: Int64) {
            self.col = col
            self.line = line
        }
    }
}

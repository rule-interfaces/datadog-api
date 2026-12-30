public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FlakyTestRunMetadata: Hashable, Sendable, JSON.Coded {
        public var durationMs: Int64?
        public var errorMessage: String?
        public var errorStack: String?
        public var sourceEnd: Int64?
        public var sourceFile: String?
        public var sourceStart: Int64?

        public init(durationMs: Int64? = nil, errorMessage: String? = nil, errorStack: String? = nil, sourceEnd: Int64? = nil, sourceFile: String? = nil, sourceStart: Int64? = nil) {
            self.durationMs = durationMs
            self.errorMessage = errorMessage
            self.errorStack = errorStack
            self.sourceEnd = sourceEnd
            self.sourceFile = sourceFile
            self.sourceStart = sourceStart
        }
    }
}

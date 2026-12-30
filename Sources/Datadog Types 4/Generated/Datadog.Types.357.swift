public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueSampleCodeSnippet: Hashable, Sendable, JSON.Coded {
        public var lines: [String]?
        public var offset: Int64?

        public init(lines: [String]? = nil, offset: Int64? = nil) {
            self.lines = lines
            self.offset = offset
        }
    }
}

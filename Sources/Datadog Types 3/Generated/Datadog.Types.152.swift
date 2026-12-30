public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FileCoverageLines: Hashable, Sendable, JSON.Coded {
        public var addedLines: [Int64]?
        public var coveredLines: [Int64]?
        public var executableLines: [Int64]?

        public init(addedLines: [Int64]? = nil, coveredLines: [Int64]? = nil, executableLines: [Int64]? = nil) {
            self.addedLines = addedLines
            self.coveredLines = coveredLines
            self.executableLines = executableLines
        }
    }
}

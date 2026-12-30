public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DependencyLocation: Hashable, Sendable, JSON.Coded {
        public var columnEnd: Int64
        public var columnStart: Int64
        public var fileName: String
        public var lineEnd: Int64
        public var lineStart: Int64

        public init(columnEnd: Int64, columnStart: Int64, fileName: String, lineEnd: Int64, lineStart: Int64) {
            self.columnEnd = columnEnd
            self.columnStart = columnStart
            self.fileName = fileName
            self.lineEnd = lineEnd
            self.lineStart = lineStart
        }
    }
}

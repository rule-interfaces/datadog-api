public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IssueSampleGitFileLocation: Hashable, Sendable, JSON.Coded {
        public var column: Int64?
        public var filepath: String?
        public var firstLine: Int64?
        public var lastLine: Int64?
        public var ref: String?
        public var repoId: String?

        public init(column: Int64? = nil, filepath: String? = nil, firstLine: Int64? = nil, lastLine: Int64? = nil, ref: String? = nil, repoId: String? = nil) {
            self.column = column
            self.filepath = filepath
            self.firstLine = firstLine
            self.lastLine = lastLine
            self.ref = ref
            self.repoId = repoId
        }
    }
}

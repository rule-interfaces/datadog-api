public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FilesCoverageAttributes: Hashable, Sendable, JSON.Coded {
        public var baseCommitSha: String?
        public var eventTimestamp: Int64?
        public var files: [String: Datadog.FileCoverageLines]?
        public var headCommitSha: String?
        public var reportCount: Int64?

        public init(baseCommitSha: String? = nil, eventTimestamp: Int64? = nil, files: [String: Datadog.FileCoverageLines]? = nil, headCommitSha: String? = nil, reportCount: Int64? = nil) {
            self.baseCommitSha = baseCommitSha
            self.eventTimestamp = eventTimestamp
            self.files = files
            self.headCommitSha = headCommitSha
            self.reportCount = reportCount
        }
    }
}

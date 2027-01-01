import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringBatchMigrationResourceStatusCounts: Hashable, Sendable, JSON.Coded {
        public var canceled: Int64
        public var completed: Int64
        public var duplicate: Int64
        public var failed: Int64
        @Named("inProgress")
        public var inProgress: Int64
        public var pending: Int64
        public var published: Int64
        public var publishing: Int64

        public init(canceled: Int64, completed: Int64, duplicate: Int64, failed: Int64, inProgress: Int64, pending: Int64, published: Int64, publishing: Int64) {
            self.canceled = canceled
            self.completed = completed
            self.duplicate = duplicate
            self.failed = failed
            self.inProgress = inProgress
            self.pending = pending
            self.published = published
            self.publishing = publishing
        }
    }
}

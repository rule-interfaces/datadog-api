import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringSignalCase: Hashable, Sendable, JSON.Coded {
        @Named("assigneeId")
        public var assigneeId: String?
        @Named("assigneeName")
        public var assigneeName: String?
        public var id: String?
        public var key: String?
        public var status: String?
        public var title: String?

        public init(assigneeId: String? = nil, assigneeName: String? = nil, id: String? = nil, key: String? = nil, status: String? = nil, title: String? = nil) {
            self.assigneeId = assigneeId
            self.assigneeName = assigneeName
            self.id = id
            self.key = key
            self.status = status
            self.title = title
        }
    }
}

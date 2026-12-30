import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JobDefinitionFromRule: Hashable, Sendable, JSON.Coded {
        public var from: Int64
        public var id: String
        public var index: String
        public var to: Int64
        @Named("caseIndex")
        public var caseIndex: Int32?
        public var notifications: [String]?

        public init(from: Int64, id: String, index: String, to: Int64, caseIndex: Int32? = nil, notifications: [String]? = nil) {
            self.from = from
            self.id = id
            self.index = index
            self.to = to
            self.caseIndex = caseIndex
            self.notifications = notifications
        }
    }
}

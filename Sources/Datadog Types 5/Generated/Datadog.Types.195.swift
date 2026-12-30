public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonitorType: Hashable, Sendable, JSON.Coded {
        public var createdAt: Int64?
        public var groupStatus: Int32?
        public var groups: [String]?
        public var id: Int64?
        public var message: String?
        public var modified: Int64?
        public var name: String?
        public var query: String?
        public var tags: [String]?
        public var templatedName: String?
        public var type: String?

        public init(
            createdAt: Int64? = nil,
            groupStatus: Int32? = nil,
            groups: [String]? = nil,
            id: Int64? = nil,
            message: String? = nil,
            modified: Int64? = nil,
            name: String? = nil,
            query: String? = nil,
            tags: [String]? = nil,
            templatedName: String? = nil,
            type: String? = nil
        ) {
            self.createdAt = createdAt
            self.groupStatus = groupStatus
            self.groups = groups
            self.id = id
            self.message = message
            self.modified = modified
            self.name = name
            self.query = query
            self.tags = tags
            self.templatedName = templatedName
            self.type = type
        }
    }
}

public import Datadog_Types_1
public import Datadog_Types_24
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogsPipeline: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var description: String?
        public var filter: Datadog.LogsFilter?
        public var id: String?
        public var isEnabled: Bool?
        public var isReadOnly: Bool?
        public var processors: [Datadog.LogsProcessor]?
        public var tags: [String]?
        public var type: String?

        public init(
            name: String,
            description: String? = nil,
            filter: Datadog.LogsFilter? = nil,
            id: String? = nil,
            isEnabled: Bool? = nil,
            isReadOnly: Bool? = nil,
            processors: [Datadog.LogsProcessor]? = nil,
            tags: [String]? = nil,
            type: String? = nil
        ) {
            self.name = name
            self.description = description
            self.filter = filter
            self.id = id
            self.isEnabled = isEnabled
            self.isReadOnly = isReadOnly
            self.processors = processors
            self.tags = tags
            self.type = type
        }
    }
}

public import Datadog_Types_1
public import Datadog_Types_20
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventPipelineCreateAttributes: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var description: String?
        public var filter: Datadog.EventPipelineFilter?
        public var isEnabled: Bool?
        public var processors: [Datadog.EventPipelineProcessor]?
        public var tags: [String]?

        public init(
            name: String,
            description: String? = nil,
            filter: Datadog.EventPipelineFilter? = nil,
            isEnabled: Bool? = nil,
            processors: [Datadog.EventPipelineProcessor]? = nil,
            tags: [String]? = nil
        ) {
            self.name = name
            self.description = description
            self.filter = filter
            self.isEnabled = isEnabled
            self.processors = processors
            self.tags = tags
        }
    }
}

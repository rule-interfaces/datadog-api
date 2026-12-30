public import Datadog_Types_1
public import Datadog_Types_20
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventPipelineAttributes: Hashable, Sendable, JSON.Coded {
        public var description: String
        public var filter: Datadog.EventPipelineFilter
        public var isEnabled: Bool
        public var isReadOnly: Bool
        public var name: String
        public var processors: [Datadog.EventPipelineProcessor]
        public var tags: [String]

        public init(description: String, filter: Datadog.EventPipelineFilter, isEnabled: Bool, isReadOnly: Bool, name: String, processors: [Datadog.EventPipelineProcessor], tags: [String]) {
            self.description = description
            self.filter = filter
            self.isEnabled = isEnabled
            self.isReadOnly = isReadOnly
            self.name = name
            self.processors = processors
            self.tags = tags
        }
    }
}

public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogsPipelineProcessor: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.LogsPipelineProcessor.TypeValue
        public var description: String?
        public var filter: Datadog.LogsFilter?
        public var isEnabled: Bool?
        public var name: String?
        public var processors: [Datadog.LogsProcessor]?
        public var tags: [String]?

        public init(description: String? = nil, filter: Datadog.LogsFilter? = nil, isEnabled: Bool? = nil, name: String? = nil, processors: [Datadog.LogsProcessor]? = nil, tags: [String]? = nil) {
            self.description = description
            self.filter = filter
            self.isEnabled = isEnabled
            self.name = name
            self.processors = processors
            self.tags = tags
            self.type = .pipeline
        }

        private init(
            type: Datadog.LogsPipelineProcessor.TypeValue,
            description: String?,
            filter: Datadog.LogsFilter?,
            isEnabled: Bool?,
            name: String?,
            processors: [Datadog.LogsProcessor]?,
            tags: [String]?
        ) {
            self.type = type
            self.description = description
            self.filter = filter
            self.isEnabled = isEnabled
            self.name = name
            self.processors = processors
            self.tags = tags
        }
    }
}

extension Datadog.LogsPipelineProcessor.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.LogsPipelineProcessor {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case pipeline
    }
}

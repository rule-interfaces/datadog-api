public import Datadog_Types_1
public import Datadog_Types_21
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogsArrayMapProcessor: Hashable, Sendable, JSON.Coded {
        public var processors: [Datadog.LogsArrayMapSubProcessor]
        public var source: String
        public var target: String
        public let type: Datadog.LogsArrayMapProcessor.TypeValue
        public var isEnabled: Bool?
        public var name: String?
        public var preserveSource: Bool?

        public init(processors: [Datadog.LogsArrayMapSubProcessor], source: String, target: String, isEnabled: Bool? = nil, name: String? = nil, preserveSource: Bool? = nil) {
            self.processors = processors
            self.source = source
            self.target = target
            self.isEnabled = isEnabled
            self.name = name
            self.preserveSource = preserveSource
            self.type = .arrayMapProcessor
        }

        private init(
            processors: [Datadog.LogsArrayMapSubProcessor],
            source: String,
            target: String,
            type: Datadog.LogsArrayMapProcessor.TypeValue,
            isEnabled: Bool?,
            name: String?,
            preserveSource: Bool?
        ) {
            self.processors = processors
            self.source = source
            self.target = target
            self.type = type
            self.isEnabled = isEnabled
            self.name = name
            self.preserveSource = preserveSource
        }
    }
}

extension Datadog.LogsArrayMapProcessor.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.LogsArrayMapProcessor {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case arrayMapProcessor = "array-map-processor"
    }
}

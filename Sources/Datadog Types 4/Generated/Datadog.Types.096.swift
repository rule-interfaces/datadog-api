public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogsTraceRemapper: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.LogsTraceRemapper.TypeValue
        public var isEnabled: Bool?
        public var name: String?
        public var sources: [String]?

        public init(isEnabled: Bool? = nil, name: String? = nil, sources: [String]? = nil) {
            self.isEnabled = isEnabled
            self.name = name
            self.sources = sources
            self.type = .traceIdRemapper
        }

        private init(type: Datadog.LogsTraceRemapper.TypeValue, isEnabled: Bool?, name: String?, sources: [String]?) {
            self.type = type
            self.isEnabled = isEnabled
            self.name = name
            self.sources = sources
        }
    }
}

extension Datadog.LogsTraceRemapper.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.LogsTraceRemapper {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case traceIdRemapper = "trace-id-remapper"
    }
}

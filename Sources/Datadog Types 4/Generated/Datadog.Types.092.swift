public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogsUserAgentParser: Hashable, Sendable, JSON.Coded {
        public var sources: [String]
        public var target: String
        public let type: Datadog.LogsUserAgentParser.TypeValue
        public var isEnabled: Bool?
        public var isEncoded: Bool?
        public var name: String?

        public init(sources: [String], target: String, isEnabled: Bool? = nil, isEncoded: Bool? = nil, name: String? = nil) {
            self.sources = sources
            self.target = target
            self.isEnabled = isEnabled
            self.isEncoded = isEncoded
            self.name = name
            self.type = .userAgentParser
        }

        private init(sources: [String], target: String, type: Datadog.LogsUserAgentParser.TypeValue, isEnabled: Bool?, isEncoded: Bool?, name: String?) {
            self.sources = sources
            self.target = target
            self.type = type
            self.isEnabled = isEnabled
            self.isEncoded = isEncoded
            self.name = name
        }
    }
}

extension Datadog.LogsUserAgentParser.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.LogsUserAgentParser {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case userAgentParser = "user-agent-parser"
    }
}

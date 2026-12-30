public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogsURLParser: Hashable, Sendable, JSON.Coded {
        public var sources: [String]
        public var target: String
        public let type: Datadog.LogsURLParser.TypeValue
        public var isEnabled: Bool?
        public var name: String?
        public var normalizeEndingSlashes: Bool?

        public init(sources: [String], target: String, isEnabled: Bool? = nil, name: String? = nil, normalizeEndingSlashes: Bool? = nil) {
            self.sources = sources
            self.target = target
            self.isEnabled = isEnabled
            self.name = name
            self.normalizeEndingSlashes = normalizeEndingSlashes
            self.type = .urlParser
        }

        private init(sources: [String], target: String, type: Datadog.LogsURLParser.TypeValue, isEnabled: Bool?, name: String?, normalizeEndingSlashes: Bool?) {
            self.sources = sources
            self.target = target
            self.type = type
            self.isEnabled = isEnabled
            self.name = name
            self.normalizeEndingSlashes = normalizeEndingSlashes
        }
    }
}

extension Datadog.LogsURLParser.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.LogsURLParser {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case urlParser = "url-parser"
    }
}

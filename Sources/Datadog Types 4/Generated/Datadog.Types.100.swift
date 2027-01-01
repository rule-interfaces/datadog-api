public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogsExcludeAttributeProcessor: Hashable, Sendable, JSON.Coded {
        public var attributeToExclude: String
        public let type: Datadog.LogsExcludeAttributeProcessor.TypeValue
        public var isEnabled: Bool?
        public var name: String?

        public init(attributeToExclude: String, isEnabled: Bool? = nil, name: String? = nil) {
            self.attributeToExclude = attributeToExclude
            self.isEnabled = isEnabled
            self.name = name
            self.type = .excludeAttribute
        }

        private init(attributeToExclude: String, type: Datadog.LogsExcludeAttributeProcessor.TypeValue, isEnabled: Bool?, name: String?) {
            self.attributeToExclude = attributeToExclude
            self.type = type
            self.isEnabled = isEnabled
            self.name = name
        }
    }
}

extension Datadog.LogsExcludeAttributeProcessor.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.LogsExcludeAttributeProcessor {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case excludeAttribute = "exclude-attribute"
    }
}

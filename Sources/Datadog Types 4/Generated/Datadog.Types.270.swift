public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogsArrayMapStringBuilderSubProcessor: Hashable, Sendable, JSON.Coded {
        public var target: String
        public var template: String
        public let type: Datadog.LogsArrayMapStringBuilderSubProcessor.TypeValue
        public var isReplaceMissing: Bool?
        public var name: String?

        public init(target: String, template: String, isReplaceMissing: Bool? = nil, name: String? = nil) {
            self.target = target
            self.template = template
            self.isReplaceMissing = isReplaceMissing
            self.name = name
            self.type = .stringBuilderProcessor
        }

        private init(target: String, template: String, type: Datadog.LogsArrayMapStringBuilderSubProcessor.TypeValue, isReplaceMissing: Bool?, name: String?) {
            self.target = target
            self.template = template
            self.type = type
            self.isReplaceMissing = isReplaceMissing
            self.name = name
        }
    }
}

extension Datadog.LogsArrayMapStringBuilderSubProcessor.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.LogsArrayMapStringBuilderSubProcessor {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case stringBuilderProcessor = "string-builder-processor"
    }
}

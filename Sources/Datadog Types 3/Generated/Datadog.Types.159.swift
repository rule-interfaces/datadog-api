public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventPipelineStringBuilderProcessor: Hashable, Sendable, JSON.Coded {
        public var target: String
        public var template: String
        public let type: Datadog.EventPipelineStringBuilderProcessor.TypeValue
        public var isEnabled: Bool?
        public var isReplaceMissing: Bool?
        public var name: String?

        public init(target: String, template: String, isEnabled: Bool? = nil, isReplaceMissing: Bool? = nil, name: String? = nil) {
            self.target = target
            self.template = template
            self.isEnabled = isEnabled
            self.isReplaceMissing = isReplaceMissing
            self.name = name
            self.type = .stringBuilderProcessor
        }

        private init(target: String, template: String, type: Datadog.EventPipelineStringBuilderProcessor.TypeValue, isEnabled: Bool?, isReplaceMissing: Bool?, name: String?) {
            self.target = target
            self.template = template
            self.type = type
            self.isEnabled = isEnabled
            self.isReplaceMissing = isReplaceMissing
            self.name = name
        }
    }
}

extension Datadog.EventPipelineStringBuilderProcessor.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.EventPipelineStringBuilderProcessor {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case stringBuilderProcessor = "string-builder-processor"
    }
}

public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct EventPipelineCategoryProcessor: Hashable, Sendable, JSON.Coded {
        public var categories: [Datadog.EventPipelineCategoryProcessorCategory]
        public var target: String
        public let type: Datadog.EventPipelineCategoryProcessor.TypeValue
        public var isEnabled: Bool?
        public var name: String?

        public init(categories: [Datadog.EventPipelineCategoryProcessorCategory], target: String, isEnabled: Bool? = nil, name: String? = nil) {
            self.categories = categories
            self.target = target
            self.isEnabled = isEnabled
            self.name = name
            self.type = .categoryProcessor
        }

        private init(categories: [Datadog.EventPipelineCategoryProcessorCategory], target: String, type: Datadog.EventPipelineCategoryProcessor.TypeValue, isEnabled: Bool?, name: String?) {
            self.categories = categories
            self.target = target
            self.type = type
            self.isEnabled = isEnabled
            self.name = name
        }
    }
}

extension Datadog.EventPipelineCategoryProcessor.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.EventPipelineCategoryProcessor {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case categoryProcessor = "category-processor"
    }
}

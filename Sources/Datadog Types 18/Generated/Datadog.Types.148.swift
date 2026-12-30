public import Datadog_Types_1
public import Datadog_Types_12
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogsCategoryProcessor: Hashable, Sendable, JSON.Coded {
        public var categories: [Datadog.LogsCategoryProcessorCategory]
        public var target: String
        public let type: Datadog.LogsCategoryProcessor.TypeValue
        public var isEnabled: Bool?
        public var name: String?

        public init(categories: [Datadog.LogsCategoryProcessorCategory], target: String, isEnabled: Bool? = nil, name: String? = nil) {
            self.categories = categories
            self.target = target
            self.isEnabled = isEnabled
            self.name = name
            self.type = .categoryProcessor
        }

        private init(categories: [Datadog.LogsCategoryProcessorCategory], target: String, type: Datadog.LogsCategoryProcessor.TypeValue, isEnabled: Bool?, name: String?) {
            self.categories = categories
            self.target = target
            self.type = type
            self.isEnabled = isEnabled
            self.name = name
        }
    }
}

extension Datadog.LogsCategoryProcessor.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.LogsCategoryProcessor {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case categoryProcessor = "category-processor"
    }
}

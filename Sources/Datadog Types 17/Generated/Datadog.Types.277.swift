public import Datadog_Types_1
public import Datadog_Types_12
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct LogsArrayMapCategorySubProcessor: Hashable, Sendable, JSON.Coded {
        public var categories: [Datadog.LogsCategoryProcessorCategory]
        public var target: String
        public let type: Datadog.LogsArrayMapCategorySubProcessor.TypeValue
        public var name: String?

        public init(categories: [Datadog.LogsCategoryProcessorCategory], target: String, name: String? = nil) {
            self.categories = categories
            self.target = target
            self.name = name
            self.type = .categoryProcessor
        }

        private init(categories: [Datadog.LogsCategoryProcessorCategory], target: String, type: Datadog.LogsArrayMapCategorySubProcessor.TypeValue, name: String?) {
            self.categories = categories
            self.target = target
            self.type = type
            self.name = name
        }
    }
}

extension Datadog.LogsArrayMapCategorySubProcessor.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.LogsArrayMapCategorySubProcessor {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case categoryProcessor = "category-processor"
    }
}

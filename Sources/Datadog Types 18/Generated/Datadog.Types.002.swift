public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RecommendationsFilterRequestData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.RecommendationsFilterRequestData.TypeValue
        public var attributes: Datadog.RecommendationsFilterRequestDataAttributes?
        public var id: String?

        public init(attributes: Datadog.RecommendationsFilterRequestDataAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .recommendationsFilter
        }

        private init(type: Datadog.RecommendationsFilterRequestData.TypeValue, attributes: Datadog.RecommendationsFilterRequestDataAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.RecommendationsFilterRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.RecommendationsFilterRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case recommendationsFilter = "recommendations_filter"
    }
}

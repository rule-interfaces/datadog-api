public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpdateResourceEvaluationFiltersResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ResourceFilterAttributes
        public let type: Datadog.UpdateResourceEvaluationFiltersResponseData.TypeValue
        public var id: String?

        public init(attributes: Datadog.ResourceFilterAttributes, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .csmResourceFilter
        }

        private init(attributes: Datadog.ResourceFilterAttributes, type: Datadog.UpdateResourceEvaluationFiltersResponseData.TypeValue, id: String?) {
            self.attributes = attributes
            self.type = type
            self.id = id
        }
    }
}

extension Datadog.UpdateResourceEvaluationFiltersResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.UpdateResourceEvaluationFiltersResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case csmResourceFilter = "csm_resource_filter"
    }
}

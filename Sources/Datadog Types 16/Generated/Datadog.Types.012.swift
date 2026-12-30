public import Datadog_Types_1
public import Datadog_Types_10
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CaseInsightsData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.CaseInsightsAttributes
        public let type: Datadog.CaseInsightsData.TypeValue

        public init(attributes: Datadog.CaseInsightsAttributes) {
            self.attributes = attributes
            self.type = .`case`
        }

        private init(attributes: Datadog.CaseInsightsAttributes, type: Datadog.CaseInsightsData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.CaseInsightsData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.CaseInsightsData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case `case`
    }
}

import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonthlyCostAttributionBody: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.MonthlyCostAttributionBody.TypeValue.costByTag)
        public let type: Datadog.MonthlyCostAttributionBody.TypeValue
        public var attributes: Datadog.MonthlyCostAttributionAttributes?
        public var id: String?

        public init(attributes: Datadog.MonthlyCostAttributionAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .costByTag
        }

        private init(type: Datadog.MonthlyCostAttributionBody.TypeValue, attributes: Datadog.MonthlyCostAttributionAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.MonthlyCostAttributionBody.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.MonthlyCostAttributionBody {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case costByTag = "cost_by_tag"
    }
}

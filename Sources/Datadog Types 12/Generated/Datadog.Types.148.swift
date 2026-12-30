import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MonthlyResource: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.MonthlyResource.TypeValue.monthlyResource)
        public let type: Datadog.MonthlyResource.TypeValue
        public var attributes: Datadog.MonthlyResourceAttributes?
        public var id: String?

        public init(attributes: Datadog.MonthlyResourceAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .monthlyResource
        }

        private init(type: Datadog.MonthlyResource.TypeValue, attributes: Datadog.MonthlyResourceAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.MonthlyResource.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.MonthlyResource {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case monthlyResource = "monthly_resource"
    }
}

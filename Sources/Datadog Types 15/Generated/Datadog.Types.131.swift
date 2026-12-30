import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsageAttributionTypesBody: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.UsageAttributionTypesBody.TypeValue.usageAttributionTypes)
        public let type: Datadog.UsageAttributionTypesBody.TypeValue
        public var attributes: Datadog.UsageAttributionTypesAttributes?
        public var id: String?

        public init(attributes: Datadog.UsageAttributionTypesAttributes? = nil, id: String? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .usageAttributionTypes
        }

        private init(type: Datadog.UsageAttributionTypesBody.TypeValue, attributes: Datadog.UsageAttributionTypesAttributes?, id: String?) {
            self.type = type
            self.attributes = attributes
            self.id = id
        }
    }
}

extension Datadog.UsageAttributionTypesBody.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.UsageAttributionTypesBody {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case usageAttributionTypes = "usage_attribution_types"
    }
}

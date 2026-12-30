import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RestrictionQueryCreateData: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.RestrictionQueryCreateData.TypeValue.logsRestrictionQueries)
        public let type: Datadog.RestrictionQueryCreateData.TypeValue
        public var attributes: Datadog.RestrictionQueryCreateAttributes?

        public init(attributes: Datadog.RestrictionQueryCreateAttributes? = nil) {
            self.attributes = attributes
            self.type = .logsRestrictionQueries
        }

        private init(type: Datadog.RestrictionQueryCreateData.TypeValue, attributes: Datadog.RestrictionQueryCreateAttributes?) {
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.RestrictionQueryCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.RestrictionQueryCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case logsRestrictionQueries = "logs_restriction_queries"
    }
}

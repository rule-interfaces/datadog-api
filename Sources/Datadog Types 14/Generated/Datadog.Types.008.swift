import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RestrictionQueryUpdateData: Hashable, Sendable, JSON.Coded {
        @Absent(Datadog.RestrictionQueryUpdateData.TypeValue.logsRestrictionQueries)
        public let type: Datadog.RestrictionQueryUpdateData.TypeValue
        public var attributes: Datadog.RestrictionQueryUpdateAttributes?

        public init(attributes: Datadog.RestrictionQueryUpdateAttributes? = nil) {
            self.attributes = attributes
            self.type = .logsRestrictionQueries
        }

        private init(type: Datadog.RestrictionQueryUpdateData.TypeValue, attributes: Datadog.RestrictionQueryUpdateAttributes?) {
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.RestrictionQueryUpdateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.RestrictionQueryUpdateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case logsRestrictionQueries = "logs_restriction_queries"
    }
}

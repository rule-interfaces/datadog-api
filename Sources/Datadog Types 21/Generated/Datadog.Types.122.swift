public import Datadog_Types_1
public import Datadog_Types_17
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GovernanceInsightData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.GovernanceInsightAttributes
        public var id: String
        public let type: Datadog.GovernanceInsightData.TypeValue

        public init(attributes: Datadog.GovernanceInsightAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .insight
        }

        private init(attributes: Datadog.GovernanceInsightAttributes, id: String, type: Datadog.GovernanceInsightData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.GovernanceInsightData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.GovernanceInsightData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case insight
    }
}

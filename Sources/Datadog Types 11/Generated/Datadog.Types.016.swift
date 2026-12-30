public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GovernanceControlUpdateData: Hashable, Sendable, JSON.Coded {
        public let type: Datadog.GovernanceControlUpdateData.TypeValue
        public var attributes: Datadog.GovernanceControlUpdateAttributes?

        public init(attributes: Datadog.GovernanceControlUpdateAttributes? = nil) {
            self.attributes = attributes
            self.type = .governanceControl
        }

        private init(type: Datadog.GovernanceControlUpdateData.TypeValue, attributes: Datadog.GovernanceControlUpdateAttributes?) {
            self.type = type
            self.attributes = attributes
        }
    }
}

extension Datadog.GovernanceControlUpdateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.GovernanceControlUpdateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case governanceControl = "governance_control"
    }
}

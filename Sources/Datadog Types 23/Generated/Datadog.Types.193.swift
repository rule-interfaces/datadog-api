public import Datadog_Types_1
public import Datadog_Types_21
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GovernanceControlData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.GovernanceControlAttributes
        public var id: String
        public let type: Datadog.GovernanceControlData.TypeValue

        public init(attributes: Datadog.GovernanceControlAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .governanceControl
        }

        private init(attributes: Datadog.GovernanceControlAttributes, id: String, type: Datadog.GovernanceControlData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.GovernanceControlData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.GovernanceControlData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case governanceControl = "governance_control"
    }
}

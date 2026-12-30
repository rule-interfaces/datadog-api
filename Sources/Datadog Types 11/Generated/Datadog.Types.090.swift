public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GovernanceConfigData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.GovernanceConfigAttributes
        public var id: String
        public let type: Datadog.GovernanceConfigData.TypeValue

        public init(attributes: Datadog.GovernanceConfigAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .governanceConsoleConfig
        }

        private init(attributes: Datadog.GovernanceConfigAttributes, id: String, type: Datadog.GovernanceConfigData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.GovernanceConfigData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.GovernanceConfigData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case governanceConsoleConfig = "governance_console_config"
    }
}

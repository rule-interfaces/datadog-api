public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct OrgConfigWrite: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.OrgConfigWriteAttributes
        public let type: Datadog.OrgConfigWrite.TypeValue

        public init(attributes: Datadog.OrgConfigWriteAttributes) {
            self.attributes = attributes
            self.type = .orgConfigs
        }

        private init(attributes: Datadog.OrgConfigWriteAttributes, type: Datadog.OrgConfigWrite.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.OrgConfigWrite.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.OrgConfigWrite {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case orgConfigs = "org_configs"
    }
}

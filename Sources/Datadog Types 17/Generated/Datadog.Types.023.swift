public import Datadog_Types_1
public import Datadog_Types_11
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FleetAccessScopeCreateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.FleetAccessScopeCreateAttributes
        public let type: Datadog.FleetAccessScopeCreateData.TypeValue

        public init(attributes: Datadog.FleetAccessScopeCreateAttributes) {
            self.attributes = attributes
            self.type = .accessScope
        }

        private init(attributes: Datadog.FleetAccessScopeCreateAttributes, type: Datadog.FleetAccessScopeCreateData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.FleetAccessScopeCreateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.FleetAccessScopeCreateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case accessScope = "access_scope"
    }
}

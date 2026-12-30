public import Coder
public import Datadog_Types_1
public import Datadog_Types_11
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FleetAccessScope: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.FleetAccessScopeAttributes
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.FleetAccessScope.TypeValue

        public init(attributes: Datadog.FleetAccessScopeAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.attributes = attributes
            self.id = id
            self.type = .accessScope
        }

        private init(attributes: Datadog.FleetAccessScopeAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, type: Datadog.FleetAccessScope.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.FleetAccessScope.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.FleetAccessScope {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case accessScope = "access_scope"
    }
}

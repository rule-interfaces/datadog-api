public import Coder
public import Datadog_Types_1
public import Datadog_Types_11
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FleetAccessScopeUpdateData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.FleetAccessScopeUpdateAttributes
        public let type: Datadog.FleetAccessScopeUpdateData.TypeValue
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?

        public init(attributes: Datadog.FleetAccessScopeUpdateAttributes, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil) {
            self.attributes = attributes
            self.id = id
            self.type = .accessScope
        }

        private init(attributes: Datadog.FleetAccessScopeUpdateAttributes, type: Datadog.FleetAccessScopeUpdateData.TypeValue, id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?) {
            self.attributes = attributes
            self.type = type
            self.id = id
        }
    }
}

extension Datadog.FleetAccessScopeUpdateData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.FleetAccessScopeUpdateData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case accessScope = "access_scope"
    }
}

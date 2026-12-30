public import Coder
public import Datadog_Types_1
public import Datadog_Types_18
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ManagedOrgsData: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public var relationships: Datadog.ManagedOrgsRelationships
        public let type: Datadog.ManagedOrgsData.TypeValue

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, relationships: Datadog.ManagedOrgsRelationships) {
            self.id = id
            self.relationships = relationships
            self.type = .managedOrgs
        }

        private init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, relationships: Datadog.ManagedOrgsRelationships, type: Datadog.ManagedOrgsData.TypeValue) {
            self.id = id
            self.relationships = relationships
            self.type = type
        }
    }
}

extension Datadog.ManagedOrgsData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ManagedOrgsData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case managedOrgs = "managed_orgs"
    }
}

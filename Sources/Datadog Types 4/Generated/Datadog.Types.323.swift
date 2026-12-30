public import Coder
public import Datadog_Types_1
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MaintenanceDataRelationshipsLastModifiedByUserData: Hashable, Sendable, JSON.Coded {
        public var id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>
        public let type: Datadog.MaintenanceDataRelationshipsLastModifiedByUserData.TypeValue

        public init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>) {
            self.id = id
            self.type = .users
        }

        private init(id: Coder::Coder.Text<IETF.RFC.`9562`.UUID>, type: Datadog.MaintenanceDataRelationshipsLastModifiedByUserData.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.MaintenanceDataRelationshipsLastModifiedByUserData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.MaintenanceDataRelationshipsLastModifiedByUserData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case users
    }
}

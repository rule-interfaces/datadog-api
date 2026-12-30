public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MaintenanceTemplateDataRelationshipsLastModifiedByUserData: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.MaintenanceTemplateDataRelationshipsLastModifiedByUserData.TypeValue

        public init(id: String) {
            self.id = id
            self.type = .users
        }

        private init(id: String, type: Datadog.MaintenanceTemplateDataRelationshipsLastModifiedByUserData.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.MaintenanceTemplateDataRelationshipsLastModifiedByUserData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.MaintenanceTemplateDataRelationshipsLastModifiedByUserData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case users
    }
}

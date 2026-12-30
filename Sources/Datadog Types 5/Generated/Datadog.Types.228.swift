public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct MaintenanceTemplateDataRelationshipsStatusPageData: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.MaintenanceTemplateDataRelationshipsStatusPageData.TypeValue

        public init(id: String) {
            self.id = id
            self.type = .statusPages
        }

        private init(id: String, type: Datadog.MaintenanceTemplateDataRelationshipsStatusPageData.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.MaintenanceTemplateDataRelationshipsStatusPageData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.MaintenanceTemplateDataRelationshipsStatusPageData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case statusPages = "status_pages"
    }
}

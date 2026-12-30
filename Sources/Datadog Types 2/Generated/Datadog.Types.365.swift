public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DegradationTemplateDataRelationshipsStatusPageData: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.DegradationTemplateDataRelationshipsStatusPageData.TypeValue

        public init(id: String) {
            self.id = id
            self.type = .statusPages
        }

        private init(id: String, type: Datadog.DegradationTemplateDataRelationshipsStatusPageData.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.DegradationTemplateDataRelationshipsStatusPageData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.DegradationTemplateDataRelationshipsStatusPageData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case statusPages = "status_pages"
    }
}

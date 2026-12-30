public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct DegradationUpdateDataRelationshipsStatusPageData: Hashable, Sendable, JSON.Coded {
        public var id: String
        public let type: Datadog.DegradationUpdateDataRelationshipsStatusPageData.TypeValue

        public init(id: String) {
            self.id = id
            self.type = .statusPages
        }

        private init(id: String, type: Datadog.DegradationUpdateDataRelationshipsStatusPageData.TypeValue) {
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.DegradationUpdateDataRelationshipsStatusPageData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.DegradationUpdateDataRelationshipsStatusPageData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case statusPages = "status_pages"
    }
}

public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ArchiveSearchResponseData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ArchiveSearchResponseAttributes
        public var id: String
        public let type: Datadog.ArchiveSearchResponseData.TypeValue

        public init(attributes: Datadog.ArchiveSearchResponseAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .archiveSearch
        }

        private init(attributes: Datadog.ArchiveSearchResponseAttributes, id: String, type: Datadog.ArchiveSearchResponseData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.ArchiveSearchResponseData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ArchiveSearchResponseData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case archiveSearch = "archive_search"
    }
}

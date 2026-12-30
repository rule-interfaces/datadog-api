public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ArchiveSearchRehydrateRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ArchiveSearchRehydrateRequestAttributes
        public let type: Datadog.ArchiveSearchRehydrateRequestData.TypeValue

        public init(attributes: Datadog.ArchiveSearchRehydrateRequestAttributes) {
            self.attributes = attributes
            self.type = .archiveSearch
        }

        private init(attributes: Datadog.ArchiveSearchRehydrateRequestAttributes, type: Datadog.ArchiveSearchRehydrateRequestData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.ArchiveSearchRehydrateRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ArchiveSearchRehydrateRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case archiveSearch = "archive_search"
    }
}

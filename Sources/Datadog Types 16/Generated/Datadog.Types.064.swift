public import Datadog_Types_1
public import Datadog_Types_9
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ArchiveSearchCreateRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.ArchiveSearchCreateRequestAttributes
        public let type: Datadog.ArchiveSearchCreateRequestData.TypeValue

        public init(attributes: Datadog.ArchiveSearchCreateRequestAttributes) {
            self.attributes = attributes
            self.type = .archiveSearch
        }

        private init(attributes: Datadog.ArchiveSearchCreateRequestAttributes, type: Datadog.ArchiveSearchCreateRequestData.TypeValue) {
            self.attributes = attributes
            self.type = type
        }
    }
}

extension Datadog.ArchiveSearchCreateRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.ArchiveSearchCreateRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case archiveSearch = "archive_search"
    }
}

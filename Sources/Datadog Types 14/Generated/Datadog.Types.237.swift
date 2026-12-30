public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityFilterVersionEntry: Hashable, Sendable, JSON.Coded {
        public var exclusionFilters: [Datadog.SecurityFilterExclusionFilterResponse]
        public let filteredDataType: Datadog.SecurityFilterVersionEntry.FilteredDataType
        public var id: String
        public var isBuiltin: Bool
        public var isEnabled: Bool
        public var name: String
        public var query: String
        public var version: Int32

        public init(exclusionFilters: [Datadog.SecurityFilterExclusionFilterResponse], id: String, isBuiltin: Bool, isEnabled: Bool, name: String, query: String, version: Int32) {
            self.exclusionFilters = exclusionFilters
            self.id = id
            self.isBuiltin = isBuiltin
            self.isEnabled = isEnabled
            self.name = name
            self.query = query
            self.version = version
            self.filteredDataType = .logs
        }

        private init(
            exclusionFilters: [Datadog.SecurityFilterExclusionFilterResponse],
            filteredDataType: Datadog.SecurityFilterVersionEntry.FilteredDataType,
            id: String,
            isBuiltin: Bool,
            isEnabled: Bool,
            name: String,
            query: String,
            version: Int32
        ) {
            self.exclusionFilters = exclusionFilters
            self.filteredDataType = filteredDataType
            self.id = id
            self.isBuiltin = isBuiltin
            self.isEnabled = isEnabled
            self.name = name
            self.query = query
            self.version = version
        }
    }
}

extension Datadog.SecurityFilterVersionEntry.FilteredDataType {
    public var description: String { rawValue }
}

extension Datadog.SecurityFilterVersionEntry {
    public enum FilteredDataType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case logs
    }
}

public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityFilterAttributes: Hashable, Sendable, JSON.Coded {
        public var exclusionFilters: [Datadog.SecurityFilterExclusionFilterResponse]?
        public var filteredDataType: String?
        public var isBuiltin: Bool?
        public var isEnabled: Bool?
        public var name: String?
        public var query: String?
        public var version: Int32?

        public init(
            exclusionFilters: [Datadog.SecurityFilterExclusionFilterResponse]? = nil,
            filteredDataType: String? = nil,
            isBuiltin: Bool? = nil,
            isEnabled: Bool? = nil,
            name: String? = nil,
            query: String? = nil,
            version: Int32? = nil
        ) {
            self.exclusionFilters = exclusionFilters
            self.filteredDataType = filteredDataType
            self.isBuiltin = isBuiltin
            self.isEnabled = isEnabled
            self.name = name
            self.query = query
            self.version = version
        }
    }
}

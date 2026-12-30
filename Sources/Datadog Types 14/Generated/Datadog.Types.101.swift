public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityFilterCreateAttributes: Hashable, Sendable, JSON.Coded {
        public var exclusionFilters: [Datadog.SecurityFilterExclusionFilter]
        public let filteredDataType: Datadog.SecurityFilterCreateAttributes.FilteredDataType
        public var isEnabled: Bool
        public var name: String
        public var query: String

        public init(exclusionFilters: [Datadog.SecurityFilterExclusionFilter], isEnabled: Bool, name: String, query: String) {
            self.exclusionFilters = exclusionFilters
            self.isEnabled = isEnabled
            self.name = name
            self.query = query
            self.filteredDataType = .logs
        }

        private init(
            exclusionFilters: [Datadog.SecurityFilterExclusionFilter],
            filteredDataType: Datadog.SecurityFilterCreateAttributes.FilteredDataType,
            isEnabled: Bool,
            name: String,
            query: String
        ) {
            self.exclusionFilters = exclusionFilters
            self.filteredDataType = filteredDataType
            self.isEnabled = isEnabled
            self.name = name
            self.query = query
        }
    }
}

extension Datadog.SecurityFilterCreateAttributes.FilteredDataType {
    public var description: String { rawValue }
}

extension Datadog.SecurityFilterCreateAttributes {
    public enum FilteredDataType: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case logs
    }
}

public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentUserDefinedFieldMetadata: Hashable, Sendable, JSON.Coded {
        public var category: String
        public var searchLimitParam: String
        public var searchParams: JSON
        public var searchQueryParam: String
        public var searchResultPath: String
        public var searchUrl: String

        public init(category: String, searchLimitParam: String, searchParams: JSON, searchQueryParam: String, searchResultPath: String, searchUrl: String) {
            self.category = category
            self.searchLimitParam = searchLimitParam
            self.searchParams = searchParams
            self.searchQueryParam = searchQueryParam
            self.searchResultPath = searchResultPath
            self.searchUrl = searchUrl
        }
    }
}

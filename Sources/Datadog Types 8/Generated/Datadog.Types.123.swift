public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UsageSummaryAvailableFieldsAttributes: Hashable, Sendable, JSON.Coded {
        public var dateFields: [String]?
        public var dateOrgFields: [String]?
        public var responseFields: [String]?

        public init(dateFields: [String]? = nil, dateOrgFields: [String]? = nil, responseFields: [String]? = nil) {
            self.dateFields = dateFields
            self.dateOrgFields = dateOrgFields
            self.responseFields = responseFields
        }
    }
}

public import Datadog_Types_1
public import Datadog_Types_21
public import Datadog_Types_23
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IncidentImportResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.IncidentImportResponseData
        public var included: [Datadog.IncidentImportResponseIncludedItem]?

        @inline(never)
        public init(data: Datadog.IncidentImportResponseData, included: [Datadog.IncidentImportResponseIncludedItem]? = nil) {
            self.data = data
            self.included = included
        }
    }
}

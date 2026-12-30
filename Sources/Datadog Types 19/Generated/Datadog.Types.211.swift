public import Datadog_Types_1
public import Datadog_Types_13
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ReportScheduleListResponseRelationships: Hashable, Sendable, JSON.Coded {
        public var author: Datadog.ReportScheduleAuthorRelationship
        public var resource: Datadog.ReportScheduleListResourceRelationship?

        public init(author: Datadog.ReportScheduleAuthorRelationship, resource: Datadog.ReportScheduleListResourceRelationship? = nil) {
            self.author = author
            self.resource = resource
        }
    }
}

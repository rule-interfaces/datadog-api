public import Datadog_Types_1
public import Datadog_Types_4
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct JiraIntegrationMetadata: Hashable, Sendable, JSON.Coded {
        public var issues: [Datadog.JiraIntegrationMetadataIssuesItem]

        public init(issues: [Datadog.JiraIntegrationMetadataIssuesItem]) {
            self.issues = issues
        }
    }
}

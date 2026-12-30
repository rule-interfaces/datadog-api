public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ServiceDefinitionV1Org: Hashable, Sendable, JSON.Coded {
        public var application: String?
        public var team: String?

        public init(application: String? = nil, team: String? = nil) {
            self.application = application
            self.team = team
        }
    }
}

public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct GCPServiceAccountMeta: Hashable, Sendable, JSON.Coded {
        public var accessibleProjects: [String]?

        public init(accessibleProjects: [String]? = nil) {
            self.accessibleProjects = accessibleProjects
        }
    }
}

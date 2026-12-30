public import Datadog_Types_1
public import Datadog_Types_24
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectsResponse: Hashable, Sendable, JSON.Coded {
        public var data: [Datadog.Project]?

        public init(data: [Datadog.Project]? = nil) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ProjectResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.Project?

        public init(data: Datadog.Project? = nil) {
            self.data = data
        }
    }
}

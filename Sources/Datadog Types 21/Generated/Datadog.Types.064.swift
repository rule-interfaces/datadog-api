public import Datadog_Types_1
public import Datadog_Types_18
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ModelLabProjectResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ModelLabProjectData

        public init(data: Datadog.ModelLabProjectData) {
            self.data = data
        }
    }
}

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ModelLabRunArtifactsResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ModelLabRunArtifactsData

        public init(data: Datadog.ModelLabRunArtifactsData) {
            self.data = data
        }
    }
}

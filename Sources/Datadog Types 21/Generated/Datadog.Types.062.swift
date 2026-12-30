public import Datadog_Types_1
public import Datadog_Types_18
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ModelLabProjectArtifactsResponse: Hashable, Sendable, JSON.Coded {
        public var data: Datadog.ModelLabProjectArtifactsData

        public init(data: Datadog.ModelLabProjectArtifactsData) {
            self.data = data
        }
    }
}

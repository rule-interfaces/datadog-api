public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ModelLabProjectArtifactsAttributes: Hashable, Sendable, JSON.Coded {
        public var files: [Datadog.ModelLabArtifactInfo]

        public init(files: [Datadog.ModelLabArtifactInfo]) {
            self.files = files
        }
    }
}

public import Datadog_Types_1
public import Datadog_Types_5
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ModelLabRunArtifactsAttributes: Hashable, Sendable, JSON.Coded {
        public var files: [Datadog.ModelLabArtifactObjectInfo]
        public var pathInProject: String

        public init(files: [Datadog.ModelLabArtifactObjectInfo], pathInProject: String) {
            self.files = files
            self.pathInProject = pathInProject
        }
    }
}

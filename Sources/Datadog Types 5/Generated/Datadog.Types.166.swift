public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ModelLabArtifactObjectInfo: Hashable, Sendable, JSON.Coded {
        public var isDir: Bool
        public var path: String
        public var fileSize: Int64?

        public init(isDir: Bool, path: String, fileSize: Int64? = nil) {
            self.isDir = isDir
            self.path = path
            self.fileSize = fileSize
        }
    }
}

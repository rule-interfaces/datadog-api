public import Datadog_Types_1
public import Datadog_Types_7
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SourcemapFileData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.SourcemapFileAttributes
        public var id: String
        public let type: Datadog.SourcemapFileData.TypeValue

        public init(attributes: Datadog.SourcemapFileAttributes, id: String) {
            self.attributes = attributes
            self.id = id
            self.type = .sourcemapFiles
        }

        private init(attributes: Datadog.SourcemapFileAttributes, id: String, type: Datadog.SourcemapFileData.TypeValue) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.SourcemapFileData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.SourcemapFileData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case sourcemapFiles = "sourcemap_files"
    }
}

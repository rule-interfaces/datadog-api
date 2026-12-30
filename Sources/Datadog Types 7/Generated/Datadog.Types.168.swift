import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SourcemapFileAttributes: Hashable, Sendable, JSON.Coded {
        public var file: String
        public var mappings: String
        @Named("minifiedLineLengths")
        public var minifiedLineLengths: [Int64]
        public var names: [JSON]
        @Named("sourceRoot")
        public var sourceRoot: String
        public var sources: [String]
        @Named("sourcesContent")
        public var sourcesContent: [String]
        public var version: Int64

        public init(file: String, mappings: String, minifiedLineLengths: [Int64], names: [JSON], sourceRoot: String, sources: [String], sourcesContent: [String], version: Int64) {
            self.file = file
            self.mappings = mappings
            self.minifiedLineLengths = minifiedLineLengths
            self.names = names
            self.sourceRoot = sourceRoot
            self.sources = sources
            self.sourcesContent = sourcesContent
            self.version = version
        }
    }
}

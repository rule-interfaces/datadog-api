public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_21
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct PatchTableRequestDataAttributes: Hashable, Sendable, JSON.Coded {
        public var description: String?
        public var fileMetadata: Datadog.PatchTableRequestDataAttributesFileMetadata?
        public var schema: Datadog.PatchTableRequestDataAttributesSchema?
        public var tags: [String]?

        public init(
            description: String? = nil,
            fileMetadata: Datadog.PatchTableRequestDataAttributesFileMetadata? = nil,
            schema: Datadog.PatchTableRequestDataAttributesSchema? = nil,
            tags: [String]? = nil
        ) {
            self.description = description
            self.fileMetadata = fileMetadata
            self.schema = schema
            self.tags = tags
        }
    }
}

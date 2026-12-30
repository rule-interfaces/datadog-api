public import Datadog_Types_1
public import Datadog_Types_10
public import Datadog_Types_20
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CreateTableRequestDataAttributes: Hashable, Sendable, JSON.Coded {
        public var schema: Datadog.CreateTableRequestDataAttributesSchema
        public var source: Datadog.CreateTableRequestDataAttributes.Source
        public var tableName: String
        public var description: String?
        public var fileMetadata: Datadog.CreateTableRequestDataAttributesFileMetadata?
        public var tags: [String]?

        public init(
            schema: Datadog.CreateTableRequestDataAttributesSchema,
            source: Datadog.CreateTableRequestDataAttributes.Source,
            tableName: String,
            description: String? = nil,
            fileMetadata: Datadog.CreateTableRequestDataAttributesFileMetadata? = nil,
            tags: [String]? = nil
        ) {
            self.schema = schema
            self.source = source
            self.tableName = tableName
            self.description = description
            self.fileMetadata = fileMetadata
            self.tags = tags
        }
    }
}

extension Datadog.CreateTableRequestDataAttributes.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "LOCAL_FILE": .localFile
            case "S3": .s3
            case "GCS": .gcs
            case "AZURE": .azure
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .localFile: "LOCAL_FILE"
        case .s3: "S3"
        case .gcs: "GCS"
        case .azure: "AZURE"
        case .other(let value): value
        }
    }
}

extension Datadog.CreateTableRequestDataAttributes {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case localFile
        case s3
        case gcs
        case azure
        case other(String)
    }
}

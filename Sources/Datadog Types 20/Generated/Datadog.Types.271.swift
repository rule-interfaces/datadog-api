public import Datadog_Types_1
public import Datadog_Types_16
public import Datadog_Types_2
public import JSON

extension Datadog {
    public enum CreateTableRequestDataAttributesFileMetadata: Hashable, Sendable, JSON.Coded {
        indirect case createTableRequestDataAttributesFileMetadataCloudStorage(Datadog.CreateTableRequestDataAttributesFileMetadataCloudStorage)
        indirect case createTableRequestDataAttributesFileMetadataLocalFile(Datadog.CreateTableRequestDataAttributesFileMetadataLocalFile)
        case other(JSON)
    }
}

extension Datadog.CreateTableRequestDataAttributesFileMetadata {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Datadog.has(json, ["access_details", "sync_enabled"]) {
                    return .createTableRequestDataAttributesFileMetadataCloudStorage(try Datadog.CreateTableRequestDataAttributesFileMetadataCloudStorage.coder.parse(json: json))
                }
                if json.isObject && Datadog.has(json, ["upload_id"]) {
                    return .createTableRequestDataAttributesFileMetadataLocalFile(try Datadog.CreateTableRequestDataAttributesFileMetadataLocalFile.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .createTableRequestDataAttributesFileMetadataCloudStorage(let value): try Datadog.CreateTableRequestDataAttributesFileMetadataCloudStorage.coder.json(value)
                case .createTableRequestDataAttributesFileMetadataLocalFile(let value): try Datadog.CreateTableRequestDataAttributesFileMetadataLocalFile.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

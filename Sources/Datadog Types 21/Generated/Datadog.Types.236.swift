public import Datadog_Types_1
public import Datadog_Types_18
public import Datadog_Types_6
public import JSON

extension Datadog {
    public enum PatchTableRequestDataAttributesFileMetadata: Hashable, Sendable, JSON.Coded {
        indirect case patchTableRequestDataAttributesFileMetadataCloudStorage(Datadog.PatchTableRequestDataAttributesFileMetadataCloudStorage)
        indirect case patchTableRequestDataAttributesFileMetadataLocalFile(Datadog.PatchTableRequestDataAttributesFileMetadataLocalFile)
        case other(JSON)
    }
}

extension Datadog.PatchTableRequestDataAttributesFileMetadata {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Datadog.has(json, ["upload_id"]) {
                    return .patchTableRequestDataAttributesFileMetadataLocalFile(try Datadog.PatchTableRequestDataAttributesFileMetadataLocalFile.coder.parse(json: json))
                }
                if json.isObject { return .patchTableRequestDataAttributesFileMetadataCloudStorage(try Datadog.PatchTableRequestDataAttributesFileMetadataCloudStorage.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .patchTableRequestDataAttributesFileMetadataCloudStorage(let value): try Datadog.PatchTableRequestDataAttributesFileMetadataCloudStorage.coder.json(value)
                case .patchTableRequestDataAttributesFileMetadataLocalFile(let value): try Datadog.PatchTableRequestDataAttributesFileMetadataLocalFile.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

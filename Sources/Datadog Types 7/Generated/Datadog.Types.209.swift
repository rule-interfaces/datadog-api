public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct ScannedAssetMetadataAsset: Hashable, Sendable, JSON.Coded {
        public var name: String
        public var type: Datadog.ScannedAssetMetadataAsset.TypeValue

        public init(name: String, type: Datadog.ScannedAssetMetadataAsset.TypeValue) {
            self.name = name
            self.type = type
        }
    }
}

extension Datadog.ScannedAssetMetadataAsset.TypeValue {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "Host": .host
            case "HostImage": .hostImage
            case "Image": .image
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .host: "Host"
        case .hostImage: "HostImage"
        case .image: "Image"
        case .other(let value): value
        }
    }
}

extension Datadog.ScannedAssetMetadataAsset {
    public enum TypeValue: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case host
        case hostImage
        case image
        case other(String)
    }
}

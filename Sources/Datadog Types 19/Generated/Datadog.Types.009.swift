public import Datadog_Types_1
public import Datadog_Types_15
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct UpsertCloudInventorySyncConfigRequestData: Hashable, Sendable, JSON.Coded {
        public var attributes: Datadog.UpsertCloudInventorySyncConfigRequestAttributes
        public var id: Datadog.UpsertCloudInventorySyncConfigRequestData.Id
        public let type: Datadog.UpsertCloudInventorySyncConfigRequestData.TypeValue

        public init(attributes: Datadog.UpsertCloudInventorySyncConfigRequestAttributes, id: Datadog.UpsertCloudInventorySyncConfigRequestData.Id) {
            self.attributes = attributes
            self.id = id
            self.type = .cloudProvider
        }

        private init(
            attributes: Datadog.UpsertCloudInventorySyncConfigRequestAttributes,
            id: Datadog.UpsertCloudInventorySyncConfigRequestData.Id,
            type: Datadog.UpsertCloudInventorySyncConfigRequestData.TypeValue
        ) {
            self.attributes = attributes
            self.id = id
            self.type = type
        }
    }
}

extension Datadog.UpsertCloudInventorySyncConfigRequestData.Id {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "aws": .aws
            case "gcp": .gcp
            case "azure": .azure
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .aws: "aws"
        case .gcp: "gcp"
        case .azure: "azure"
        case .other(let value): value
        }
    }
}

extension Datadog.UpsertCloudInventorySyncConfigRequestData.TypeValue {
    public var description: String { rawValue }
}

extension Datadog.UpsertCloudInventorySyncConfigRequestData {
    public enum Id: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case aws
        case gcp
        case azure
        case other(String)
    }
}

extension Datadog.UpsertCloudInventorySyncConfigRequestData {
    public enum TypeValue: String, Hashable, Sendable, JSON.Coded, CustomStringConvertible {
        case cloudProvider = "cloud_provider"
    }
}

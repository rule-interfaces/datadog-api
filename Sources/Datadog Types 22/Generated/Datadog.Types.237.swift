public import Datadog_Types_1
public import Datadog_Types_15
public import Datadog_Types_19
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct TableResultV2DataAttributes: Hashable, Sendable, JSON.Coded {
        public var createdBy: String?
        public var description: String?
        public var fileMetadata: Datadog.TableResultV2DataAttributesFileMetadata?
        public var lastUpdatedBy: String?
        public var rowCount: Int64?
        public var schema: Datadog.TableResultV2DataAttributesSchema?
        public var source: Datadog.TableResultV2DataAttributes.Source?
        public var status: String?
        public var tableName: String?
        public var tags: [String]?
        public var updatedAt: String?

        public init(
            createdBy: String? = nil,
            description: String? = nil,
            fileMetadata: Datadog.TableResultV2DataAttributesFileMetadata? = nil,
            lastUpdatedBy: String? = nil,
            rowCount: Int64? = nil,
            schema: Datadog.TableResultV2DataAttributesSchema? = nil,
            source: Datadog.TableResultV2DataAttributes.Source? = nil,
            status: String? = nil,
            tableName: String? = nil,
            tags: [String]? = nil,
            updatedAt: String? = nil
        ) {
            self.createdBy = createdBy
            self.description = description
            self.fileMetadata = fileMetadata
            self.lastUpdatedBy = lastUpdatedBy
            self.rowCount = rowCount
            self.schema = schema
            self.source = source
            self.status = status
            self.tableName = tableName
            self.tags = tags
            self.updatedAt = updatedAt
        }
    }
}

extension Datadog.TableResultV2DataAttributes.Source {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "LOCAL_FILE": .localFile
            case "S3": .s3
            case "GCS": .gcs
            case "AZURE": .azure
            case "SERVICENOW": .servicenow
            case "SALESFORCE": .salesforce
            case "DATABRICKS": .databricks
            case "SNOWFLAKE": .snowflake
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
        case .servicenow: "SERVICENOW"
        case .salesforce: "SALESFORCE"
        case .databricks: "DATABRICKS"
        case .snowflake: "SNOWFLAKE"
        case .other(let value): value
        }
    }
}

extension Datadog.TableResultV2DataAttributes {
    public enum Source: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case localFile
        case s3
        case gcs
        case azure
        case servicenow
        case salesforce
        case databricks
        case snowflake
        case other(String)
    }
}

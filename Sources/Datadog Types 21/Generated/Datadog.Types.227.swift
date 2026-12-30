public import Datadog_Types_1
public import Datadog_Types_12
public import Datadog_Types_17
public import JSON

extension Datadog {
    public enum LogsArchiveCreateRequestDestination: Hashable, Sendable, JSON.Coded {
        indirect case logsArchiveDestinationAzure(Datadog.LogsArchiveDestinationAzure)
        indirect case logsArchiveDestinationGcs(Datadog.LogsArchiveDestinationGCS)
        indirect case logsArchiveDestinationS3(Datadog.LogsArchiveDestinationS3)
        case other(JSON)
    }
}

extension Datadog.LogsArchiveCreateRequestDestination {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("azure") { return .logsArchiveDestinationAzure(try Datadog.LogsArchiveDestinationAzure.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("gcs") { return .logsArchiveDestinationGcs(try Datadog.LogsArchiveDestinationGCS.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("s3") { return .logsArchiveDestinationS3(try Datadog.LogsArchiveDestinationS3.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .logsArchiveDestinationAzure(let value): try Datadog.LogsArchiveDestinationAzure.coder.json(value)
                case .logsArchiveDestinationGcs(let value): try Datadog.LogsArchiveDestinationGCS.coder.json(value)
                case .logsArchiveDestinationS3(let value): try Datadog.LogsArchiveDestinationS3.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

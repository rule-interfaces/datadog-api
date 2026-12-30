public import Datadog_Types_1
public import Datadog_Types_4
public import JSON

extension Datadog {
    public enum LogsArchiveIntegrationS3: Hashable, Sendable, JSON.Coded {
        indirect case logsArchiveIntegrationS3AccessKey(Datadog.LogsArchiveIntegrationS3AccessKey)
        indirect case logsArchiveIntegrationS3Role(Datadog.LogsArchiveIntegrationS3Role)
        case other(JSON)
    }
}

extension Datadog.LogsArchiveIntegrationS3 {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Datadog.has(json, ["account_id", "role_name"]) { return .logsArchiveIntegrationS3Role(try Datadog.LogsArchiveIntegrationS3Role.coder.parse(json: json)) }
                if json.isObject && Datadog.has(json, ["access_key_id"]) { return .logsArchiveIntegrationS3AccessKey(try Datadog.LogsArchiveIntegrationS3AccessKey.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .logsArchiveIntegrationS3AccessKey(let value): try Datadog.LogsArchiveIntegrationS3AccessKey.coder.json(value)
                case .logsArchiveIntegrationS3Role(let value): try Datadog.LogsArchiveIntegrationS3Role.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

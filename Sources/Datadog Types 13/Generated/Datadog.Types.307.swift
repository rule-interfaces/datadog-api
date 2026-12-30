public import Datadog_Types_1
public import Datadog_Types_5
public import JSON

extension Datadog {
    public enum ObservabilityPipelineWebsocketSourceTls: Hashable, Sendable, JSON.Coded {
        indirect case observabilityPipelineWebsocketSourceTlsEnabled(Datadog.ObservabilityPipelineWebsocketSourceTlsEnabled)
        indirect case observabilityPipelineWebsocketSourceTlsWithClientCert(Datadog.ObservabilityPipelineWebsocketSourceTlsWithClientCert)
        case other(JSON)
    }
}

extension Datadog.ObservabilityPipelineWebsocketSourceTls {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["mode"] == .string("with_client_cert") {
                    return .observabilityPipelineWebsocketSourceTlsWithClientCert(try Datadog.ObservabilityPipelineWebsocketSourceTlsWithClientCert.coder.parse(json: json))
                }
                if json.isObject && json["mode"] == .string("enabled") {
                    return .observabilityPipelineWebsocketSourceTlsEnabled(try Datadog.ObservabilityPipelineWebsocketSourceTlsEnabled.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .observabilityPipelineWebsocketSourceTlsEnabled(let value): try Datadog.ObservabilityPipelineWebsocketSourceTlsEnabled.coder.json(value)
                case .observabilityPipelineWebsocketSourceTlsWithClientCert(let value): try Datadog.ObservabilityPipelineWebsocketSourceTlsWithClientCert.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

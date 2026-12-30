public import Datadog_Types_1
public import Datadog_Types_5
public import JSON

extension Datadog {
    public enum ObservabilityPipelineBufferOptions: Hashable, Sendable, JSON.Coded {
        indirect case observabilityPipelineDiskBufferOptions(Datadog.ObservabilityPipelineDiskBufferOptions)
        indirect case observabilityPipelineMemoryBufferOptions(Datadog.ObservabilityPipelineMemoryBufferOptions)
        indirect case observabilityPipelineMemoryBufferSizeOptions(Datadog.ObservabilityPipelineMemoryBufferSizeOptions)
        case other(JSON)
    }
}

extension Datadog.ObservabilityPipelineBufferOptions {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["type"] == .string("disk") { return .observabilityPipelineDiskBufferOptions(try Datadog.ObservabilityPipelineDiskBufferOptions.coder.parse(json: json)) }
                if json.isObject && json["type"] == .string("memory") {
                    do throws(JSON.Error) {
                        return .observabilityPipelineMemoryBufferOptions(try Datadog.ObservabilityPipelineMemoryBufferOptions.coder.parse(json: json))
                    } catch {}
                }
                if json.isObject && json["type"] == .string("memory") {
                    return .observabilityPipelineMemoryBufferSizeOptions(try Datadog.ObservabilityPipelineMemoryBufferSizeOptions.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .observabilityPipelineDiskBufferOptions(let value): try Datadog.ObservabilityPipelineDiskBufferOptions.coder.json(value)
                case .observabilityPipelineMemoryBufferOptions(let value): try Datadog.ObservabilityPipelineMemoryBufferOptions.coder.json(value)
                case .observabilityPipelineMemoryBufferSizeOptions(let value): try Datadog.ObservabilityPipelineMemoryBufferSizeOptions.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

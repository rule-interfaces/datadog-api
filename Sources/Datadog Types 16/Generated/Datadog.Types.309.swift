public import Datadog_Types_1
public import Datadog_Types_9
public import JSON

extension Datadog {
    public enum CIAppPipelineEventJob: Hashable, Sendable, JSON.Coded {
        indirect case ciAppPipelineEventFinishedJob(Datadog.CIAppPipelineEventFinishedJob)
        indirect case ciAppPipelineEventInProgressJob(Datadog.CIAppPipelineEventInProgressJob)
        case other(JSON)
    }
}

extension Datadog.CIAppPipelineEventJob {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["level"] == .string("job") && json["status"] == .string("running") {
                    return .ciAppPipelineEventInProgressJob(try Datadog.CIAppPipelineEventInProgressJob.coder.parse(json: json))
                }
                if json.isObject && json["level"] == .string("job") { return .ciAppPipelineEventFinishedJob(try Datadog.CIAppPipelineEventFinishedJob.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .ciAppPipelineEventFinishedJob(let value): try Datadog.CIAppPipelineEventFinishedJob.coder.json(value)
                case .ciAppPipelineEventInProgressJob(let value): try Datadog.CIAppPipelineEventInProgressJob.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

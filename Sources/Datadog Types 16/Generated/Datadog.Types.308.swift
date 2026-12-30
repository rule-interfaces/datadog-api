public import Datadog_Types_1
public import Datadog_Types_9
public import JSON

extension Datadog {
    public enum CIAppPipelineEventPipeline: Hashable, Sendable, JSON.Coded {
        indirect case ciAppPipelineEventFinishedPipeline(Datadog.CIAppPipelineEventFinishedPipeline)
        indirect case ciAppPipelineEventInProgressPipeline(Datadog.CIAppPipelineEventInProgressPipeline)
        case other(JSON)
    }
}

extension Datadog.CIAppPipelineEventPipeline {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["level"] == .string("pipeline") && json["status"] == .string("running") {
                    return .ciAppPipelineEventInProgressPipeline(try Datadog.CIAppPipelineEventInProgressPipeline.coder.parse(json: json))
                }
                if json.isObject && json["level"] == .string("pipeline") { return .ciAppPipelineEventFinishedPipeline(try Datadog.CIAppPipelineEventFinishedPipeline.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .ciAppPipelineEventFinishedPipeline(let value): try Datadog.CIAppPipelineEventFinishedPipeline.coder.json(value)
                case .ciAppPipelineEventInProgressPipeline(let value): try Datadog.CIAppPipelineEventInProgressPipeline.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

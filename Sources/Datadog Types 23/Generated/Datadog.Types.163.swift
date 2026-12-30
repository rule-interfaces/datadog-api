public import Datadog_Types_1
public import Datadog_Types_22
public import JSON

extension Datadog {
    public enum SLOSliSpec: Hashable, Sendable, JSON.Coded {
        indirect case sloTimeSliceSpec(Datadog.SLOTimeSliceSpec)
        indirect case sloCountSpec(Datadog.SLOCountSpec)
        case other(JSON)
    }
}

extension Datadog.SLOSliSpec {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && Datadog.has(json, ["time_slice"]) { return .sloTimeSliceSpec(try Datadog.SLOTimeSliceSpec.coder.parse(json: json)) }
                if json.isObject && Datadog.has(json, ["count"]) { return .sloCountSpec(try Datadog.SLOCountSpec.coder.parse(json: json)) }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .sloTimeSliceSpec(let value): try Datadog.SLOTimeSliceSpec.coder.json(value)
                case .sloCountSpec(let value): try Datadog.SLOCountSpec.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

public import Datadog_Types_1
public import Datadog_Types_13
public import Datadog_Types_6
public import JSON

extension Datadog {
    public enum RUMRecoveryCreateAttributes: Hashable, Sendable, JSON.Coded {
        indirect case rumRecoverySessionsCreateAttributes(Datadog.RUMRecoverySessionsCreateAttributes)
        indirect case rumRecoveryBatchCreateAttributes(Datadog.RUMRecoveryBatchCreateAttributes)
        case other(JSON)
    }
}

extension Datadog.RUMRecoveryCreateAttributes {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject && json["request_type"] == .string("batch") { return .rumRecoveryBatchCreateAttributes(try Datadog.RUMRecoveryBatchCreateAttributes.coder.parse(json: json)) }
                if json.isObject && json["request_type"] == .string("sessions") {
                    return .rumRecoverySessionsCreateAttributes(try Datadog.RUMRecoverySessionsCreateAttributes.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .rumRecoverySessionsCreateAttributes(let value): try Datadog.RUMRecoverySessionsCreateAttributes.coder.json(value)
                case .rumRecoveryBatchCreateAttributes(let value): try Datadog.RUMRecoveryBatchCreateAttributes.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

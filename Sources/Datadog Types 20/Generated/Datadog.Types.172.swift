public import Datadog_Types_1
public import Datadog_Types_16
public import JSON

extension Datadog {
    public enum ExperimentsCreateHoldoutV2RequestDataAttributes: Hashable, Sendable, JSON.Coded {
        indirect case experimentsCreateManagedHoldoutV2RequestAttributes(Datadog.ExperimentsCreateManagedHoldoutV2RequestAttributes)
        indirect case experimentsCreateExternalHoldoutV2RequestAttributes(Datadog.ExperimentsCreateExternalHoldoutV2RequestAttributes)
        case other(JSON)
    }
}

extension Datadog.ExperimentsCreateHoldoutV2RequestDataAttributes {
    public static var coder: Datadog.Alternatives<Self> {
        .init(
            read: { (json: JSON) throws(JSON.Error) in
                if json.isObject
                    && Datadog.has(
                        json,
                        [
                            "analysis_end",
                            "analysis_start",
                            "decision_metrics",
                            "experiment_inclusion_end",
                            "experiment_inclusion_start",
                            "exposure_sql_model_id",
                            "key",
                            "name",
                            "status_quo_weight",
                            "subject_type_id",
                            "traffic_allocation",
                            "uses_datadog_feature_flags",
                        ]
                    )
                {
                    return .experimentsCreateExternalHoldoutV2RequestAttributes(try Datadog.ExperimentsCreateExternalHoldoutV2RequestAttributes.coder.parse(json: json))
                }
                if json.isObject
                    && Datadog.has(
                        json,
                        [
                            "analysis_end",
                            "analysis_start",
                            "decision_metrics",
                            "experiment_inclusion_end",
                            "experiment_inclusion_start",
                            "holdout_type",
                            "name",
                            "subject_type_id",
                            "traffic_allocation",
                        ]
                    )
                {
                    return .experimentsCreateManagedHoldoutV2RequestAttributes(try Datadog.ExperimentsCreateManagedHoldoutV2RequestAttributes.coder.parse(json: json))
                }
                return .other(json)
            },
            write: { (value: Self) throws(JSON.Error) in
                switch value {
                case .experimentsCreateManagedHoldoutV2RequestAttributes(let value): try Datadog.ExperimentsCreateManagedHoldoutV2RequestAttributes.coder.json(value)
                case .experimentsCreateExternalHoldoutV2RequestAttributes(let value): try Datadog.ExperimentsCreateExternalHoldoutV2RequestAttributes.coder.json(value)
                case .other(let value): value
                }
            }
        )
    }
}

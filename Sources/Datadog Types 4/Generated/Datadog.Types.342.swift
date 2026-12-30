public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct IntegrationAccountDataflowStatus: Hashable, Sendable, JSON.Coded {
        public var health: Datadog.IntegrationAccountDataflowStatus.Health?
        public var message: String?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(health: Datadog.IntegrationAccountDataflowStatus.Health? = nil, message: String? = nil, updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil) {
            self.health = health
            self.message = message
            self.updatedAt = updatedAt
        }
    }
}

extension Datadog.IntegrationAccountDataflowStatus.Health {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DATAFLOW_HEALTH_OK": .dataflowHealthOk
            case "DATAFLOW_HEALTH_BROKEN": .dataflowHealthBroken
            case "DATAFLOW_HEALTH_UNKNOWN": .dataflowHealthUnknown
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .dataflowHealthOk: "DATAFLOW_HEALTH_OK"
        case .dataflowHealthBroken: "DATAFLOW_HEALTH_BROKEN"
        case .dataflowHealthUnknown: "DATAFLOW_HEALTH_UNKNOWN"
        case .other(let value): value
        }
    }
}

extension Datadog.IntegrationAccountDataflowStatus {
    public enum Health: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case dataflowHealthOk
        case dataflowHealthBroken
        case dataflowHealthUnknown
        case other(String)
    }
}

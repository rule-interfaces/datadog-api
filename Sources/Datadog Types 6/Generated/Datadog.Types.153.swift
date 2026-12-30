public import Coder
public import Datadog_Types_1
public import IETF_RFC_3339
public import JSON
import JSON_IETF_RFC_3339
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMOperationStrongLinkResponseAttributes: Hashable, Sendable, JSON.Coded {
        public var featureId: String
        public var operationId: String
        public var status: Datadog.RUMOperationStrongLinkResponseAttributes.Status
        public var createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?
        public var description: String?
        public var tags: [String]?
        public var updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>?

        public init(
            featureId: String,
            operationId: String,
            status: Datadog.RUMOperationStrongLinkResponseAttributes.Status,
            createdAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil,
            description: String? = nil,
            tags: [String]? = nil,
            updatedAt: Coder::Coder.Text<IETF.RFC.`3339`.DateTime>? = nil
        ) {
            self.featureId = featureId
            self.operationId = operationId
            self.status = status
            self.createdAt = createdAt
            self.description = description
            self.tags = tags
            self.updatedAt = updatedAt
        }
    }
}

extension Datadog.RUMOperationStrongLinkResponseAttributes.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "DRAFT": .draft
            case "CONFIRMED": .confirmed
            case "REJECTED": .rejected
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .draft: "DRAFT"
        case .confirmed: "CONFIRMED"
        case .rejected: "REJECTED"
        case .other(let value): value
        }
    }
}

extension Datadog.RUMOperationStrongLinkResponseAttributes {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case draft
        case confirmed
        case rejected
        case other(String)
    }
}

public import Coder
public import Datadog_Types_1
public import IETF_RFC_9562
public import JSON
import JSON_IETF_RFC_9562
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct RUMOperationStrongLinkCreateRequestAttributes: Hashable, Sendable, JSON.Coded {
        public var featureId: String
        public var applicationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>?
        public var description: String?
        public var operationId: String?
        public var operationName: String?
        public var status: Datadog.RUMOperationStrongLinkCreateRequestAttributes.Status?
        public var tags: [String]?

        public init(
            featureId: String,
            applicationId: Coder::Coder.Text<IETF.RFC.`9562`.UUID>? = nil,
            description: String? = nil,
            operationId: String? = nil,
            operationName: String? = nil,
            status: Datadog.RUMOperationStrongLinkCreateRequestAttributes.Status? = nil,
            tags: [String]? = nil
        ) {
            self.featureId = featureId
            self.applicationId = applicationId
            self.description = description
            self.operationId = operationId
            self.operationName = operationName
            self.status = status
            self.tags = tags
        }
    }
}

extension Datadog.RUMOperationStrongLinkCreateRequestAttributes.Status {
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

extension Datadog.RUMOperationStrongLinkCreateRequestAttributes {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case draft
        case confirmed
        case rejected
        case other(String)
    }
}

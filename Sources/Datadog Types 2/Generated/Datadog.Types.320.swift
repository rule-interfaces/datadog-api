public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommitmentsGcpMetadataExportStatus: Hashable, Sendable, JSON.Coded {
        public var billingAccountId: String
        public var status: Datadog.CommitmentsGcpMetadataExportStatus.Status
        public var errorCodes: [Int32]?

        public init(billingAccountId: String, status: Datadog.CommitmentsGcpMetadataExportStatus.Status, errorCodes: [Int32]? = nil) {
            self.billingAccountId = billingAccountId
            self.status = status
            self.errorCodes = errorCodes
        }
    }
}

extension Datadog.CommitmentsGcpMetadataExportStatus.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "missing": .missing
            case "opted_out": .optedOut
            case "pending": .pending
            case "ok": .ok
            case "error": .error
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .missing: "missing"
        case .optedOut: "opted_out"
        case .pending: "pending"
        case .ok: "ok"
        case .error: "error"
        case .other(let value): value
        }
    }
}

extension Datadog.CommitmentsGcpMetadataExportStatus {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case missing
        case optedOut
        case pending
        case ok
        case error
        case other(String)
    }
}

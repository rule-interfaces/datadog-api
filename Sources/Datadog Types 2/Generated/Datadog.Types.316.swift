public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommitmentsAzureVMRICommitment: Hashable, Sendable, JSON.Coded {
        public var benefitName: String
        public var commitmentId: String
        public var instanceType: String
        public var meterSubCategory: String
        public var region: String
        public var status: Datadog.CommitmentsAzureVMRICommitment.Status
        public var expirationDate: String?
        public var product: String?
        public var startDate: String?
        public var termLengthMonths: Int64?
        public var utilization: Double?

        public init(
            benefitName: String,
            commitmentId: String,
            instanceType: String,
            meterSubCategory: String,
            region: String,
            status: Datadog.CommitmentsAzureVMRICommitment.Status,
            expirationDate: String? = nil,
            product: String? = nil,
            startDate: String? = nil,
            termLengthMonths: Int64? = nil,
            utilization: Double? = nil
        ) {
            self.benefitName = benefitName
            self.commitmentId = commitmentId
            self.instanceType = instanceType
            self.meterSubCategory = meterSubCategory
            self.region = region
            self.status = status
            self.expirationDate = expirationDate
            self.product = product
            self.startDate = startDate
            self.termLengthMonths = termLengthMonths
            self.utilization = utilization
        }
    }
}

extension Datadog.CommitmentsAzureVMRICommitment.Status {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "running": .running
            case "expired": .expired
            case "cancelled": .cancelled
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .running: "running"
        case .expired: "expired"
        case .cancelled: "cancelled"
        case .other(let value): value
        }
    }
}

extension Datadog.CommitmentsAzureVMRICommitment {
    public enum Status: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case running
        case expired
        case cancelled
        case other(String)
    }
}

public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct CommitmentsAwsEC2RICommitment: Hashable, Sendable, JSON.Coded {
        public var commitmentId: String
        public var instanceType: String
        public var offeringClass: String
        public var operatingSystem: String
        public var purchaseOption: String
        public var region: String
        public var availabilityZone: String?
        public var expirationDate: String?
        public var numberOfNfus: Double?
        public var numberOfReservations: Double?
        public var startDate: String?
        public var termLengthMonths: Int64?
        public var utilization: Double?

        public init(
            commitmentId: String,
            instanceType: String,
            offeringClass: String,
            operatingSystem: String,
            purchaseOption: String,
            region: String,
            availabilityZone: String? = nil,
            expirationDate: String? = nil,
            numberOfNfus: Double? = nil,
            numberOfReservations: Double? = nil,
            startDate: String? = nil,
            termLengthMonths: Int64? = nil,
            utilization: Double? = nil
        ) {
            self.commitmentId = commitmentId
            self.instanceType = instanceType
            self.offeringClass = offeringClass
            self.operatingSystem = operatingSystem
            self.purchaseOption = purchaseOption
            self.region = region
            self.availabilityZone = availabilityZone
            self.expirationDate = expirationDate
            self.numberOfNfus = numberOfNfus
            self.numberOfReservations = numberOfReservations
            self.startDate = startDate
            self.termLengthMonths = termLengthMonths
            self.utilization = utilization
        }
    }
}

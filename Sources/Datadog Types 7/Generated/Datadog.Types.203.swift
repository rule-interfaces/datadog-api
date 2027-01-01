import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityEntityIdentityAttributes: Hashable, Sendable, JSON.Coded {
        @Named("accountStatus")
        public var accountStatus: [String]?
        @Named("accountStatusDetail")
        public var accountStatusDetail: [String]?
        @Named("creationTime")
        public var creationTime: [Int64]?
        public var department: [String]?
        @Named("identitySource")
        public var identitySource: [String]?
        @Named("jobTitle")
        public var jobTitle: [String]?
        @Named("lastPasswordChange")
        public var lastPasswordChange: [Int64]?
        @Named("lastSeen")
        public var lastSeen: [Int64]?
        @Named("mfaEnforced")
        public var mfaEnforced: [String]?
        @Named("mfaEnrolled")
        public var mfaEnrolled: [String]?
        @Named("officeLocation")
        public var officeLocation: [String]?
        @Named("principalId")
        public var principalId: String?
        @Named("userType")
        public var userType: [String]?

        public init(
            accountStatus: [String]? = nil,
            accountStatusDetail: [String]? = nil,
            creationTime: [Int64]? = nil,
            department: [String]? = nil,
            identitySource: [String]? = nil,
            jobTitle: [String]? = nil,
            lastPasswordChange: [Int64]? = nil,
            lastSeen: [Int64]? = nil,
            mfaEnforced: [String]? = nil,
            mfaEnrolled: [String]? = nil,
            officeLocation: [String]? = nil,
            principalId: String? = nil,
            userType: [String]? = nil
        ) {
            self.accountStatus = accountStatus
            self.accountStatusDetail = accountStatusDetail
            self.creationTime = creationTime
            self.department = department
            self.identitySource = identitySource
            self.jobTitle = jobTitle
            self.lastPasswordChange = lastPasswordChange
            self.lastSeen = lastSeen
            self.mfaEnforced = mfaEnforced
            self.mfaEnrolled = mfaEnrolled
            self.officeLocation = officeLocation
            self.principalId = principalId
            self.userType = userType
        }
    }
}

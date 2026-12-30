import Coder_Macros
public import Datadog_Types_1
public import Datadog_Types_15
public import Datadog_Types_8
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsMobileTestOptions: Hashable, Sendable, JSON.Coded {
        public var deviceIds: [String]
        @Named("mobileApplication")
        public var mobileApplication: Datadog.SyntheticsMobileTestsMobileApplication
        public var tickEvery: Int64
        @Named("allowApplicationCrash")
        public var allowApplicationCrash: Bool?
        public var bindings: [Datadog.SyntheticsTestRestrictionPolicyBinding]?
        public var bitsAiAutoInvestigate: Bool?
        public var ci: Datadog.SyntheticsTestCiOptions?
        @Named("defaultStepTimeout")
        public var defaultStepTimeout: Int32?
        @Named("disableAutoAcceptAlert")
        public var disableAutoAcceptAlert: Bool?
        public var minFailureDuration: Int64?
        public var monitorName: String?
        public var monitorOptions: Datadog.SyntheticsTestOptionsMonitorOptions?
        public var monitorPriority: Int32?
        @Named("noScreenshot")
        public var noScreenshot: Bool?
        public var restrictedRoles: [String]?
        public var retry: Datadog.SyntheticsTestOptionsRetry?
        public var scheduling: Datadog.SyntheticsTestOptionsScheduling?
        public var verbosity: Int32?

        public init(
            deviceIds: [String],
            mobileApplication: Datadog.SyntheticsMobileTestsMobileApplication,
            tickEvery: Int64,
            allowApplicationCrash: Bool? = nil,
            bindings: [Datadog.SyntheticsTestRestrictionPolicyBinding]? = nil,
            bitsAiAutoInvestigate: Bool? = nil,
            ci: Datadog.SyntheticsTestCiOptions? = nil,
            defaultStepTimeout: Int32? = nil,
            disableAutoAcceptAlert: Bool? = nil,
            minFailureDuration: Int64? = nil,
            monitorName: String? = nil,
            monitorOptions: Datadog.SyntheticsTestOptionsMonitorOptions? = nil,
            monitorPriority: Int32? = nil,
            noScreenshot: Bool? = nil,
            restrictedRoles: [String]? = nil,
            retry: Datadog.SyntheticsTestOptionsRetry? = nil,
            scheduling: Datadog.SyntheticsTestOptionsScheduling? = nil,
            verbosity: Int32? = nil
        ) {
            self.deviceIds = deviceIds
            self.mobileApplication = mobileApplication
            self.tickEvery = tickEvery
            self.allowApplicationCrash = allowApplicationCrash
            self.bindings = bindings
            self.bitsAiAutoInvestigate = bitsAiAutoInvestigate
            self.ci = ci
            self.defaultStepTimeout = defaultStepTimeout
            self.disableAutoAcceptAlert = disableAutoAcceptAlert
            self.minFailureDuration = minFailureDuration
            self.monitorName = monitorName
            self.monitorOptions = monitorOptions
            self.monitorPriority = monitorPriority
            self.noScreenshot = noScreenshot
            self.restrictedRoles = restrictedRoles
            self.retry = retry
            self.scheduling = scheduling
            self.verbosity = verbosity
        }
    }
}

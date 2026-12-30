import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SecurityMonitoringRuleImpossibleTravelOptions: Hashable, Sendable, JSON.Coded {
        @Named("baselineUserLocations")
        public var baselineUserLocations: Bool?
        @Named("baselineUserLocationsDuration")
        public var baselineUserLocationsDuration: Int32?
        @Named("detectIpTransition")
        public var detectIpTransition: Bool?

        public init(baselineUserLocations: Bool? = nil, baselineUserLocationsDuration: Int32? = nil, detectIpTransition: Bool? = nil) {
            self.baselineUserLocations = baselineUserLocations
            self.baselineUserLocationsDuration = baselineUserLocationsDuration
            self.detectIpTransition = detectIpTransition
        }
    }
}

public import Datadog_Types_1
public import Datadog_Types_3
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct FleetIntegrationsByStatusV2: Hashable, Sendable, JSON.Coded {
        public var configurationFiles: [Datadog.FleetConfigurationFileV2]?
        public var errorIntegrations: [Datadog.FleetIntegrationDetailsV2]?
        public var missingIntegrations: [Datadog.FleetDetectedIntegration]?
        public var warningIntegrations: [Datadog.FleetIntegrationDetailsV2]?
        public var workingIntegrations: [Datadog.FleetIntegrationDetailsV2]?

        public init(
            configurationFiles: [Datadog.FleetConfigurationFileV2]? = nil,
            errorIntegrations: [Datadog.FleetIntegrationDetailsV2]? = nil,
            missingIntegrations: [Datadog.FleetDetectedIntegration]? = nil,
            warningIntegrations: [Datadog.FleetIntegrationDetailsV2]? = nil,
            workingIntegrations: [Datadog.FleetIntegrationDetailsV2]? = nil
        ) {
            self.configurationFiles = configurationFiles
            self.errorIntegrations = errorIntegrations
            self.missingIntegrations = missingIntegrations
            self.warningIntegrations = warningIntegrations
            self.workingIntegrations = workingIntegrations
        }
    }
}

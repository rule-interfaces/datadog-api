public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct Remediation: Hashable, Sendable, JSON.Coded {
        public var autoSolvable: Bool
        public var avoidedAdvisories: [Datadog.Advisory]
        public var fixedAdvisories: [Datadog.Advisory]
        public var libraryName: String
        public var libraryVersion: String
        public var newAdvisories: [Datadog.Advisory]
        public var remainingAdvisories: [Datadog.Advisory]
        public var type: String

        public init(
            autoSolvable: Bool,
            avoidedAdvisories: [Datadog.Advisory],
            fixedAdvisories: [Datadog.Advisory],
            libraryName: String,
            libraryVersion: String,
            newAdvisories: [Datadog.Advisory],
            remainingAdvisories: [Datadog.Advisory],
            type: String
        ) {
            self.autoSolvable = autoSolvable
            self.avoidedAdvisories = avoidedAdvisories
            self.fixedAdvisories = fixedAdvisories
            self.libraryName = libraryName
            self.libraryVersion = libraryVersion
            self.newAdvisories = newAdvisories
            self.remainingAdvisories = remainingAdvisories
            self.type = type
        }
    }
}

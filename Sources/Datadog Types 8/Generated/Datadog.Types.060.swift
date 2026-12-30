import Coder_Macros
public import Datadog_Types_1
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SyntheticsMobileTestsMobileApplication: Hashable, Sendable, JSON.Coded {
        @Named("applicationId")
        public var applicationId: String
        @Named("referenceId")
        public var referenceId: String
        @Named("referenceType")
        public var referenceType: Datadog.SyntheticsMobileTestsMobileApplication.ReferenceType

        public init(applicationId: String, referenceId: String, referenceType: Datadog.SyntheticsMobileTestsMobileApplication.ReferenceType) {
            self.applicationId = applicationId
            self.referenceId = referenceId
            self.referenceType = referenceType
        }
    }
}

extension Datadog.SyntheticsMobileTestsMobileApplication.ReferenceType {
    public init(rawValue: String) {
        self =
            switch rawValue {
            case "latest": .latest
            case "version": .version
            default: .other(rawValue)
            }
    }

    public var rawValue: String { description }

    public var description: String {
        switch self {
        case .latest: "latest"
        case .version: "version"
        case .other(let value): value
        }
    }
}

extension Datadog.SyntheticsMobileTestsMobileApplication {
    public enum ReferenceType: Hashable, Sendable, JSON.Coded, RawRepresentable, CustomStringConvertible {
        case latest
        case version
        case other(String)
    }
}

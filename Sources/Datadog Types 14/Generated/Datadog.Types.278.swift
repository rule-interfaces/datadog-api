public import Datadog_Types_1
public import Datadog_Types_6
public import JSON
public import JSON_Macros

extension Datadog {
    @Coded(keys: .snake, nulls: .omitted)
    public struct SBOMComponentLicense: Hashable, Sendable, JSON.Coded {
        public var license: Datadog.SBOMComponentLicenseLicense

        public init(license: Datadog.SBOMComponentLicenseLicense) {
            self.license = license
        }
    }
}

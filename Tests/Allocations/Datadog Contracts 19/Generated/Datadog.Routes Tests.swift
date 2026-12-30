#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Datadog_Contracts_19
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("DatadogContracts19.V2.Seats.Users.List.route", expected: 2) { Benchmark.consume(DatadogContracts19.V2.Seats.Users.List.route) }
            Self.record("DatadogContracts19.V2.Seats.Users.Create.route", expected: 2) { Benchmark.consume(DatadogContracts19.V2.Seats.Users.Create.route) }
            Self.record("DatadogContracts19.V2.Seats.Users.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts19.V2.Seats.Users.Delete.route) }
            Self.record("DatadogContracts19.V2.SecurityEntities.RiskScores.List.route", expected: 3) { Benchmark.consume(DatadogContracts19.V2.SecurityEntities.RiskScores.List.route) }
            Self.record("DatadogContracts19.V2.SecurityEntities.RiskScores.Get.route", expected: 3) { Benchmark.consume(DatadogContracts19.V2.SecurityEntities.RiskScores.Get.route) }
            Self.record("DatadogContracts19.V2.SensitiveDataScanner.Config.Groups.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts19.V2.SensitiveDataScanner.Config.Groups.Create.route)
            }
            Self.record("DatadogContracts19.V2.SensitiveDataScanner.Config.Groups.Update.route", expected: 3) {
                Benchmark.consume(DatadogContracts19.V2.SensitiveDataScanner.Config.Groups.Update.route)
            }
            Self.record("DatadogContracts19.V2.SensitiveDataScanner.Config.Groups.Delete.route", expected: 3) {
                Benchmark.consume(DatadogContracts19.V2.SensitiveDataScanner.Config.Groups.Delete.route)
            }
            Self.record("DatadogContracts19.V2.SensitiveDataScanner.Config.Rules.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts19.V2.SensitiveDataScanner.Config.Rules.Create.route)
            }
            Self.record("DatadogContracts19.V2.SensitiveDataScanner.Config.Rules.Update.route", expected: 3) {
                Benchmark.consume(DatadogContracts19.V2.SensitiveDataScanner.Config.Rules.Update.route)
            }
            Self.record("DatadogContracts19.V2.SensitiveDataScanner.Config.Rules.Delete.route", expected: 3) {
                Benchmark.consume(DatadogContracts19.V2.SensitiveDataScanner.Config.Rules.Delete.route)
            }
            Self.record("DatadogContracts19.V2.SensitiveDataScanner.Config.StandardPatterns.List.route", expected: 4) {
                Benchmark.consume(DatadogContracts19.V2.SensitiveDataScanner.Config.StandardPatterns.List.route)
            }
            Self.record("DatadogContracts19.V2.SensitiveDataScanner.Config.List.route", expected: 3) { Benchmark.consume(DatadogContracts19.V2.SensitiveDataScanner.Config.List.route) }
            Self.record("DatadogContracts19.V2.SensitiveDataScanner.Config.Update.route", expected: 3) { Benchmark.consume(DatadogContracts19.V2.SensitiveDataScanner.Config.Update.route) }
            Self.record("DatadogContracts19.V2.SensitiveDataScanner.Groups.List.route", expected: 3) { Benchmark.consume(DatadogContracts19.V2.SensitiveDataScanner.Groups.List.route) }
            Self.record("DatadogContracts19.V2.SensitiveDataScanner.Groups.Get.route", expected: 3) { Benchmark.consume(DatadogContracts19.V2.SensitiveDataScanner.Groups.Get.route) }
            Self.record("DatadogContracts19.V2.Series.Create.route", expected: 2) { Benchmark.consume(DatadogContracts19.V2.Series.Create.route) }
            Self.record("DatadogContracts19.V2.ServiceAccounts.AccessTokens.List.route", expected: 4) { Benchmark.consume(DatadogContracts19.V2.ServiceAccounts.AccessTokens.List.route) }
            Self.record("DatadogContracts19.V2.ServiceAccounts.AccessTokens.Create.route", expected: 4) { Benchmark.consume(DatadogContracts19.V2.ServiceAccounts.AccessTokens.Create.route) }
            Self.record("DatadogContracts19.V2.ServiceAccounts.AccessTokens.Get.route", expected: 4) { Benchmark.consume(DatadogContracts19.V2.ServiceAccounts.AccessTokens.Get.route) }
            Self.record("DatadogContracts19.V2.ServiceAccounts.AccessTokens.Update.route", expected: 4) { Benchmark.consume(DatadogContracts19.V2.ServiceAccounts.AccessTokens.Update.route) }
            Self.record("DatadogContracts19.V2.ServiceAccounts.AccessTokens.Delete.route", expected: 4) { Benchmark.consume(DatadogContracts19.V2.ServiceAccounts.AccessTokens.Delete.route) }
            Self.record("DatadogContracts19.V2.ServiceAccounts.ApplicationKeys.List.route", expected: 4) { Benchmark.consume(DatadogContracts19.V2.ServiceAccounts.ApplicationKeys.List.route) }
            Self.record("DatadogContracts19.V2.ServiceAccounts.ApplicationKeys.Create.route", expected: 4) { Benchmark.consume(DatadogContracts19.V2.ServiceAccounts.ApplicationKeys.Create.route) }
            Self.record("DatadogContracts19.V2.ServiceAccounts.ApplicationKeys.Get.route", expected: 4) { Benchmark.consume(DatadogContracts19.V2.ServiceAccounts.ApplicationKeys.Get.route) }
            Self.record("DatadogContracts19.V2.ServiceAccounts.ApplicationKeys.Update.route", expected: 4) { Benchmark.consume(DatadogContracts19.V2.ServiceAccounts.ApplicationKeys.Update.route) }
            Self.record("DatadogContracts19.V2.ServiceAccounts.ApplicationKeys.Delete.route", expected: 4) { Benchmark.consume(DatadogContracts19.V2.ServiceAccounts.ApplicationKeys.Delete.route) }
            Self.record("DatadogContracts19.V2.ServiceAccounts.Create.route", expected: 3) { Benchmark.consume(DatadogContracts19.V2.ServiceAccounts.Create.route) }
            Self.record("DatadogContracts19.V2.Services.Definitions.List.route", expected: 2) { Benchmark.consume(DatadogContracts19.V2.Services.Definitions.List.route) }
            Self.record("DatadogContracts19.V2.Services.Definitions.Create.route", expected: 2) { Benchmark.consume(DatadogContracts19.V2.Services.Definitions.Create.route) }
            Self.record("DatadogContracts19.V2.Services.Definitions.Get.route", expected: 2) { Benchmark.consume(DatadogContracts19.V2.Services.Definitions.Get.route) }
            Self.record("DatadogContracts19.V2.Services.Definitions.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts19.V2.Services.Definitions.Delete.route) }
            Self.record("DatadogContracts19.V2.SiemHistoricalDetections.Histsignals.Search.Run.route", expected: 3) {
                Benchmark.consume(DatadogContracts19.V2.SiemHistoricalDetections.Histsignals.Search.Run.route)
            }
            Self.record("DatadogContracts19.V2.SiemHistoricalDetections.Histsignals.List.route", expected: 3) {
                Benchmark.consume(DatadogContracts19.V2.SiemHistoricalDetections.Histsignals.List.route)
            }
            Self.record("DatadogContracts19.V2.SiemHistoricalDetections.Histsignals.Get.route", expected: 3) {
                Benchmark.consume(DatadogContracts19.V2.SiemHistoricalDetections.Histsignals.Get.route)
            }
            Self.record("DatadogContracts19.V2.SiemHistoricalDetections.Jobs.SignalConvert.Run.route", expected: 3) {
                Benchmark.consume(DatadogContracts19.V2.SiemHistoricalDetections.Jobs.SignalConvert.Run.route)
            }
            Self.record("DatadogContracts19.V2.SiemHistoricalDetections.Jobs.Cancel.Update.route", expected: 4) {
                Benchmark.consume(DatadogContracts19.V2.SiemHistoricalDetections.Jobs.Cancel.Update.route)
            }
            Self.record("DatadogContracts19.V2.SiemHistoricalDetections.Jobs.Histsignals.List.route", expected: 4) {
                Benchmark.consume(DatadogContracts19.V2.SiemHistoricalDetections.Jobs.Histsignals.List.route)
            }
            Self.record("DatadogContracts19.V2.SiemHistoricalDetections.Jobs.List.route", expected: 3) { Benchmark.consume(DatadogContracts19.V2.SiemHistoricalDetections.Jobs.List.route) }
            Self.record("DatadogContracts19.V2.SiemHistoricalDetections.Jobs.Create.route", expected: 3) { Benchmark.consume(DatadogContracts19.V2.SiemHistoricalDetections.Jobs.Create.route) }
            Self.record("DatadogContracts19.V2.SiemHistoricalDetections.Jobs.Get.route", expected: 3) { Benchmark.consume(DatadogContracts19.V2.SiemHistoricalDetections.Jobs.Get.route) }
            Self.record("DatadogContracts19.V2.SiemHistoricalDetections.Jobs.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts19.V2.SiemHistoricalDetections.Jobs.Delete.route) }
            Self.record("DatadogContracts19.V2.Slo.Report.Download.Run.route", expected: 3) { Benchmark.consume(DatadogContracts19.V2.Slo.Report.Download.Run.route) }
            Self.record("DatadogContracts19.V2.Slo.Report.Status.Get.route", expected: 3) { Benchmark.consume(DatadogContracts19.V2.Slo.Report.Status.Get.route) }
            Self.record("DatadogContracts19.V2.Slo.Report.Create.route", expected: 2) { Benchmark.consume(DatadogContracts19.V2.Slo.Report.Create.route) }
            Self.record("DatadogContracts19.V2.Slo.Status.Get.route", expected: 3) { Benchmark.consume(DatadogContracts19.V2.Slo.Status.Get.route) }
            Self.record("DatadogContracts19.V2.Snapshot.Create.route", expected: 2) { Benchmark.consume(DatadogContracts19.V2.Snapshot.Create.route) }
            Self.record("DatadogContracts19.V2.Sourcemaps.List.Run.route", expected: 2) { Benchmark.consume(DatadogContracts19.V2.Sourcemaps.List.Run.route) }
            Self.record("DatadogContracts19.V2.Sourcemaps.Restore.Update.route", expected: 2) { Benchmark.consume(DatadogContracts19.V2.Sourcemaps.Restore.Update.route) }
            Self.record("DatadogContracts19.V2.Sourcemaps.ServiceRepositoryInfo.Create.route", expected: 3) { Benchmark.consume(DatadogContracts19.V2.Sourcemaps.ServiceRepositoryInfo.Create.route) }
        }

        @Test
        func `Routes 2`() {
            Self.record("DatadogContracts19.V2.Sourcemaps.Get.route", expected: 2) { Benchmark.consume(DatadogContracts19.V2.Sourcemaps.Get.route) }
            Self.record("DatadogContracts19.V2.Sourcemaps.Delete.route", expected: 16) { Benchmark.consume(DatadogContracts19.V2.Sourcemaps.Delete.route) }
            Self.record("DatadogContracts19.V2.Spans.Analytics.Aggregate.Run.route", expected: 2) { Benchmark.consume(DatadogContracts19.V2.Spans.Analytics.Aggregate.Run.route) }
            Self.record("DatadogContracts19.V2.Spans.Events.Search.Run.route", expected: 2) { Benchmark.consume(DatadogContracts19.V2.Spans.Events.Search.Run.route) }
            Self.record("DatadogContracts19.V2.Spans.Events.List.route", expected: 2) { Benchmark.consume(DatadogContracts19.V2.Spans.Events.List.route) }
            Self.record("DatadogContracts19.V2.StaticAnalysisSca.Dependencies.Scan.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts19.V2.StaticAnalysisSca.Dependencies.Scan.Create.route)
            }
            Self.record("DatadogContracts19.V2.StaticAnalysisSca.Dependencies.Scan.Get.route", expected: 3) { Benchmark.consume(DatadogContracts19.V2.StaticAnalysisSca.Dependencies.Scan.Get.route) }
            Self.record("DatadogContracts19.V2.StaticAnalysisSca.Dependencies.Create.route", expected: 3) { Benchmark.consume(DatadogContracts19.V2.StaticAnalysisSca.Dependencies.Create.route) }
            Self.record("DatadogContracts19.V2.StaticAnalysisSca.Licenses.List.Run.route", expected: 3) { Benchmark.consume(DatadogContracts19.V2.StaticAnalysisSca.Licenses.List.Run.route) }
            Self.record("DatadogContracts19.V2.StaticAnalysisSca.Vulnerabilities.ResolveVulnerableSymbols.Run.route", expected: 4) {
                Benchmark.consume(DatadogContracts19.V2.StaticAnalysisSca.Vulnerabilities.ResolveVulnerableSymbols.Run.route)
            }
            Self.record("DatadogContracts19.V2.StaticAnalysis.Ai.Memory.List.route", expected: 2) { Benchmark.consume(DatadogContracts19.V2.StaticAnalysis.Ai.Memory.List.route) }
            Self.record("DatadogContracts19.V2.StaticAnalysis.Ai.Memory.Create.route", expected: 2) { Benchmark.consume(DatadogContracts19.V2.StaticAnalysis.Ai.Memory.Create.route) }
            Self.record("DatadogContracts19.V2.StaticAnalysis.Ai.Memory.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts19.V2.StaticAnalysis.Ai.Memory.Delete.route) }
            Self.record("DatadogContracts19.V2.StaticAnalysis.Ai.Prompts.List.route", expected: 2) { Benchmark.consume(DatadogContracts19.V2.StaticAnalysis.Ai.Prompts.List.route) }
            Self.record("DatadogContracts19.V2.StaticAnalysis.Ai.Rulesets.Rules.Revisions.List.route", expected: 4) {
                Benchmark.consume(DatadogContracts19.V2.StaticAnalysis.Ai.Rulesets.Rules.Revisions.List.route)
            }
            Self.record("DatadogContracts19.V2.StaticAnalysis.Ai.Rulesets.Rules.Revisions.Create.route", expected: 4) {
                Benchmark.consume(DatadogContracts19.V2.StaticAnalysis.Ai.Rulesets.Rules.Revisions.Create.route)
            }
            Self.record("DatadogContracts19.V2.StaticAnalysis.Ai.Rulesets.Rules.Revisions.Get.route", expected: 4) {
                Benchmark.consume(DatadogContracts19.V2.StaticAnalysis.Ai.Rulesets.Rules.Revisions.Get.route)
            }
            Self.record("DatadogContracts19.V2.StaticAnalysis.Ai.Rulesets.Rules.Create.route", expected: 3) { Benchmark.consume(DatadogContracts19.V2.StaticAnalysis.Ai.Rulesets.Rules.Create.route) }
            Self.record("DatadogContracts19.V2.StaticAnalysis.Ai.Rulesets.Rules.Get.route", expected: 3) { Benchmark.consume(DatadogContracts19.V2.StaticAnalysis.Ai.Rulesets.Rules.Get.route) }
            Self.record("DatadogContracts19.V2.StaticAnalysis.Ai.Rulesets.Rules.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts19.V2.StaticAnalysis.Ai.Rulesets.Rules.Delete.route) }
            Self.record("DatadogContracts19.V2.StaticAnalysis.Ai.Rulesets.List.route", expected: 2) { Benchmark.consume(DatadogContracts19.V2.StaticAnalysis.Ai.Rulesets.List.route) }
            Self.record("DatadogContracts19.V2.StaticAnalysis.Ai.Rulesets.Create.route", expected: 2) { Benchmark.consume(DatadogContracts19.V2.StaticAnalysis.Ai.Rulesets.Create.route) }
            Self.record("DatadogContracts19.V2.StaticAnalysis.Ai.Rulesets.Get.route", expected: 2) { Benchmark.consume(DatadogContracts19.V2.StaticAnalysis.Ai.Rulesets.Get.route) }
            Self.record("DatadogContracts19.V2.StaticAnalysis.Ai.Rulesets.Update.route", expected: 2) { Benchmark.consume(DatadogContracts19.V2.StaticAnalysis.Ai.Rulesets.Update.route) }
            Self.record("DatadogContracts19.V2.StaticAnalysis.Ai.Rulesets.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts19.V2.StaticAnalysis.Ai.Rulesets.Delete.route) }
            Self.record("DatadogContracts19.V2.StaticAnalysis.Codegen.Rulesets.List.route", expected: 2) { Benchmark.consume(DatadogContracts19.V2.StaticAnalysis.Codegen.Rulesets.List.route) }
            Self.record("DatadogContracts19.V2.StaticAnalysis.Custom.Rulesets.Rules.Revisions.Revert.Run.route", expected: 4) {
                Benchmark.consume(DatadogContracts19.V2.StaticAnalysis.Custom.Rulesets.Rules.Revisions.Revert.Run.route)
            }
            Self.record("DatadogContracts19.V2.StaticAnalysis.Custom.Rulesets.Rules.Revisions.List.route", expected: 4) {
                Benchmark.consume(DatadogContracts19.V2.StaticAnalysis.Custom.Rulesets.Rules.Revisions.List.route)
            }
            Self.record("DatadogContracts19.V2.StaticAnalysis.Custom.Rulesets.Rules.Revisions.Replace.route", expected: 4) {
                Benchmark.consume(DatadogContracts19.V2.StaticAnalysis.Custom.Rulesets.Rules.Revisions.Replace.route)
            }
            Self.record("DatadogContracts19.V2.StaticAnalysis.Custom.Rulesets.Rules.Revisions.Get.route", expected: 4) {
                Benchmark.consume(DatadogContracts19.V2.StaticAnalysis.Custom.Rulesets.Rules.Revisions.Get.route)
            }
            Self.record("DatadogContracts19.V2.StaticAnalysis.Custom.Rulesets.Rules.Update.route", expected: 3) {
                Benchmark.consume(DatadogContracts19.V2.StaticAnalysis.Custom.Rulesets.Rules.Update.route)
            }
            Self.record("DatadogContracts19.V2.StaticAnalysis.Custom.Rulesets.Rules.Get.route", expected: 3) {
                Benchmark.consume(DatadogContracts19.V2.StaticAnalysis.Custom.Rulesets.Rules.Get.route)
            }
            Self.record("DatadogContracts19.V2.StaticAnalysis.Custom.Rulesets.Rules.Delete.route", expected: 3) {
                Benchmark.consume(DatadogContracts19.V2.StaticAnalysis.Custom.Rulesets.Rules.Delete.route)
            }
            Self.record("DatadogContracts19.V2.StaticAnalysis.Custom.Rulesets.List.route", expected: 2) { Benchmark.consume(DatadogContracts19.V2.StaticAnalysis.Custom.Rulesets.List.route) }
            Self.record("DatadogContracts19.V2.StaticAnalysis.Custom.Rulesets.Replace.route", expected: 2) { Benchmark.consume(DatadogContracts19.V2.StaticAnalysis.Custom.Rulesets.Replace.route) }
            Self.record("DatadogContracts19.V2.StaticAnalysis.Custom.Rulesets.Get.route", expected: 2) { Benchmark.consume(DatadogContracts19.V2.StaticAnalysis.Custom.Rulesets.Get.route) }
            Self.record("DatadogContracts19.V2.StaticAnalysis.Custom.Rulesets.Update.route", expected: 2) { Benchmark.consume(DatadogContracts19.V2.StaticAnalysis.Custom.Rulesets.Update.route) }
            Self.record("DatadogContracts19.V2.StaticAnalysis.Custom.Rulesets.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts19.V2.StaticAnalysis.Custom.Rulesets.Delete.route) }
            Self.record("DatadogContracts19.V2.StaticAnalysis.DefaultRulesets.Get.route", expected: 3) { Benchmark.consume(DatadogContracts19.V2.StaticAnalysis.DefaultRulesets.Get.route) }
            Self.record("DatadogContracts19.V2.StaticAnalysis.Rulesets.Create.route", expected: 2) { Benchmark.consume(DatadogContracts19.V2.StaticAnalysis.Rulesets.Create.route) }
            Self.record("DatadogContracts19.V2.StaticAnalysis.Rulesets.Get.route", expected: 2) { Benchmark.consume(DatadogContracts19.V2.StaticAnalysis.Rulesets.Get.route) }
            Self.record("DatadogContracts19.V2.StaticAnalysis.Secrets.Rules.List.route", expected: 2) { Benchmark.consume(DatadogContracts19.V2.StaticAnalysis.Secrets.Rules.List.route) }
            Self.record("DatadogContracts19.V2.StaticAnalysis.StaticAnalysisServer.Analyze.Run.route", expected: 3) {
                Benchmark.consume(DatadogContracts19.V2.StaticAnalysis.StaticAnalysisServer.Analyze.Run.route)
            }
            Self.record("DatadogContracts19.V2.StaticAnalysis.StaticAnalysisServer.GetAst.Run.route", expected: 3) {
                Benchmark.consume(DatadogContracts19.V2.StaticAnalysis.StaticAnalysisServer.GetAst.Run.route)
            }
            Self.record("DatadogContracts19.V2.StaticAnalysis.StaticAnalysisServer.NodeTypes.Get.route", expected: 3) {
                Benchmark.consume(DatadogContracts19.V2.StaticAnalysis.StaticAnalysisServer.NodeTypes.Get.route)
            }
            Self.record("DatadogContracts19.V2.StaticAnalysis.StaticAnalysisServer.TreeSitterWasm.Get.route", expected: 4) {
                Benchmark.consume(DatadogContracts19.V2.StaticAnalysis.StaticAnalysisServer.TreeSitterWasm.Get.route)
            }
        }
    }
#endif

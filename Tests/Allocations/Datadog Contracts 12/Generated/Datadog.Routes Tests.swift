#if (os(macOS) || os(Linux)) && !DEBUG
    import Benchmark
    import Datadog_Contracts_12
    import Testing

    extension Allocations {
        @Test
        func `Routes 1`() {
            Self.record("DatadogContracts12.V2.SiemHistoricalDetections.Histsignals.Search.Run.route", expected: 3) {
                Benchmark.consume(DatadogContracts12.V2.SiemHistoricalDetections.Histsignals.Search.Run.route)
            }
            Self.record("DatadogContracts12.V2.SiemHistoricalDetections.Histsignals.List.route", expected: 3) {
                Benchmark.consume(DatadogContracts12.V2.SiemHistoricalDetections.Histsignals.List.route)
            }
            Self.record("DatadogContracts12.V2.SiemHistoricalDetections.Histsignals.Get.route", expected: 3) {
                Benchmark.consume(DatadogContracts12.V2.SiemHistoricalDetections.Histsignals.Get.route)
            }
            Self.record("DatadogContracts12.V2.SiemHistoricalDetections.Jobs.SignalConvert.Run.route", expected: 3) {
                Benchmark.consume(DatadogContracts12.V2.SiemHistoricalDetections.Jobs.SignalConvert.Run.route)
            }
            Self.record("DatadogContracts12.V2.SiemHistoricalDetections.Jobs.Cancel.Update.route", expected: 4) {
                Benchmark.consume(DatadogContracts12.V2.SiemHistoricalDetections.Jobs.Cancel.Update.route)
            }
            Self.record("DatadogContracts12.V2.SiemHistoricalDetections.Jobs.Histsignals.List.route", expected: 4) {
                Benchmark.consume(DatadogContracts12.V2.SiemHistoricalDetections.Jobs.Histsignals.List.route)
            }
            Self.record("DatadogContracts12.V2.SiemHistoricalDetections.Jobs.List.route", expected: 3) { Benchmark.consume(DatadogContracts12.V2.SiemHistoricalDetections.Jobs.List.route) }
            Self.record("DatadogContracts12.V2.SiemHistoricalDetections.Jobs.Create.route", expected: 3) { Benchmark.consume(DatadogContracts12.V2.SiemHistoricalDetections.Jobs.Create.route) }
            Self.record("DatadogContracts12.V2.SiemHistoricalDetections.Jobs.Get.route", expected: 3) { Benchmark.consume(DatadogContracts12.V2.SiemHistoricalDetections.Jobs.Get.route) }
            Self.record("DatadogContracts12.V2.SiemHistoricalDetections.Jobs.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts12.V2.SiemHistoricalDetections.Jobs.Delete.route) }
            Self.record("DatadogContracts12.V2.Slo.Report.Download.Run.route", expected: 3) { Benchmark.consume(DatadogContracts12.V2.Slo.Report.Download.Run.route) }
            Self.record("DatadogContracts12.V2.Slo.Report.Status.Get.route", expected: 3) { Benchmark.consume(DatadogContracts12.V2.Slo.Report.Status.Get.route) }
            Self.record("DatadogContracts12.V2.Slo.Report.Create.route", expected: 2) { Benchmark.consume(DatadogContracts12.V2.Slo.Report.Create.route) }
            Self.record("DatadogContracts12.V2.Slo.Status.Get.route", expected: 3) { Benchmark.consume(DatadogContracts12.V2.Slo.Status.Get.route) }
            Self.record("DatadogContracts12.V2.Snapshot.Create.route", expected: 2) { Benchmark.consume(DatadogContracts12.V2.Snapshot.Create.route) }
            Self.record("DatadogContracts12.V2.Sourcemaps.List.Run.route", expected: 2) { Benchmark.consume(DatadogContracts12.V2.Sourcemaps.List.Run.route) }
            Self.record("DatadogContracts12.V2.Sourcemaps.Restore.Update.route", expected: 2) { Benchmark.consume(DatadogContracts12.V2.Sourcemaps.Restore.Update.route) }
            Self.record("DatadogContracts12.V2.Sourcemaps.ServiceRepositoryInfo.Create.route", expected: 3) { Benchmark.consume(DatadogContracts12.V2.Sourcemaps.ServiceRepositoryInfo.Create.route) }
            Self.record("DatadogContracts12.V2.Sourcemaps.Get.route", expected: 2) { Benchmark.consume(DatadogContracts12.V2.Sourcemaps.Get.route) }
            Self.record("DatadogContracts12.V2.Sourcemaps.Delete.route", expected: 16) { Benchmark.consume(DatadogContracts12.V2.Sourcemaps.Delete.route) }
            Self.record("DatadogContracts12.V2.Spans.Analytics.Aggregate.Run.route", expected: 2) { Benchmark.consume(DatadogContracts12.V2.Spans.Analytics.Aggregate.Run.route) }
            Self.record("DatadogContracts12.V2.Spans.Events.Search.Run.route", expected: 2) { Benchmark.consume(DatadogContracts12.V2.Spans.Events.Search.Run.route) }
            Self.record("DatadogContracts12.V2.Spans.Events.List.route", expected: 2) { Benchmark.consume(DatadogContracts12.V2.Spans.Events.List.route) }
            Self.record("DatadogContracts12.V2.StaticAnalysisSca.Dependencies.Scan.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts12.V2.StaticAnalysisSca.Dependencies.Scan.Create.route)
            }
            Self.record("DatadogContracts12.V2.StaticAnalysisSca.Dependencies.Scan.Get.route", expected: 3) { Benchmark.consume(DatadogContracts12.V2.StaticAnalysisSca.Dependencies.Scan.Get.route) }
            Self.record("DatadogContracts12.V2.StaticAnalysisSca.Dependencies.Create.route", expected: 3) { Benchmark.consume(DatadogContracts12.V2.StaticAnalysisSca.Dependencies.Create.route) }
            Self.record("DatadogContracts12.V2.StaticAnalysisSca.Licenses.List.Run.route", expected: 3) { Benchmark.consume(DatadogContracts12.V2.StaticAnalysisSca.Licenses.List.Run.route) }
            Self.record("DatadogContracts12.V2.StaticAnalysisSca.Vulnerabilities.ResolveVulnerableSymbols.Run.route", expected: 4) {
                Benchmark.consume(DatadogContracts12.V2.StaticAnalysisSca.Vulnerabilities.ResolveVulnerableSymbols.Run.route)
            }
            Self.record("DatadogContracts12.V2.StaticAnalysis.Ai.Memory.List.route", expected: 2) { Benchmark.consume(DatadogContracts12.V2.StaticAnalysis.Ai.Memory.List.route) }
            Self.record("DatadogContracts12.V2.StaticAnalysis.Ai.Memory.Create.route", expected: 2) { Benchmark.consume(DatadogContracts12.V2.StaticAnalysis.Ai.Memory.Create.route) }
            Self.record("DatadogContracts12.V2.StaticAnalysis.Ai.Memory.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts12.V2.StaticAnalysis.Ai.Memory.Delete.route) }
            Self.record("DatadogContracts12.V2.StaticAnalysis.Ai.Prompts.List.route", expected: 2) { Benchmark.consume(DatadogContracts12.V2.StaticAnalysis.Ai.Prompts.List.route) }
            Self.record("DatadogContracts12.V2.StaticAnalysis.Ai.Rulesets.Rules.Revisions.List.route", expected: 4) {
                Benchmark.consume(DatadogContracts12.V2.StaticAnalysis.Ai.Rulesets.Rules.Revisions.List.route)
            }
            Self.record("DatadogContracts12.V2.StaticAnalysis.Ai.Rulesets.Rules.Revisions.Create.route", expected: 4) {
                Benchmark.consume(DatadogContracts12.V2.StaticAnalysis.Ai.Rulesets.Rules.Revisions.Create.route)
            }
            Self.record("DatadogContracts12.V2.StaticAnalysis.Ai.Rulesets.Rules.Revisions.Get.route", expected: 4) {
                Benchmark.consume(DatadogContracts12.V2.StaticAnalysis.Ai.Rulesets.Rules.Revisions.Get.route)
            }
            Self.record("DatadogContracts12.V2.StaticAnalysis.Ai.Rulesets.Rules.Create.route", expected: 3) { Benchmark.consume(DatadogContracts12.V2.StaticAnalysis.Ai.Rulesets.Rules.Create.route) }
            Self.record("DatadogContracts12.V2.StaticAnalysis.Ai.Rulesets.Rules.Get.route", expected: 3) { Benchmark.consume(DatadogContracts12.V2.StaticAnalysis.Ai.Rulesets.Rules.Get.route) }
            Self.record("DatadogContracts12.V2.StaticAnalysis.Ai.Rulesets.Rules.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts12.V2.StaticAnalysis.Ai.Rulesets.Rules.Delete.route) }
            Self.record("DatadogContracts12.V2.StaticAnalysis.Ai.Rulesets.List.route", expected: 2) { Benchmark.consume(DatadogContracts12.V2.StaticAnalysis.Ai.Rulesets.List.route) }
            Self.record("DatadogContracts12.V2.StaticAnalysis.Ai.Rulesets.Create.route", expected: 2) { Benchmark.consume(DatadogContracts12.V2.StaticAnalysis.Ai.Rulesets.Create.route) }
            Self.record("DatadogContracts12.V2.StaticAnalysis.Ai.Rulesets.Get.route", expected: 2) { Benchmark.consume(DatadogContracts12.V2.StaticAnalysis.Ai.Rulesets.Get.route) }
            Self.record("DatadogContracts12.V2.StaticAnalysis.Ai.Rulesets.Update.route", expected: 2) { Benchmark.consume(DatadogContracts12.V2.StaticAnalysis.Ai.Rulesets.Update.route) }
            Self.record("DatadogContracts12.V2.StaticAnalysis.Ai.Rulesets.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts12.V2.StaticAnalysis.Ai.Rulesets.Delete.route) }
            Self.record("DatadogContracts12.V2.StaticAnalysis.Codegen.Rulesets.List.route", expected: 2) { Benchmark.consume(DatadogContracts12.V2.StaticAnalysis.Codegen.Rulesets.List.route) }
            Self.record("DatadogContracts12.V2.StaticAnalysis.Custom.Rulesets.Rules.Revisions.Revert.Run.route", expected: 4) {
                Benchmark.consume(DatadogContracts12.V2.StaticAnalysis.Custom.Rulesets.Rules.Revisions.Revert.Run.route)
            }
            Self.record("DatadogContracts12.V2.StaticAnalysis.Custom.Rulesets.Rules.Revisions.List.route", expected: 4) {
                Benchmark.consume(DatadogContracts12.V2.StaticAnalysis.Custom.Rulesets.Rules.Revisions.List.route)
            }
            Self.record("DatadogContracts12.V2.StaticAnalysis.Custom.Rulesets.Rules.Revisions.Replace.route", expected: 4) {
                Benchmark.consume(DatadogContracts12.V2.StaticAnalysis.Custom.Rulesets.Rules.Revisions.Replace.route)
            }
            Self.record("DatadogContracts12.V2.StaticAnalysis.Custom.Rulesets.Rules.Revisions.Get.route", expected: 4) {
                Benchmark.consume(DatadogContracts12.V2.StaticAnalysis.Custom.Rulesets.Rules.Revisions.Get.route)
            }
            Self.record("DatadogContracts12.V2.StaticAnalysis.Custom.Rulesets.Rules.Update.route", expected: 3) {
                Benchmark.consume(DatadogContracts12.V2.StaticAnalysis.Custom.Rulesets.Rules.Update.route)
            }
            Self.record("DatadogContracts12.V2.StaticAnalysis.Custom.Rulesets.Rules.Get.route", expected: 3) {
                Benchmark.consume(DatadogContracts12.V2.StaticAnalysis.Custom.Rulesets.Rules.Get.route)
            }
        }

        @Test
        func `Routes 2`() {
            Self.record("DatadogContracts12.V2.StaticAnalysis.Custom.Rulesets.Rules.Delete.route", expected: 3) {
                Benchmark.consume(DatadogContracts12.V2.StaticAnalysis.Custom.Rulesets.Rules.Delete.route)
            }
            Self.record("DatadogContracts12.V2.StaticAnalysis.Custom.Rulesets.List.route", expected: 2) { Benchmark.consume(DatadogContracts12.V2.StaticAnalysis.Custom.Rulesets.List.route) }
            Self.record("DatadogContracts12.V2.StaticAnalysis.Custom.Rulesets.Replace.route", expected: 2) { Benchmark.consume(DatadogContracts12.V2.StaticAnalysis.Custom.Rulesets.Replace.route) }
            Self.record("DatadogContracts12.V2.StaticAnalysis.Custom.Rulesets.Get.route", expected: 2) { Benchmark.consume(DatadogContracts12.V2.StaticAnalysis.Custom.Rulesets.Get.route) }
            Self.record("DatadogContracts12.V2.StaticAnalysis.Custom.Rulesets.Update.route", expected: 2) { Benchmark.consume(DatadogContracts12.V2.StaticAnalysis.Custom.Rulesets.Update.route) }
            Self.record("DatadogContracts12.V2.StaticAnalysis.Custom.Rulesets.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts12.V2.StaticAnalysis.Custom.Rulesets.Delete.route) }
            Self.record("DatadogContracts12.V2.StaticAnalysis.DefaultRulesets.Get.route", expected: 3) { Benchmark.consume(DatadogContracts12.V2.StaticAnalysis.DefaultRulesets.Get.route) }
            Self.record("DatadogContracts12.V2.StaticAnalysis.Rulesets.Create.route", expected: 2) { Benchmark.consume(DatadogContracts12.V2.StaticAnalysis.Rulesets.Create.route) }
            Self.record("DatadogContracts12.V2.StaticAnalysis.Rulesets.Get.route", expected: 2) { Benchmark.consume(DatadogContracts12.V2.StaticAnalysis.Rulesets.Get.route) }
            Self.record("DatadogContracts12.V2.StaticAnalysis.Secrets.Rules.List.route", expected: 2) { Benchmark.consume(DatadogContracts12.V2.StaticAnalysis.Secrets.Rules.List.route) }
            Self.record("DatadogContracts12.V2.StaticAnalysis.StaticAnalysisServer.Analyze.Run.route", expected: 3) {
                Benchmark.consume(DatadogContracts12.V2.StaticAnalysis.StaticAnalysisServer.Analyze.Run.route)
            }
            Self.record("DatadogContracts12.V2.StaticAnalysis.StaticAnalysisServer.GetAst.Run.route", expected: 3) {
                Benchmark.consume(DatadogContracts12.V2.StaticAnalysis.StaticAnalysisServer.GetAst.Run.route)
            }
            Self.record("DatadogContracts12.V2.StaticAnalysis.StaticAnalysisServer.NodeTypes.Get.route", expected: 3) {
                Benchmark.consume(DatadogContracts12.V2.StaticAnalysis.StaticAnalysisServer.NodeTypes.Get.route)
            }
            Self.record("DatadogContracts12.V2.StaticAnalysis.StaticAnalysisServer.TreeSitterWasm.Get.route", expected: 4) {
                Benchmark.consume(DatadogContracts12.V2.StaticAnalysis.StaticAnalysisServer.TreeSitterWasm.Get.route)
            }
            Self.record("DatadogContracts12.V2.Statuspages.Degradations.Backfill.Run.route", expected: 3) { Benchmark.consume(DatadogContracts12.V2.Statuspages.Degradations.Backfill.Run.route) }
            Self.record("DatadogContracts12.V2.Statuspages.Degradations.Updates.Update.route", expected: 4) { Benchmark.consume(DatadogContracts12.V2.Statuspages.Degradations.Updates.Update.route) }
            Self.record("DatadogContracts12.V2.Statuspages.Degradations.Updates.Delete.route", expected: 4) { Benchmark.consume(DatadogContracts12.V2.Statuspages.Degradations.Updates.Delete.route) }
            Self.record("DatadogContracts12.V2.Statuspages.Degradations.List.route", expected: 2) { Benchmark.consume(DatadogContracts12.V2.Statuspages.Degradations.List.route) }
            Self.record("DatadogContracts12.V2.Statuspages.Degradations.Create.route", expected: 3) { Benchmark.consume(DatadogContracts12.V2.Statuspages.Degradations.Create.route) }
            Self.record("DatadogContracts12.V2.Statuspages.Degradations.Get.route", expected: 3) { Benchmark.consume(DatadogContracts12.V2.Statuspages.Degradations.Get.route) }
            Self.record("DatadogContracts12.V2.Statuspages.Degradations.Update.route", expected: 3) { Benchmark.consume(DatadogContracts12.V2.Statuspages.Degradations.Update.route) }
            Self.record("DatadogContracts12.V2.Statuspages.Degradations.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts12.V2.Statuspages.Degradations.Delete.route) }
            Self.record("DatadogContracts12.V2.Statuspages.Maintenances.Backfill.Run.route", expected: 3) { Benchmark.consume(DatadogContracts12.V2.Statuspages.Maintenances.Backfill.Run.route) }
            Self.record("DatadogContracts12.V2.Statuspages.Maintenances.Updates.Update.route", expected: 4) { Benchmark.consume(DatadogContracts12.V2.Statuspages.Maintenances.Updates.Update.route) }
            Self.record("DatadogContracts12.V2.Statuspages.Maintenances.List.route", expected: 2) { Benchmark.consume(DatadogContracts12.V2.Statuspages.Maintenances.List.route) }
            Self.record("DatadogContracts12.V2.Statuspages.Maintenances.Create.route", expected: 3) { Benchmark.consume(DatadogContracts12.V2.Statuspages.Maintenances.Create.route) }
            Self.record("DatadogContracts12.V2.Statuspages.Maintenances.Get.route", expected: 3) { Benchmark.consume(DatadogContracts12.V2.Statuspages.Maintenances.Get.route) }
            Self.record("DatadogContracts12.V2.Statuspages.Maintenances.Update.route", expected: 3) { Benchmark.consume(DatadogContracts12.V2.Statuspages.Maintenances.Update.route) }
            Self.record("DatadogContracts12.V2.Statuspages.AccessPolicies.Email.List.route", expected: 3) { Benchmark.consume(DatadogContracts12.V2.Statuspages.AccessPolicies.Email.List.route) }
            Self.record("DatadogContracts12.V2.Statuspages.AccessPolicies.Email.Create.route", expected: 3) { Benchmark.consume(DatadogContracts12.V2.Statuspages.AccessPolicies.Email.Create.route) }
            Self.record("DatadogContracts12.V2.Statuspages.AccessPolicies.Email.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts12.V2.Statuspages.AccessPolicies.Email.Delete.route) }
            Self.record("DatadogContracts12.V2.Statuspages.Components.List.route", expected: 3) { Benchmark.consume(DatadogContracts12.V2.Statuspages.Components.List.route) }
            Self.record("DatadogContracts12.V2.Statuspages.Components.Create.route", expected: 3) { Benchmark.consume(DatadogContracts12.V2.Statuspages.Components.Create.route) }
            Self.record("DatadogContracts12.V2.Statuspages.Components.Get.route", expected: 3) { Benchmark.consume(DatadogContracts12.V2.Statuspages.Components.Get.route) }
            Self.record("DatadogContracts12.V2.Statuspages.Components.Update.route", expected: 3) { Benchmark.consume(DatadogContracts12.V2.Statuspages.Components.Update.route) }
            Self.record("DatadogContracts12.V2.Statuspages.Components.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts12.V2.Statuspages.Components.Delete.route) }
            Self.record("DatadogContracts12.V2.Statuspages.DegradationTemplates.List.route", expected: 3) { Benchmark.consume(DatadogContracts12.V2.Statuspages.DegradationTemplates.List.route) }
            Self.record("DatadogContracts12.V2.Statuspages.DegradationTemplates.Create.route", expected: 3) { Benchmark.consume(DatadogContracts12.V2.Statuspages.DegradationTemplates.Create.route) }
            Self.record("DatadogContracts12.V2.Statuspages.DegradationTemplates.Get.route", expected: 3) { Benchmark.consume(DatadogContracts12.V2.Statuspages.DegradationTemplates.Get.route) }
            Self.record("DatadogContracts12.V2.Statuspages.DegradationTemplates.Update.route", expected: 3) { Benchmark.consume(DatadogContracts12.V2.Statuspages.DegradationTemplates.Update.route) }
            Self.record("DatadogContracts12.V2.Statuspages.DegradationTemplates.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts12.V2.Statuspages.DegradationTemplates.Delete.route) }
            Self.record("DatadogContracts12.V2.Statuspages.MaintenanceTemplates.List.route", expected: 3) { Benchmark.consume(DatadogContracts12.V2.Statuspages.MaintenanceTemplates.List.route) }
            Self.record("DatadogContracts12.V2.Statuspages.MaintenanceTemplates.Create.route", expected: 3) { Benchmark.consume(DatadogContracts12.V2.Statuspages.MaintenanceTemplates.Create.route) }
            Self.record("DatadogContracts12.V2.Statuspages.MaintenanceTemplates.Get.route", expected: 3) { Benchmark.consume(DatadogContracts12.V2.Statuspages.MaintenanceTemplates.Get.route) }
            Self.record("DatadogContracts12.V2.Statuspages.MaintenanceTemplates.Update.route", expected: 3) { Benchmark.consume(DatadogContracts12.V2.Statuspages.MaintenanceTemplates.Update.route) }
            Self.record("DatadogContracts12.V2.Statuspages.MaintenanceTemplates.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts12.V2.Statuspages.MaintenanceTemplates.Delete.route) }
            Self.record("DatadogContracts12.V2.Statuspages.List.route", expected: 2) { Benchmark.consume(DatadogContracts12.V2.Statuspages.List.route) }
            Self.record("DatadogContracts12.V2.Statuspages.Create.route", expected: 2) { Benchmark.consume(DatadogContracts12.V2.Statuspages.Create.route) }
            Self.record("DatadogContracts12.V2.Statuspages.Get.route", expected: 3) { Benchmark.consume(DatadogContracts12.V2.Statuspages.Get.route) }
            Self.record("DatadogContracts12.V2.Statuspages.Update.route", expected: 2) { Benchmark.consume(DatadogContracts12.V2.Statuspages.Update.route) }
        }

        @Test
        func `Routes 3`() {
            Self.record("DatadogContracts12.V2.Statuspages.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts12.V2.Statuspages.Delete.route) }
            Self.record("DatadogContracts12.V2.Statuspages.Publish.route", expected: 3) { Benchmark.consume(DatadogContracts12.V2.Statuspages.Publish.route) }
            Self.record("DatadogContracts12.V2.Statuspages.Unpublish.route", expected: 3) { Benchmark.consume(DatadogContracts12.V2.Statuspages.Unpublish.route) }
            Self.record("DatadogContracts12.V2.Stegadography.GetWidgets.Run.route", expected: 2) { Benchmark.consume(DatadogContracts12.V2.Stegadography.GetWidgets.Run.route) }
            Self.record("DatadogContracts12.V2.Synthetics.ApiMultistep.Subtests.Parents.List.route", expected: 3) {
                Benchmark.consume(DatadogContracts12.V2.Synthetics.ApiMultistep.Subtests.Parents.List.route)
            }
            Self.record("DatadogContracts12.V2.Synthetics.ApiMultistep.Subtests.Get.route", expected: 2) { Benchmark.consume(DatadogContracts12.V2.Synthetics.ApiMultistep.Subtests.Get.route) }
            Self.record("DatadogContracts12.V2.Synthetics.Downtimes.Tests.Replace.route", expected: 3) { Benchmark.consume(DatadogContracts12.V2.Synthetics.Downtimes.Tests.Replace.route) }
            Self.record("DatadogContracts12.V2.Synthetics.Downtimes.Tests.Delete.route", expected: 3) { Benchmark.consume(DatadogContracts12.V2.Synthetics.Downtimes.Tests.Delete.route) }
            Self.record("DatadogContracts12.V2.Synthetics.Downtimes.List.route", expected: 2) { Benchmark.consume(DatadogContracts12.V2.Synthetics.Downtimes.List.route) }
            Self.record("DatadogContracts12.V2.Synthetics.Downtimes.Create.route", expected: 2) { Benchmark.consume(DatadogContracts12.V2.Synthetics.Downtimes.Create.route) }
            Self.record("DatadogContracts12.V2.Synthetics.Downtimes.Get.route", expected: 2) { Benchmark.consume(DatadogContracts12.V2.Synthetics.Downtimes.Get.route) }
            Self.record("DatadogContracts12.V2.Synthetics.Downtimes.Replace.route", expected: 2) { Benchmark.consume(DatadogContracts12.V2.Synthetics.Downtimes.Replace.route) }
            Self.record("DatadogContracts12.V2.Synthetics.Downtimes.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts12.V2.Synthetics.Downtimes.Delete.route) }
            Self.record("DatadogContracts12.V2.Synthetics.Settings.OnDemandConcurrencyCap.Get.route", expected: 3) {
                Benchmark.consume(DatadogContracts12.V2.Synthetics.Settings.OnDemandConcurrencyCap.Get.route)
            }
            Self.record("DatadogContracts12.V2.Synthetics.Settings.OnDemandConcurrencyCap.Create.route", expected: 3) {
                Benchmark.consume(DatadogContracts12.V2.Synthetics.Settings.OnDemandConcurrencyCap.Create.route)
            }
            Self.record("DatadogContracts12.V2.Synthetics.Suites.BulkDelete.Run.route", expected: 2) { Benchmark.consume(DatadogContracts12.V2.Synthetics.Suites.BulkDelete.Run.route) }
            Self.record("DatadogContracts12.V2.Synthetics.Suites.Search.Run.route", expected: 2) { Benchmark.consume(DatadogContracts12.V2.Synthetics.Suites.Search.Run.route) }
            Self.record("DatadogContracts12.V2.Synthetics.Suites.Jsonpatch.Update.route", expected: 3) { Benchmark.consume(DatadogContracts12.V2.Synthetics.Suites.Jsonpatch.Update.route) }
            Self.record("DatadogContracts12.V2.Synthetics.Suites.Create.route", expected: 2) { Benchmark.consume(DatadogContracts12.V2.Synthetics.Suites.Create.route) }
            Self.record("DatadogContracts12.V2.Synthetics.Suites.Get.route", expected: 3) { Benchmark.consume(DatadogContracts12.V2.Synthetics.Suites.Get.route) }
            Self.record("DatadogContracts12.V2.Synthetics.Suites.Replace.route", expected: 2) { Benchmark.consume(DatadogContracts12.V2.Synthetics.Suites.Replace.route) }
            Self.record("DatadogContracts12.V2.Synthetics.Tests.Browser.Results.List.route", expected: 3) { Benchmark.consume(DatadogContracts12.V2.Synthetics.Tests.Browser.Results.List.route) }
            Self.record("DatadogContracts12.V2.Synthetics.Tests.Browser.Results.Get.route", expected: 3) { Benchmark.consume(DatadogContracts12.V2.Synthetics.Tests.Browser.Results.Get.route) }
            Self.record("DatadogContracts12.V2.Synthetics.Tests.BulkDelete.Run.route", expected: 2) { Benchmark.consume(DatadogContracts12.V2.Synthetics.Tests.BulkDelete.Run.route) }
            Self.record("DatadogContracts12.V2.Synthetics.Tests.Fast.Get.route", expected: 2) { Benchmark.consume(DatadogContracts12.V2.Synthetics.Tests.Fast.Get.route) }
            Self.record("DatadogContracts12.V2.Synthetics.Tests.Network.Create.route", expected: 2) { Benchmark.consume(DatadogContracts12.V2.Synthetics.Tests.Network.Create.route) }
            Self.record("DatadogContracts12.V2.Synthetics.Tests.Network.Get.route", expected: 2) { Benchmark.consume(DatadogContracts12.V2.Synthetics.Tests.Network.Get.route) }
            Self.record("DatadogContracts12.V2.Synthetics.Tests.Network.Replace.route", expected: 2) { Benchmark.consume(DatadogContracts12.V2.Synthetics.Tests.Network.Replace.route) }
            Self.record("DatadogContracts12.V2.Synthetics.Tests.PollResults.List.route", expected: 2) { Benchmark.consume(DatadogContracts12.V2.Synthetics.Tests.PollResults.List.route) }
            Self.record("DatadogContracts12.V2.Synthetics.Tests.Files.Download.Run.route", expected: 3) { Benchmark.consume(DatadogContracts12.V2.Synthetics.Tests.Files.Download.Run.route) }
            Self.record("DatadogContracts12.V2.Synthetics.Tests.Files.MultipartPresignedUrls.Create.route", expected: 4) {
                Benchmark.consume(DatadogContracts12.V2.Synthetics.Tests.Files.MultipartPresignedUrls.Create.route)
            }
            Self.record("DatadogContracts12.V2.Synthetics.Tests.Files.MultipartUploadAbort.Run.route", expected: 4) {
                Benchmark.consume(DatadogContracts12.V2.Synthetics.Tests.Files.MultipartUploadAbort.Run.route)
            }
            Self.record("DatadogContracts12.V2.Synthetics.Tests.Files.MultipartUploadComplete.Run.route", expected: 4) {
                Benchmark.consume(DatadogContracts12.V2.Synthetics.Tests.Files.MultipartUploadComplete.Run.route)
            }
            Self.record("DatadogContracts12.V2.Synthetics.Tests.ParentSuites.List.route", expected: 4) { Benchmark.consume(DatadogContracts12.V2.Synthetics.Tests.ParentSuites.List.route) }
            Self.record("DatadogContracts12.V2.Synthetics.Tests.Results.List.route", expected: 4) { Benchmark.consume(DatadogContracts12.V2.Synthetics.Tests.Results.List.route) }
            Self.record("DatadogContracts12.V2.Synthetics.Tests.Results.Get.route", expected: 4) { Benchmark.consume(DatadogContracts12.V2.Synthetics.Tests.Results.Get.route) }
            Self.record("DatadogContracts12.V2.Synthetics.Tests.VersionHistory.List.route", expected: 4) { Benchmark.consume(DatadogContracts12.V2.Synthetics.Tests.VersionHistory.List.route) }
            Self.record("DatadogContracts12.V2.Synthetics.Tests.VersionHistory.Get.route", expected: 4) { Benchmark.consume(DatadogContracts12.V2.Synthetics.Tests.VersionHistory.Get.route) }
            Self.record("DatadogContracts12.V2.Synthetics.Variables.Jsonpatch.Update.route", expected: 3) { Benchmark.consume(DatadogContracts12.V2.Synthetics.Variables.Jsonpatch.Update.route) }
            Self.record("DatadogContracts12.V2.Tags.Enrichment.Reorder.Run.route", expected: 2) { Benchmark.consume(DatadogContracts12.V2.Tags.Enrichment.Reorder.Run.route) }
            Self.record("DatadogContracts12.V2.Tags.Enrichment.Status.List.route", expected: 2) { Benchmark.consume(DatadogContracts12.V2.Tags.Enrichment.Status.List.route) }
            Self.record("DatadogContracts12.V2.Tags.Enrichment.ValidateQuery.Run.route", expected: 2) { Benchmark.consume(DatadogContracts12.V2.Tags.Enrichment.ValidateQuery.Run.route) }
            Self.record("DatadogContracts12.V2.Tags.Enrichment.List.route", expected: 2) { Benchmark.consume(DatadogContracts12.V2.Tags.Enrichment.List.route) }
            Self.record("DatadogContracts12.V2.Tags.Enrichment.Create.route", expected: 2) { Benchmark.consume(DatadogContracts12.V2.Tags.Enrichment.Create.route) }
            Self.record("DatadogContracts12.V2.Tags.Enrichment.Get.route", expected: 3) { Benchmark.consume(DatadogContracts12.V2.Tags.Enrichment.Get.route) }
            Self.record("DatadogContracts12.V2.Tags.Enrichment.Update.route", expected: 2) { Benchmark.consume(DatadogContracts12.V2.Tags.Enrichment.Update.route) }
            Self.record("DatadogContracts12.V2.Tags.Enrichment.Delete.route", expected: 2) { Benchmark.consume(DatadogContracts12.V2.Tags.Enrichment.Delete.route) }
        }
    }
#endif

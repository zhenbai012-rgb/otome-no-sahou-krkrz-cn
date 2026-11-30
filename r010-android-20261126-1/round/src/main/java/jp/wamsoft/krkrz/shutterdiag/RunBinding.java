package jp.wamsoft.krkrz.shutterdiag;

import java.util.ArrayList;
import java.util.Collections;
import java.util.List;

/**
 * R008: decide whether a stored run belongs to the currently installed build.
 *
 * A run is current only when its own request identity (build id + data.xp3 hash
 * + versionCode) matches this APK identity. Everything else is explicitly
 * excluded/legacy; it must not be validated with the top-level identity of a
 * newer build.
 *
 * Pure java.util so it runs under a plain JDK.
 */
public final class RunBinding {
    public static final String CURRENT = "current";
    public static final String EXCLUDED = "excluded";
    public static final String UNKNOWN = "unknown";

    private RunBinding() {
    }

    public static final class Result {
        public final String classification;
        public final List<String> reasons;

        Result(String classification, List<String> reasons) {
            this.classification = classification;
            this.reasons = Collections.unmodifiableList(reasons);
        }

        public boolean isCurrent() {
            return CURRENT.equals(classification);
        }
    }

    public static Result classify(String currentBuild, String currentDataSha,
                                  long currentVersionCode, String requestBuild,
                                  String requestDataSha, long requestVersionCode) {
        List<String> reasons = new ArrayList<>();
        if (currentBuild == null || currentBuild.isEmpty()
                || requestBuild == null || requestBuild.isEmpty()
                || !currentBuild.equals(requestBuild)) {
            reasons.add("identity_build_mismatch");
        }
        if (currentDataSha == null || currentDataSha.isEmpty()
                || requestDataSha == null || requestDataSha.isEmpty()
                || !currentDataSha.equals(requestDataSha)) {
            reasons.add("data_xp3_sha256_mismatch");
        }
        if (requestVersionCode > 0 && currentVersionCode > 0
                && requestVersionCode != currentVersionCode) {
            reasons.add("version_code_mismatch");
        }
        if (reasons.isEmpty()) {
            return new Result(CURRENT, reasons);
        }
        return new Result(EXCLUDED, reasons);
    }
}
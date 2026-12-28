package org.apaas.model;

/**
 * States for a farmer-reported symptom observation.
 * Migrated from legacy C++ AnalysisEngine.h.
 */
public enum ObservationState {
    OBSERVED,
    ABSENT,
    UNKNOWN,
    NOT_APPLICABLE
}

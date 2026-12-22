extends Node
class_name NarrativeFlags

## NarrativeFlags - stable event identifiers (Narrative Bible §13).
##
## All flags are stored in SaveManager under "narrative_flags". This class
## only documents the canonical IDs; reading/writing goes through
## SaveManager.set_narrative_flag / get_narrative_flag.
##
## Ending conditions (§13):
##   owned_dev_harm, opened_unredacted_archive, helped_piuba,
##   refused_crowd_dehumanisation, accepted_personal_agency,
##   completed_rudrai_repair, shared_nimri_objects, carried_khar_pat_letters,
##   carried_the_record, chose_both_memories, rejected_false_certainty,
##   accepted_gayatris_hand

const FLAG_ENDING_OWNED_DEV_HARM: String = "owned_dev_harm"
const FLAG_ENDING_OPENED_UNREDACTED_ARCHIVE: String = "opened_unredacted_archive"
const FLAG_ENDING_HELPED_PIUBA: String = "helped_piuba"
const FLAG_ENDING_REFUSED_CROWD_DEHUMANISATION: String = "refused_crowd_dehumanisation"
const FLAG_ENDING_ACCEPTED_PERSONAL_AGENCY: String = "accepted_personal_agency"
const FLAG_ENDING_COMPLETED_RUDRAI_REPAIR: String = "completed_rudrai_repair"
const FLAG_ENDING_SHARED_NIMRI_OBJECTS: String = "shared_nimri_objects"
const FLAG_ENDING_CARRIED_KHAR_PAT_LETTERS: String = "carried_khar_pat_letters"
const FLAG_ENDING_CARRIED_THE_RECORD: String = "carried_the_record"
const FLAG_ENDING_CHOSE_BOTH_MEMORIES: String = "chose_both_memories"
const FLAG_ENDING_REJECTED_FALSE_CERTAINTY: String = "rejected_false_certainty"
const FLAG_ENDING_ACCEPTED_GAYATRIS_HAND: String = "accepted_gayatris_hand"

# Scene-state flags (§13)
const FLAG_GIRIDHAR_CONFRONTATION_SEEN: String = "giridhar_confrontation_seen"
const FLAG_BRIJESHWAR_CONFRONTATION_SEEN: String = "brijeshwar_confrontation_seen"
const FLAG_CLERK_RECORD_RESTORED: String = "clerk_record_restored"
const FLAG_TOOK_PAGE_PRIVATELY: String = "took_page_privately"
const FLAG_DESTROYED_ARCHIVE: String = "destroyed_archive"
const FLAG_HEARD_WESTERN_PROVINCE_LAMENT: String = "heard_western_province_lament"
const FLAG_HEARD_TEACHER_POET: String = "heard_teacher_poet"
const FLAG_HEARD_PRINCESS_SINGER: String = "heard_princess_singer"
const FLAG_ALIGNED_TWO_GARLANDS: String = "aligned_two_garlands"
const FLAG_HEARD_ANCESTOR_HISTORY: String = "heard_ancestor_history"
const FLAG_CHOSE_NIRJARI: String = "chose_nirjari"
const FLAG_CHOSE_SMARAI: String = "chose_smarai"
const FLAG_VIRGIL_DEPARTED: String = "virgil_departed"

# Prologue
const FLAG_PROLOGUE_GAYATRIS_OFFER: String = "prologue_gayatris_offer"
const FLAG_DEV_REFUSED_COMPANY: String = "dev_refused_company"

# Realm progress
const FLAG_REALM_INFERNO_COMPLETE: String = "realm_inferno_complete"
const FLAG_REALM_PURGATORIO_COMPLETE: String = "realm_purgatorio_complete"
const FLAG_REALM_PARADISO_COMPLETE: String = "realm_paradiso_complete"

func is_set(flag_id: String) -> bool:
	return SaveManager.get_narrative_flag(flag_id, false)

func set_flag(flag_id: String, value: bool = true) -> void:
	SaveManager.set_narrative_flag(flag_id, value)

## Ending eligibility (Narrative Bible §12.2).
## Returns {eligible: bool, missing: Array[String]}.
func ending_b_eligible() -> Dictionary:
	var missing: Array = []
	var checks: Array = [
		FLAG_ENDING_OWNED_DEV_HARM,
		FLAG_ENDING_ACCEPTED_PERSONAL_AGENCY,
		FLAG_ENDING_COMPLETED_RUDRAI_REPAIR,
		FLAG_ENDING_SHARED_NIMRI_OBJECTS,
		FLAG_ENDING_CARRIED_KHAR_PAT_LETTERS,
		FLAG_ENDING_CARRIED_THE_RECORD,
		FLAG_ENDING_CHOSE_BOTH_MEMORIES,
		FLAG_ENDING_REJECTED_FALSE_CERTAINTY,
		FLAG_ENDING_ACCEPTED_GAYATRIS_HAND,
	]
	for flag in checks:
		if not is_set(flag):
			missing.append(flag)
	return {
		"eligible": missing.size() == 0,
		"missing": missing
	}


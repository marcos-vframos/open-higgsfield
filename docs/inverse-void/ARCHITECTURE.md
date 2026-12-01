# INVERSE VOID — Creative Intelligence Systems

Private workspace, local-first. No paid API calls by default. Existing OpenHiggsfield main branch remains unchanged.

## Modules
| Module | Responsibility | Candidate engine |
|---|---|---|
| Vision | Image production briefs, references, image workflows | ComfyUI |
| Motion | Video and animation, first/last frame | Wan2.2, LTX-Video, ComfyUI |
| Sonic | Voice, audio, narration | VoiceStudio (integration unverified) |
| Forge | 3D asset workflows | External Blender / 3D workflows (not integrated) |
| Core | Engine registry, health checks, capacity, queue routing | ComfyUI API |
| Vault | Local media library, provenance, export | IndexedDB initially |
| Flow | Production plans, workflow versions, orchestration | Local manual plans initially |

## Confirmed repositories
- marcos-vframos/ComfyUI
- marcos-vframos/ComfyUI_frontend
- marcos-vframos/Wan2.2
- marcos-vframos/LTX-Video
- marcos-vframos/open-higgsfield
- marcos-vframos/VoiceStudio

## Integration milestones
1. Local-first interface with seven modules and honest engine status. Prototype is delivered separately as HTML; this document does not claim it is committed here.
2. Validate authorized remote GPU, quota, storage and model availability; never expose unauthenticated ComfyUI publicly.
3. Build server-side adapter for ComfyUI: system_stats, object_info, upload/image, prompt, history, view; validate workflow schema against installed nodes before submission. Keep credentials server-side. No paid fallback unless authorized.
4. Totem Ração acceptance: fixed camera, consistent setting, initial/final references, natural animal movement, independently rendered UI. Evaluate real outputs before approval.
5. Persist assets and job provenance, enforce cancellation, rate limits, GPU lifecycle, explicit approvals and backups.

## Constraints
Current client hardware Intel HD 4400, 128 MB dedicated GPU memory, approximately 6 GB RAM; remote processing is required for realistic video. Free cloud GPU availability and execution are not guaranteed. GPL and model license obligations must be reviewed for redistribution. No deployment or merge authorized by this commit.

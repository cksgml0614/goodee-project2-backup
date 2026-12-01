# platform — ZeroDefect 저장소 서버 (10번, lab 계정, rootless Podman)

| 서비스 | 주소 | 이미지 |
|---|---|---|
| Gitea + PostgreSQL | git.zerodefect.internal:3300 / :2222 | gitea 28.4.0-rootless, postgres 16-alpine |
| zot (이미지) | registry.zerodefect.internal:5000 | zot v2.1.23 |
| devpi (라이브러리) | pypi.zerodefect.internal:3141 | devpi-server 6.21.0 (자체 빌드, zot) |

- 파일 배치: repo-server/{gitea,zot,nexus} → ~/infra/…, quadlet/*.kube → ~/.config/containers/systemd/, podman/registries.conf → ~/.config/containers/
- 비밀값은 저장소에 없음: Podman secret `gitea-db`, Podman secret devpi-root, ~/.devpi-upload(업로드 계정), 관리자 비밀번호
- TODO: 설치·설정 스크립트화(linger, firewalld 3300·2222·5000·3141, hosts, kube 네트워크 172.20.0.0/24, devpi 인덱스 설정) → 이후 Ansible

- 백업: GitHub 비공개 저장소 cksgml0614/goodee-project2-backup (branch: platform) — 외부 보관용, 서비스 동작과 무관

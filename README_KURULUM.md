# ME 536 — Antigravity Agent Skills Paketi

Bu paket, **ME 536 (Design of Intelligent Machines)** dersinin tüm temel bloklarını (Weeks 1–9), dersin kodlama kurallarını (syllabus) ve Drive'daki `me536_toolkit.py` modülünü **Google Antigravity** (App, IDE, CLI) içine **Agent Skills** olarak entegre etmek için hazırlanmıştır.

## Paket İçeriği (`.agents/skills/`)

| Skill Adı | Kapsam | Kullanım |
|---|---|---|
| `me536-colab-scaffold` | Colab + Drive kurulumu, `me536_toolkit.py` köprüsü, syllabus kod kuralları | Yeni notebook/hücre açarken, quiz öncesi kontrol |
| `me536-linalg-subspaces` | Weeks 3–4: Change of basis, 4 fundamental subspaces, projection, Gram-Schmidt/QR, norms, principal angles | Lineer cebir soruları ve 2D/3D görselleştirmeler |
| `me536-svd-dimred` | Weeks 5–6: Economy SVD, rank-k, %90 enerji ($\Sigma\sigma_i^2$), Gavish–Donoho, $A^+$, PCA/centering, CUR, LDA | Boyut indirgeme, denoising, yüksek boyutta veri okuma |
| `me536-clustering-graphs` | Weeks 7–8: k-means, hierarchical/dendrogram, scaling, Mahalanobis, Graph Laplacian ($L=D-A$), SIM, spectral, RANSAC | Kümeleme, graf analizi, aykırı değer temizleme |
| `me536-search-algorithms` | Week 9: BFS, DFS, UCS, A*, Dijkstra, Bellman-Ford, Floyd-Warshall, MST, Minimax | Arama ağaçları ve grid/graf yol bulma |

---

## Kurulum: Antigravity + Drive + Colab Nasıl Birlikte Çalışır?

> **Önemli Mimari Not:** Antigravity, skilleri doğrudan Google Drive bulut bağlantısından değil, **yerel dosya sistemindeki** standart klasörlerden keşfeder:
> - **Proje (Workspace) düzeyi:** `<proje_klasörü>/.agents/skills/<skill-adı>/SKILL.md`
> - **Genel (Global — tüm projeler):** `~/.gemini/config/skills/<skill-adı>/SKILL.md`
>
> Google Colab tarafında ise `.ipynb` defterleri bu `SKILL.md` dosyalarını doğrudan çalıştırmaz; Colab `My Drive/ME536/me536_toolkit.py` dosyasını `import` eder. Bu paket, Antigravity'nin Colab uyumlu hücreleri tek seferde ve ders kurallarına uygun yazmasını sağlar.

### Seçenek A — Tek Komutla Kurulum (macOS / Linux Terminal)

Bu ZIP'i indirdiğiniz klasörde terminali açıp:

```bash
# 1. Global kurulum (tüm Antigravity App / IDE / CLI projelerinde çalışır):
unzip -o ME536_antigravity_skills.zip -d /tmp/me536_skills && bash /tmp/me536_skills/install_skills.sh --global

# 2. Yalnızca ME536 çalışma klasörüne kurulum (ör. Google Drive masaüstü veya Desktop/ME536):
unzip -o ME536_antigravity_skills.zip -d /tmp/me536_skills && bash /tmp/me536_skills/install_skills.sh --workspace "$HOME/Desktop/ME536"
```

### Seçenek B — Manuel Kurulum

1. ZIP dosyasını açın.
2. İçindeki `.agents/skills/` altındaki 5 klasörü doğrudan projenizin `.agents/skills/` klasörüne veya `~/.gemini/config/skills/` altına kopyalayın.
3. Antigravity'de `/me536-` yazarak skilleri manuel çağırabilir veya doğal dilde sorup otomatik tetiklenmesini sağlayabilirsiniz.

---

## Colab'de `me536_toolkit.py` Bağlama Hücresi

```python
from google.colab import drive
import sys

drive.mount('/content/drive')
sys.path.insert(0, '/content/drive/MyDrive/ME536')

from me536_toolkit import *
kart()  # Tüm hazır fonksiyonların çağrı kartını yazdırır
```


<!-- badges: start -->
![Language: nl-BE](https://img.shields.io/badge/language-nl--BE-c04384)
[![CC BY 4.0](https://img.shields.io/badge/License-CC_BY_4.0-brightgreen)](https://raw.githubusercontent.com/inbo/citeme/refs/heads/main/inst/licenses/cc_by_4_0.md)
![version: 0.0.0](https://img.shields.io/badge/version-0.0.0-c04384)
[![Project Status: WIP](https://www.repostatus.org/badges/latest/wip.svg)](https://www.repostatus.org/#wip)
<!-- badges: end -->

# Oppervlakte-afhankelijke drempelwaardes voor sleutelsoorten in de LSVI

[Langeraert, Ward![ORCID logo](https://info.orcid.org/wp-content/uploads/2019/11/orcid_16x16.png)](https://orcid.org/0000-0002-5900-8109)[^aut] [^cre][^INBO];
[Van Calster, Hans![ORCID logo](https://info.orcid.org/wp-content/uploads/2019/11/orcid_16x16.png)](https://orcid.org/0000-0001-8595-8426)[^aut] [^INBO];
[Westra, Toon![ORCID logo](https://info.orcid.org/wp-content/uploads/2019/11/orcid_16x16.png)](https://orcid.org/0000-0003-2478-9459)[^aut] [^INBO];
[Instituut voor Natuur- en Bosonderzoek (INBO)](mailto:info%40inbo.be)[^cph] [^fnd] [^pbl]

[^aut]: author
[^cph]: copyright holder
[^cre]: contact person
[^fnd]: funder
[^INBO]: Instituut voor Natuur- en Bosonderzoek (INBO)
[^pbl]: publisher

**keywords**:  LSVI; sleutelsoorten; species-area relatie; habitatmonitoring

<!-- community: inbo -->

<!-- description: start -->
Methodologische verkenning en reproduceerbare workflow voor het bepalen van oppervlakte-afhankelijke drempelwaardes voor sleutelsoorten in de LSVI.
<!-- description: end -->

## Achtergrond

Binnen de Lokale Staat van Instandhouding ([LSVI](https://github.com/inbo/LSVI)) wordt de kwaliteit van Natura 2000-habitats op proefvlakniveau beoordeeld aan de hand van indicatoren en referentiewaardes.
Voor het aantal sleutelsoorten zijn deze referentiewaardes niet gestandaardiseerd voor proefvlakgrootte, terwijl het waargenomen aantal soorten toeneemt met de oppervlakte.
Wanneer ongewijzigde drempelwaardes worden toegepast op kleinere standaardproefvlakken (zoals 9 m² voor graslanden of 256 m² voor bossen), worden goed ontwikkelde locaties mogelijk onterecht als ongunstig beoordeeld.

## Doelstellingen

Voortbouwend op de verkennende implementatie rond *species–area* relaties in [inbo/LSVI#238](https://github.com/inbo/LSVI/pull/238) dient deze repository voor een methodologische verkenning van hoe oppervlakte-afhankelijke drempelwaardes betrouwbaar en ecologisch onderbouwd gebruikt kunnen worden.
Bovendien beogen we het opzetten van een transparante en reproduceerbare workflow waarbij we de implementatie in het [LSVI](https://github.com/inbo/LSVI) package uittesten.

## Data plaatsen

De ruwe invoerbestanden en het aangeleverde `brms`-modelobject worden niet meegeversioneerd in Git (zie `.gitignore`), maar lokaal opgeslagen in de map `data/` volgens onderstaande structuur:

```text
data/
├── brms/
│   └── kwantregr_resultaten_6510_hu.rds   # Gefitte brms-kwantielregressie (6510_hu)
└── grassland_marsh/
    └── input/
        ├── data_habitat_gr_bm.*           # git2rdata-bestanden (.tsv / .yml)
        ├── data_soorten_kenm_gr_bm.*
        └── data_voorwaarden_gr_bm.*
```

## Script uitvoeren

1. **Open het project in RStudio:** dubbelklik op `lsvi-species-area.Rproj` zodat het werkdirectory (`here::here()`) correct ingesteld staat op de hoofdmap van de repository.
2. **Controleer vereiste packages:** zorg ervoor dat de gebruikte packages geïnstalleerd zijn (`tidyverse`, `knitr`, `LSVI`, `git2rdata`, `brms`, `posterior`, `INBOtheme`, `conflicted`, `here`).
3. **Render het Quarto-document:** open het `.qmd`-bestand in de map `source/` en klik in RStudio op `Render`, of voer het volgende uit in de terminal vanuit de hoofdmap van het project:

```bash
quarto render source/verkenning_lsvi_6510_hu.qmd
```

## Structuur van de repository

```text
├── .github/                  # GitHub Actions workflows en templates
├── inst/                     # Checklist dictionary
├── data/                     # Ruwe en verwerkte datasets
├── output/                   # Gefitte modelobjecten, figuren en overzichtstabellen
├── source/                   # R- en Quarto-scripts voor data exploratie, analyse en rapportage
├── .gitignore                # Bestanden en mappen genegeerd door Git
├── checklist.yml             # Configuratie voor inbo/checklist controles
├── CITATION.cff              # Citatie-informatie voor deze repository
├── LICENSE.md                # Licentievoorwaarden (CC BY 4.0)
├── lsvi-species-area.Rproj   # RStudio-projectbestand
├── organisation.yml          # INBO-organisatiemetadata
└── README.md                 # Overzicht en documentatie van het project
```

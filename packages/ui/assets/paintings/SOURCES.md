# Ninh Bình paintings: sources (AUTH4, ADR-0114)
Each painting is made from a photo on Wikimedia Commons by `packages/ui/test/paint_photos_test.dart`: it is cropped, run through an oil-paint filter with soft ink edges and a paper grain, and saved as a JPEG at quality 82, 960 × 540. **The photos were changed**; the paintings are derivative works under the same licences. The credits are shown in the app under Settings > Open-source licenses (`paintingCredits` in `lib/src/paintings.dart`).

| Painting | Generator name | Commons file | Author | Licence |
|---|---|---|---|---|
| `trang_an.jpg` | `ta1.jpg` | [Trang An Landscape Complex, Ninh Binh Province, Vietnam, 20240202 1433 5283.jpg](https://commons.wikimedia.org/wiki/File:Trang_An_Landscape_Complex,_Ninh_Binh_Province,_Vietnam,_20240202_1433_5283.jpg) | Jakub Hałun | [CC BY 4.0](https://creativecommons.org/licenses/by/4.0/) |
| `tam_coc.jpg` | `tc4.jpg` | [Tam Coc by Tuan Mai "007" (8888350545).jpg](https://commons.wikimedia.org/wiki/File:Tam_Coc_by_Tuan_Mai_%22007%22_(8888350545).jpg) | Tuấn Mai | [CC BY 2.0](https://creativecommons.org/licenses/by/2.0/) |
| `bai_dinh.jpg` | `bd1.jpg` | [Bai Dinh Pagoda (36519413585).jpg](https://commons.wikimedia.org/wiki/File:Bai_Dinh_Pagoda_(36519413585).jpg) | Felix Nagel | [CC BY 2.0](https://creativecommons.org/licenses/by/2.0/) |
| `hoa_lu.jpg` | `hl1.jpg` | [Ninh Binh - NinhBinh1659.jpg](https://commons.wikimedia.org/wiki/File:Ninh_Binh_-_NinhBinh1659.jpg) | lumoplank | [CC0 1.0](https://creativecommons.org/publicdomain/zero/1.0/) |

To regenerate, download the 1280-pixel-wide copy of each file (Commons "Other resolutions") under its generator name into one folder, run the test with `--dart-define=LIFEFLOW_PHOTOS=<folder>`, and convert `<folder>/out/*.png` to JPEG at quality 82.

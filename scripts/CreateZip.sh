#!/usr/bin/env bash
set -e

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
VERSION="x.x.x"
ZIP_NAME="EnchantmentDescriptionsButPersian-v$VERSION.zip"

TMP_DIR="$(mktemp -d)"
trap 'rm -rf "$TMP_DIR"' EXIT

cp -r "$ROOT_DIR"/{assets,pack.mcmeta,pack.png,LICENSE,README.md} "$TMP_DIR/"

LANG_DIR="$TMP_DIR/assets/enchdesc/lang"
LANGS=(
  af_za ar_sa ast_es az_az ba_ru bar be_by bg_bg br_fr brb bs_ba
  ca_es cs_cz cy_gb da_dk de_at de_ch de_de el_gr
  en_au en_ca en_gb en_nz en_pt en_ud en_us enp enws eo_uy
  es_ar es_cl es_ec es_es es_mx es_uy es_ve esan
  et_ee eu_es fi_fi fil_ph fo_fo fr_ca fr_fr fra_de fur_it fy_nl
  ga_ie gd_gb gl_es haw_us he_il hi_in hr_hr hu_hu hy_am
  id_id ig_ng io_en is_is isv it_it ja_jp jbo_en
  ka_ge kk_kz kn_in ko_kr ksh kw_gb la_la lb_lu
)

for lang in "${LANGS[@]}"; do
  cp "$LANG_DIR/fa_ir.json" "$LANG_DIR/${lang}.json"
done

cd "$TMP_DIR"
rm -f "$ROOT_DIR/$ZIP_NAME"
zip -r "$ROOT_DIR/$ZIP_NAME" assets pack.mcmeta pack.png LICENSE README.md

echo "Done: $ROOT_DIR/$ZIP_NAME"

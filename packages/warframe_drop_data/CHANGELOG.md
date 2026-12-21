## 0.1.12+6

 - **FIX**(warframe_drop_data): update for `html` changes. ([82148767](https://github.com/SlayerOrnstein/wfcd_dart/commit/8214876737bde995238bf6d00943df4142b5421d))

## 0.1.11+5

 - **FEAT**(warframe_drop_data): add the ability to slim down drops into one class. ([92d68f35](https://github.com/SlayerOrnstein/wfcd_dart/commit/92d68f35715cc708673e9e66f3be768b5cf01224))

## 0.1.10+4

 - **FIX**(worldstate_models): tidy up models. ([0a0eed48](https://github.com/SlayerOrnstein/wfcd_dart/commit/0a0eed4848bcbc02acc9afe23ee55ec489686ca2))

## 0.1.9+3

 - **FIX**: migrate faction data to an enum". ([30ee53ac](https://github.com/SlayerOrnstein/wfcd_dart/commit/30ee53ac78257ad6753a332ae9d5b0b768d9e02b))

## 0.1.8+2

 - **FIX**: migrate faction data to an enum. ([85d50fdc](https://github.com/SlayerOrnstein/wfcd_dart/commit/85d50fdce36227a374ece61e07bbfc7cf5d255e3))

## 0.1.8+1

 - **FIX**(warframe_drop_data): use sealed class for `RegionRewardPool`. ([42ead886](https://github.com/SlayerOrnstein/wfcd_dart/commit/42ead886a52ec43a5470506ea4fd60cc4edb5645))

## 0.1.8

 - **FEAT**: (worldstate_drop_data): add dynamic locaton rewards. ([c6e6b798](https://github.com/SlayerOrnstein/wfcd_dart/commit/c6e6b7985d74486cebe0a96908a104dacb615eb4))

## 0.1.7

 - **FEAT**(worldstate_models): fissures now include thier node mission rewards. ([9e8228f0](https://github.com/SlayerOrnstein/wfcd_dart/commit/9e8228f06fd19a0a4522e06ba1a6a269ff806388))

## 0.1.6

 - **FEAT**(warframe_drop_data): add more parsed data. ([2fe3ad94](https://github.com/SlayerOrnstein/wfcd_dart/commit/2fe3ad946fd6603de80905130b80de2208529036))

## 0.1.5+1

 - **FIX**: run `build_runner` accross all projects. ([f755e6ba](https://github.com/SlayerOrnstein/wfcd_dart/commit/f755e6ba3aa6a7701c77f7b46c85306db32331ac))

## 0.1.5

 - **FEAT**(drops): expose `fromMap` in data models. ([f79b23f8](https://github.com/SlayerOrnstein/wfcd_dart/commit/f79b23f8f5b83958d03de1004e6959c0e27455ad))

## 0.1.4

 - **FEAT**(drops): add ability to parse mission rewards. ([d22777a4](https://github.com/SlayerOrnstein/wfcd_dart/commit/d22777a4593f5704552ca56fac2d699912116dff))

## 0.1.3+1

 - **FIX**(drop_data): `fetchWarframeDropData` should now (hopefully) be more isolate safe. ([83672a16](https://github.com/SlayerOrnstein/wfcd_dart/commit/83672a16614e9b390dd62b6706773bacf0438e5c))

## 0.1.3

 - **FEAT**(warframe_drop_data): exposes `DropDataMapper.fromMap` in `DropData`. ([5ab0ad5b](https://github.com/SlayerOrnstein/wfcd_dart/commit/5ab0ad5b3ef89fbda3078ba73783a07525208039))

## 0.1.2

 - **FEAT**(warframe_drop_data): exposes `DropDataMapper.fromMap` in `DropData`. ([5ab0ad5b](https://github.com/SlayerOrnstein/wfcd_dart/commit/5ab0ad5b3ef89fbda3078ba73783a07525208039))

## 0.1.1

 - **PERF**: isolate parsing for html doc. ([43f8a84e](https://github.com/SlayerOrnstein/wfcd_dart/commit/43f8a84e38153401d186ff5e6c5e6a0cffcedf89))
 - **FIX**: pass syndicate reward string instead of a `List<String>`. ([2fbb93a0](https://github.com/SlayerOrnstein/wfcd_dart/commit/2fbb93a0ec0dc1c626944af1a1135921b0429f18))
 - **FIX**: match Syndicates id enum to the actual syndicate name to avoid confusion. ([23387717](https://github.com/SlayerOrnstein/wfcd_dart/commit/23387717adc051c0524f7be12c62cfea4768371e))
 - **FEAT**: split fetching  the drop data into it's own function. ([bdadc9e3](https://github.com/SlayerOrnstein/wfcd_dart/commit/bdadc9e381f408d1dd1cb0afbd528054fc0c02b2))


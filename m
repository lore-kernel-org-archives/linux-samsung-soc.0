Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798273744;
	b=17lPMOzyzMCkQPxJekBy/R9lTHgjH9hFb1+dJnH7oFUwMpqpx8MLY5eMikyNk8384oFn
	 ngK3ZXdwJ5/gloPPO2NHuNnzeYsQ7NjDXSL3P32qByEAvsFCnGTrMVEdxLB1gf/DBcf3n
	 iiR9NlS0ubC3VLzRmJZIw/GymX92J30DlcOIDxLIkBN9syc2on/UZhs8SVok8w3MDIT1r
	 wGe0TUW6WSUCc0CU6zI8UlrjCVvmv5oHghQFr23w0DR7yih5k3dH2b6AHzWxe42TpFBEB
	 joyMfP1i79e7hVp+c0zPaaSDKWwDOP/igMkX3JZl/9MITaAo43GMWQtWCF1nyi/VmWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798273744;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=sklMBHb98fbrD8GSqJrkanztz78bLTFrzud9cqMFVl8=;
	b=Q+/gdHm9vyucaHq0xOX1GEumGRhtrrPALcwgZYdd87PtLzAFO5jA+tjUjHU9Ggf67k35
	 5Zcsp1YBDRJDNYwb2vDLQh3t3dHTVamCc7jRwmv62np3FR9VtZjcMT3IzeC/RcN/wXzIR
	 ipR7RgP1wk1NO5EKqTeYXZfwQxdJhuMiSArZzsanPlIAN/wu27P1tTyC6q3v1eUVrFLSD
	 jRjrS8vv9PoLdkWEr7pvfbuid7n3EKxktxjApWyohnd8h1fYogMPru6ZoLPe3o4nJUEa1
	 5MupT8HPWEZC3s23p4F8vUA3nRODvr+PRybLLEtVURSSUR/d3JjdPT0hTlMgxs81szg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=KyE0+9yK;
	arc=none smtp.remote-ip=209.85.208.49
Received: from mail-ed1-f49.google.com (mail-ed1-f49.google.com [209.85.208.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CF15606A31F
	for <linux-samsung-soc@vger.kernel.org>; Sat, 26 Dec 2026 08:29:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CF15606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=KyE0+9yK
Received: by mail-ed1-f49.google.com with SMTP id 4fb4d7f45d1cf-6d6133ee1c4so2149165a12.3
        for <linux-samsung-soc@vger.kernel.org>; Sat, 26 Dec 2026 00:29:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798273742; x=1798878542; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=sklMBHb98fbrD8GSqJrkanztz78bLTFrzud9cqMFVl8=;
        b=KyE0+9yKatmuLH2fIyJ6dgmCriU8MIawVyGr+LVQ7nb/F+r5LbBdL8JotVSTIObjJj
         5Rcj5jJ5iNXNKgZtze8lOklBQAl+rbjpz2KVRhg7h7yCkJ2kt4pYj6KYURyl7qNCCJb4
         82Jvm3wNaPK8Aes3NEGHzshCjUEkbDrCveqlWH4rLtulJFrAiAWtW0cJIGjw7mWHTbpf
         WxwzIfKSkHXrWowLfX3wa84pfbKHP06+4zjQg5SsKyw1bDjWB4sZsfRHAw1jYIFd3kTm
         YFU6X8K+KQQs4rT1Bba+wY8O5HSkyDUegPaZzM+AfwBMcvdJlf9zlEDwRSUTTuzn9J6t
         2Alg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273742; x=1798878542;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=sklMBHb98fbrD8GSqJrkanztz78bLTFrzud9cqMFVl8=;
        b=0pZsngHomfS0QCl5ZKcxl5RMcm5qLTD9n7dp/5kPcGkObo46OPS+3lwlaO4nZCtsQC
         pcPF9RyC4cOO2wP+snLV4Y6BvkMKhCqvwvCwHqBPSeMEJFB4SBBokVhtTpuu12nOKI3K
         tqpNpaZqfq2HLwyZ0CiZGZ9EUhHDtkLeqj+x81UhsceOCVqCLN/59201Rq3XTZrg9QVf
         Tfbs/yr+qGTidFf+CUFVtCctM6TUv7tds4twpnoa7TQku7M8kP4Jur9t2eUlwFRpfake
         qxqVEeT7SngMsnkmzFdxszh9yeL16QjYBJeYnueTEfY2qV/HJvkh1RMH23bq3AKc5Rfh
         f/Bg==
X-Forwarded-Encrypted: i=1; AL+hErHe7P/Pje0/ooO4fR94TSYV2NXxlLAR2kYDuIDOYnVMkJOZInv5AEIcWQ3SNRbjOtWOdXDLb8T+/xGmrl5DAWmngA==@vger.kernel.org
X-Gm-Message-State: AB4q+uHahNFyokWguVAGjaqb0IZVB+T3LFsGPQW3aNt9fhDjczGmVIAW
	qxHpmZZgA/ncf3tYFdp1EDulekWj2cY4etTTmAF65EJKCHe76wqH/Wf8nUiNSRoPKpQ=
X-Gm-Gg: AZFdTZeBSmDE9C3i/xs6OL138/X5p66NEhl4uHKKzJm2rsaDYpvMUK46dfhNUL7iBxK
	IrlAi4ee3mAW+RYI8Scp0x2t+10TH2w5kDY4rB9DJk+2owBrEcMNFkyELoSVcztbGVz69+9SSxN
	gJ3CLs66qAoBpm/RZfjiY9AoEBer2d6AY6awmWoFpZZbRmwHBXfQqOyUHjEA1sguUXwQkRX43j3
	/3b9If2fBOLAiAjDGuCe9F0fwT14asmrKYmh/4GE0BIotx5M69v61RrRjbHvd3F2jJy0WsKDcPH
	ndyptJQeLgE0xCT9z0z8A/8vagv9Xg3Rj22DoT2DPu9v1jD/ECYpld7BzwUzNNm+CMc816U6F4U
	WfMOY37zOqQTFiPBK0OkZ0Vmy/4k3kQCZvQb0PTyRxYCYon0lWPfPEy1K0TFIDwM0k6+7YWG0Ce
	uaeIDffPRY6fPFnVkLxnybdeEhep67yp6b7MPSo3Pyp5ENcn6bqiW17/liY1HlfWxuSK0gDXoyo
	wKvXXYayB6sP02wjyVGX8CXaJK3T+LPCFBENqhf+vfXBysAq3pweRsDkaxt6xEgspbNGmoITYdY
	OVFMdisx2NG5fkmVLWdC6FL891VAjywvwTqRzt6ppDE2AWZo8uJuLZvMuFsd3pXB0ERkq2WQfgu
	MWL51aPYe94DmEkUgyyETuHRrRN/MmimOT+Craj8=
X-Received: by 2002:a05:6402:1950:b0:6d1:206b:63b3 with SMTP id 4fb4d7f45d1cf-6d2fef25ed4mr7932464a12.14.1798273741871;
        Sat, 26 Dec 2026 00:29:01 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d3d4ab5458sm3656519a12.28.2026.12.26.00.29.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:29:01 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Subject: [PATCH v9 0/9] pmdomain: samsung: add support for Google GS101
Date: Sat, 26 Dec 2026 08:28:53 +0000
Message-Id: <20261226-gs101-pd-v9-0-82aed26e3e52@linaro.org>
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAMV6L2sC/2XPy2rDMBAF0F8JWtdlRq+xsup/lC70siModpCLa
 Qn+904CwQreCK7QueLexJJryYs4n26i5rUsZZ44uLeTiBc/jbkribOQIA0CYDcuyOc1dUmn6Cg
 R+F4Lfn6teSi/j6rPL86XsvzM9e/RvOL99lli95IVO+gGiAEiYPYUPr7L5Ov8PtdR3FtW2UrXS
 MlSDdrbFKQflDtI1Uhs/1QsKSggR8rZTAepn9ICyr6RmmUMmUIyXoOFgzS7lGAaaVjmlLWLKRj
 y9iDtLtWLtCz7GJxRET1JdZDUynYnsQQ1UCRnTfDmIPtGYruzZyk1Gqm0hYCvO7dt+wc2zhCNN
 wIAAA==
X-Change-ID: 20251001-gs101-pd-d4dc97d70a84
To: Ulf Hansson <ulfh@kernel.org>, Krzysztof Kozlowski <krzk@kernel.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Rob Herring <robh@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Liam Girdwood <lgirdwood@gmail.com>, Mark Brown <broonie@kernel.org>
Cc: Marek Szyprowski <m.szyprowski@samsung.com>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Alexey Klimov <alexey.klimov@linaro.org>, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-pm@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>
X-Mailer: b4 0.15.2

Hi,

This series adds support for the power domains on Google GS101.

There are a few differences compared to SoCs already supported by this
driver:
* direct MMIO register access via plain ioremap() / readl() / writel()
  does not necessarily work (on GS101, PMU register writes require Arm
  SMCCC calls). Instead, the regmap created by the PMU driver must be
  used.
* DTZPC: an SMC call needs to be made before and after power domain
  off/on, to inform the EL3 firmware of the request.
* power domains can be fed by a regulator rail and therefore regulator
  control is implemented.

Merge plan:
The SoC-level DT bindings (google,gs101-dtzpc and google,gs101-pmu)
have been split into the companion series "dt-bindings: soc: google:
add GS101 DTZPC and PMU power-domain bindings" [1] for the Samsung SoC
tree, while this series contains only the pmdomain binding and driver
changes. Both series can be merged independently in any order without
an immutable branch. Applying only this series introduces no build or
dt_binding_check warnings and leaves existing GS101 behavior unchanged.
Only the follow-up GS101 DTS update adding the DTZPC and power-domain
nodes depends on both series having landed.

[1] https://lore.kernel.org/r/20261226-b4-gs101-pmu-bindings-v9-0-838d7d490cd5@linaro.org

Tested on Pixel 6 (oriole) with draft GS101 DTZPC and power-domain DTS:
all 21 domains probe, hsi1/hsi2 are marked always-on via EL3 -ENOENT,
16 unused domains power off cleanly, and power-off timeout rollback was
verified on eh and g2d. Runtime domain-supply switching (including
-EPROBE_DEFER on S2MPG10 ldo31m) and unbind/rebind teardown across
powered-on, powered-off, and subdomain domains were also verified on
oriole. Note that the power-on and power-off failure rollback in patch
7 also applies to failure paths on existing exynos4210-pd and
exynos5433-pd domains.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
Changes in v9:
- split SoC bindings (google,gs101-dtzpc, google,gs101-pmu) into a
  separate series for the Samsung SoC tree (Krzysztof)
- rebase onto linux-next (incorporating devm_kzalloc_obj, of_node_put,
  and pm_genpd_remove probe error path fixes)
- update Ulf's email address to ulfh@kernel.org
- collect Peter's Reviewed-by from v7 on patches 1, 3, and 5
- drop Marek's Tested-by on patches 2 and 6/9 and Peter's Reviewed-by
  on patches 2, 6, 7, 8, and 9 due to substantial changes
- split parent-PMU regmap support (patch 6) from the google,gs101-pd
  match entry (patch 9) so google,gs101-pd is only exposed after
  remove, parent regmap, DTZPC SMC, and domain-supply are all in place
- patch 1: clarify samsung,dtzpc in hardware/firmware terms (Krzysztof)
  and split google,gs101-pd into its own example block
- patch 2: fix PTR_ERR(pd->regmap) typo (Krzysztof), avoid reading
  reg_config.reg_stride inside its own initializer, drop silent
  dev_err_ptr_probe() for -ENOMEM, fix unsigned timeout underflow and
  off-by-one, break early on regmap_read() errors, guard resource_size()
  against underflow and clamp max_register against 64-bit truncation,
  include <linux/ioport.h>, and document why
  regmap_read_poll_timeout{,_atomic}() and readx_poll_timeout_atomic()
  are avoided (Marek, Ulf: regmap_read() can sleep on non-fast_io
  regmaps and readx_poll_timeout_atomic() cannot inspect regmap_read()'s
  error return)
- patch 4: new patch implementing a platform driver remove callback so
  unbinding a parent (such as exynos-pmu) tears down runtime PM,
  subdomain links, OF provider, and genpd cleanly
- patch 6: select MFD_SYSCON, validate parent platform device, and check
  resource containment and u32 offset range
- patch 7: read power status before probing DTZPC SMC and before
  EXYNOS_GET_IN_PD_DOWN in exynos_pd_power_off() so powered-off domains
  are not poked or marked ALWAYS_ON, handle SMCCC_RET_NOT_SUPPORTED and
  positive SMC return values, document the 32-bit EL3 errno truncation
  and HWACG DTZPC PCLK handling, verify 32-bit room at smc_offset in
  the DTZPC resource, log unexpected probe SMC errors, split power-on
  and power-off paths around exynos_pd_set_power(), and restore
  hardware state before EL3 rollback on failure (including failure
  paths on existing exynos4210-pd and exynos5433-pd domains)
- patch 8: parse the DTZPC resource before enabling domain-supply and
  enable domain-supply before the probe SMC when the domain is already
  on at boot to balance regulator enable/disable, still drop an active
  supply vote when exynos_pd_power_off() finds hardware already off,
  keep supply enabled if power-on rollback fails to restore off, power
  off non-always-on domains before releasing their supply on remove,
  and log regulator enable/disable errors
- patch 9: wire up gs101_cfg and the google,gs101-pd match entry once
  all prerequisite infrastructure is in place
- Link to v8: https://lore.kernel.org/r/20260318-gs101-pd-v8-0-241523460b10@linaro.org

Changes in v8:
- correct use of ranges (patches 4 && 7) (Rob)
- add missing \n in some of the new log messages (patches 5 && 10)
- Link to v7: https://lore.kernel.org/r/20260306-gs101-pd-v7-0-03f7c7965ba5@linaro.org

Changes in v7:
- really be consistent with quoting (Krzysztof, patch 4)
- drop invalid tested-by tag (Krzysztof, patch 3 & 4)
- Link to v6: https://lore.kernel.org/r/20260305-gs101-pd-v6-0-8cb953c1a723@linaro.org

Changes in v6:
- collect tags
- patch 4: update commit message footer to clarify that while
  old/existing DT are now incomplete, they'll be updated once binding
  is accepted.
- Link to v5: https://lore.kernel.org/r/20260205-gs101-pd-v5-0-ede49cdb57a6@linaro.org

Changes in v5:
- add domain-supply to binding (patch 2)
- Link to v4: https://lore.kernel.org/r/20260128-gs101-pd-v4-0-cbe7bd5a4060@linaro.org

Changes in v4:
- drop unneeded or already merged patches
- drop patch "pmdomain: samsung: convert to regmap_read_poll_timeout()"
  as Marek reported issues on some platforms
- rebase
- DTZPC related changes
- Link to v3: https://lore.kernel.org/r/20251016-gs101-pd-v3-0-7b30797396e7@linaro.org

Changes in v3:
- use additionalProperties, not unevaluatedProperties in patch 2
- fix path in $id in patch 2 (Rob)
- drop comment around 'select' in patch 2 (Rob)
- collect tags
- Link to v2: https://lore.kernel.org/r/20251009-gs101-pd-v2-0-3f4a6db2af39@linaro.org

Changes in v2:
- Krzysztof:
  - move google,gs101-pmu binding into separate file
  - mark devm_kstrdup_const() patch as fix
  - use bool for need_early_sync_state
  - merge patches 8 and 10 from v1 series into one patch
- collect tags
- Link to v1: https://lore.kernel.org/r/20251006-gs101-pd-v1-0-f0cb0c01ea7b@linaro.org

---
André Draszik (9):
      dt-bindings: power: samsung: add google,gs101-pd
      pmdomain: samsung: convert to using regmap
      pmdomain: samsung: don't hard-code offset for registers to 0 and 4
      pmdomain: samsung: implement remove callback
      pmdomain: samsung: use dev_err() instead of pr_err()
      pmdomain: samsung: allow obtaining regmap from parent PMU
      pmdomain: samsung: implement SMC to save / restore TZ config
      pmdomain: samsung: implement domain-supply regulator
      pmdomain: samsung: add support for google,gs101-pd

 .../devicetree/bindings/power/pd-samsung.yaml      |  37 +-
 drivers/pmdomain/samsung/Kconfig                   |   2 +
 drivers/pmdomain/samsung/exynos-pm-domains.c       | 469 +++++++++++++++++++--
 3 files changed, 468 insertions(+), 40 deletions(-)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20251001-gs101-pd-d4dc97d70a84

Best regards,
--  
André Draszik <andre.draszik@linaro.org>


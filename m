Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798273522;
	b=3EuIFoTpICjLfH2pirWyG4cG3GMZa1znCtN66qMS3QTpcQ3ftqEwkTEXbWS7zZxJNy/P
	 3Uz858fAF5jxpORBG+C0kFVqmBjvCZUfK4v+vwuSfyLRtLQCC2JRtBZQiIJLuZNMFKq4U
	 MyQiBVavDjUONR/Rqt3zRi4sj9IBVzQFp2iRdYXSVavx0Ybb1tOa5kRMT6nl1psYMkwUv
	 F+iKQypPswCy7Y2WzQ/r+UtxGnli9770WCJwhW50Ev+EuIsYC2h4KEO5Z28MWO+Y98gNM
	 QImjYVyiCqPW+Y0y6BPnHNNgnidzTIAqyRVu0CbvL8iYujQkUAK3tfn7Znsou3yRNXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798273522;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer;
	bh=CZV0zyJfgRJUqAcW85TQUZSrknu4mSgwblcAP9IedmQ=;
	b=vmjF0rgIPPvlciV56thCRwRzLhjEZZZSQsq/ymi3FbQ67kacP/78DgEg+zvOGYlPGaK6
	 yTJqw3gMs+acVa2yOliDlx/97iSwu2qXWl2K3flIC9Hf0rRt2I44W/1uGwna3tkH8N17/
	 j+O3O3aamT/Fcpn1igyH4BsRJC6XyumceItqXt7nfHJcEKWqssMV5HXNgDvTMl5JCVaWo
	 Q83RBBAnKeARYSLljQ2df8FozVC059bWfNxvRu6jaoE8LH7DpvI+TrSajS6uGGEocwcLz
	 dgtQ+rTc9mtb4g3CxxdqMDh2yPwgoctnJpunCen9okJfKReHIuxCglsJDWM0guhDuKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=WNUmkRcj;
	arc=none smtp.remote-ip=209.85.208.53
Received: from mail-ed1-f53.google.com (mail-ed1-f53.google.com [209.85.208.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 92DCF606A31A
	for <linux-samsung-soc@vger.kernel.org>; Sat, 26 Dec 2026 08:25:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 92DCF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=WNUmkRcj
Received: by mail-ed1-f53.google.com with SMTP id 4fb4d7f45d1cf-6d695597f12so1595998a12.2
        for <linux-samsung-soc@vger.kernel.org>; Sat, 26 Dec 2026 00:25:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798273520; x=1798878320; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=CZV0zyJfgRJUqAcW85TQUZSrknu4mSgwblcAP9IedmQ=;
        b=WNUmkRcjzDoKALYp+8bjf4Svoar6Gp2ja/qTHTkzygQsn5Wj6Vkj7FZIG9hnBgY32j
         PxeIg6MaaLUYVmciLTuGaR74k6veYC1ev3DmmJdEYkp1OH866M7ULSn15lQ0xG45okNq
         G1dzBazhdry01gz5AfxKYQv1PLcvxT1qUYDdZIxzt1rA8C4wXphbss2PN5TzwtH/IUjT
         gvVSUK8mcxdV9yLY16nTGTVoplCwUf4cviWDpvs06g+mKo/PaAUD3s0FiHkYpa3YT4XQ
         wL9fyn1OLHggkjZ2IdI4LQCuyck8zgxAwYDqunhZ9knqu3nFIeMzU+ortgx3CmOX/VHo
         UMhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273520; x=1798878320;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=CZV0zyJfgRJUqAcW85TQUZSrknu4mSgwblcAP9IedmQ=;
        b=VtGEAehZSOMZnbmxsW0RYBZCzcCI6GpccjDNPcLdVfgCcBLsPef/dqaXjFtLS0zewi
         Jy2ZGjXLpctxX85CKh1MOOhLs/4t2n6FF1wtmc17+Ahkku03rGaz8/z4QSN24+jBK+1a
         0ycKp9QFu0GjUhVZ+s6CkEtTcJGPCNLKVsfq9d21cY2Q/dDCes0jeL/RLCxJOgA1IVf6
         THU6hVOgDUNxvSZee7sAW53TbAEh5TSBjAKLBzvCc+IlYGNoRFyvzM4iaudjyYe4dgSG
         WMzz24pZST44HIPVR3J4BGzgCy+hmZQmyLkXAuI9BF0dR+q+rLkMJzoG+neW1g7aPYSJ
         L/yQ==
X-Forwarded-Encrypted: i=1; AL+hErHzqH93szBhevtyn+XvQGOkPz2MsamIM5r1dZXPKbkiIHaDISuwF00UCWsvbeKSocWWDn+nqvJf1r/77kYpR1Dzuw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFQcqMdQq3KyL+Bpo7tS1FpsmGBgJNS6/9DLeYGOAUce+zTx25y
	J81zY1DfSGg53XnC2KnsqWe5M2jJeaEBcnZEwrGwTsWWfgWzUWTKNeXquRq+fi+5HIY=
X-Gm-Gg: AZFdTZd/t2ZYkHfjBNwS6+ed/m9G4vm5ZIHbmjZ/ZduxsOWPgxEIZiS2P1WhijALDtV
	xoj5WPMfFdd88Qw85tzgauCwO2Y7Oc/ic0iJKiJEl5WFaYAoiTl1dRWZM+XtxyyT9TFXqDrvaER
	9nUoi157wiZh+CxJvv5fJAJV+3FWrlJqeSnrtSHenauF1VQaBQFAsuOgyYFC0Wt5URWKFtx7D8F
	/kw6y1IXL3RM5pvGfsLHsd+s7Ir0U3BqmJ3Pz0WBaG1ruM4LL6FCbwxRKyDGa9sWHmZluMhktL2
	FpMseKO1ee1uL/8XPicdXz3oG2lJI7ZcUmx22oCKEwWICRzw4ogtTxeVVsyaxMZiaw8twNsONtF
	D4HRbssnTXCsyuJijJEDocLueWzaD3raHbqtr0g3Mu5+aka+ZrC1f/4RWKBGgUl6SOj/I59L2uU
	g8GFkhmfx7MpCVPj8pCzacXGiTRWjv45PTnM/nB37wBkgRAZEtEBQZD039HgS3SPxjPhSRdI4Ua
	bSaSnx5stENidwB3mYHUtYq8Q7KvCb6fA23ViVT21sbXAOw0H9lFxikl77R/9MSERd29O2NEsLt
	ix4OtOws4q3uhJMxJF2Em1zdPs47NQs1pmRgE62OAaXhMus7iG4PeEMk9dE17bxvS6DcFlaXzq/
	NjQRvI6eV9JC1wRyW14TGFQOfv8VELXXH2ygoaj0=
X-Received: by 2002:a17:907:72d6:b0:c55:92bb:2368 with SMTP id a640c23a62f3a-c59ea5e3040mr895327466b.1.1798273520040;
        Sat, 26 Dec 2026 00:25:20 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65ddd0sm579293966b.71.2026.12.26.00.25.18
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:25:19 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Subject: [PATCH v9 0/3] dt-bindings: soc: google: add GS101 DTZPC and PMU
 power-domain bindings
Date: Sat, 26 Dec 2026 08:25:09 +0000
Message-Id: <20261226-b4-gs101-pmu-bindings-v9-0-838d7d490cd5@linaro.org>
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
X-B4-Tracking: v=1; b=H4sIAOV5L2sC/2XPy2rDMBAF0F8JWldlRm9l1f8oXehlR6W1g5SYl
 pB/r5wSouDlhTn3MhdSU8mpkv3uQkpacs3z1IJ92ZFwcNOYaI4tEwZMIWOcekHHioD0+H2mPk8
 xT2OllhtrpEkmgiHNHksa8s+t9/3jP9ez/0zhtJatF4dcT3P5vQ0vuN6tGxIB1H0g0gUp0AGCh
 wCYnPZvX3lyZX6dy0jW3oX10naSNckH4VT0zA3cbiTvJPabvEntOWiruVVJb6S4SwXITCdFk8E
 n7aN0AhRspHxIBrKTsskUk7Aheqmd2kj1kPxJqiZN8FbygE4zvpG6l/2fuknggw7aKumd3EjTS
 ez/NE0ygZJxocDj85/X6/UP1YyqOlYCAAA=
X-Change-ID: 20261223-b4-gs101-pmu-bindings-9389858e8d08
To: Krzysztof Kozlowski <krzk@kernel.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Rob Herring <robh@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>
Cc: Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Alexey Klimov <alexey.klimov@linaro.org>, Ulf Hansson <ulfh@kernel.org>, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.15.2

Hi,

This series prepares the Google GS101 SoC DT bindings for power domain
support:
* add the Distributed TrustZone Protection Control (google,gs101-dtzpc)
  binding,
* split google,gs101-pmu out of samsung/exynos-pmu.yaml into its own
  binding file, and
* allow power-domain@ child nodes under google,gs101-pmu.

Dual-licensing request (patch 2):
Patch 2 splits google,gs101-pmu out of GPL-2.0 exynos-pmu.yaml into a
new google,gs101-pmu.yaml licensed under (GPL-2.0-only OR BSD-2-Clause)
per DT binding guidelines. Krzysztof Kozlowski and Peter Griffin, please
provide your Acked-by for dual-licensing the copied and moved lines
(reboot-mode, syscon-poweroff, syscon-reboot,
google,pmu-intr-gen-syscon, the reboot-mode pattern, and
unevaluatedProperties).

Merge plan:
These patches were previously part of the v8 pmdomain series [1] and
have been split out here for the Samsung SoC tree alongside the
companion series "pmdomain: samsung: add support for Google GS101" for
the pmdomain tree. Both series can be merged independently in any order
without an immutable branch. Applying only this series introduces no
build, dt_binding_check, or dtbs_check warnings and leaves existing
GS101 behavior unchanged. Only the follow-up GS101 DTS update adding
the DTZPC and power-domain nodes depends on both series having landed.

Link: https://lore.kernel.org/r/20260318-gs101-pd-v8-0-241523460b10@linaro.org [1]

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
Changes in v9:
- split out from the pmdomain series (Krzysztof)
- patch 1: fix TruztZone typo and trailing period in title (Sashiko),
  update SPDX identifier, order reg before clocks, use 4-space example
  indent without unused label, and collect Peter's v7 Reviewed-by
- patch 2: carry over upstream exynos-pmu.yaml updates, drop redundant
  "binding" from subject, list omitted properties in commit message and
  add syscon-poweroff/syscon-reboot to example (Krzysztof), add trailing
  '#' to syscon-reboot-mode $ref, and collect Peter's v7 Reviewed-by
- patch 3: require #address-cells, #size-cells, and ranges only when
  power-domain@ children exist (Krzysztof, Sashiko), require compatible
  on power-domain@ children, order ranges before #address-cells and
  #size-cells, fix self-referential samsung,dtzpc phandle (Sashiko), and
  drop Rob's v8 Reviewed-by and Peter's v7 Reviewed-by due to schema
  rework
- Link to v8: https://lore.kernel.org/r/20260318-gs101-pd-v8-0-241523460b10@linaro.org

Changes in v8:
- correct use of ranges in google,gs101-pmu (Rob)
- Link to v7: https://lore.kernel.org/r/20260306-gs101-pd-v7-0-03f7c7965ba5@linaro.org

Changes in v7:
- really be consistent with quoting in google,gs101-pmu (Krzysztof)
- drop invalid tested-by tag on google,gs101-pmu patches (Krzysztof)
- Link to v6: https://lore.kernel.org/r/20260305-gs101-pd-v6-0-8cb953c1a723@linaro.org

Changes in v6:
- collect tags
- google,gs101-pmu: update commit message footer to clarify that while
  old/existing DT are now incomplete, they'll be updated once binding
  is accepted.
- Link to v5: https://lore.kernel.org/r/20260205-gs101-pd-v5-0-ede49cdb57a6@linaro.org

Changes in v5:
- no changes to these bindings
- Link to v4: https://lore.kernel.org/r/20260128-gs101-pd-v4-0-cbe7bd5a4060@linaro.org

Changes in v4:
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
- move google,gs101-pmu binding into separate file (Krzysztof)
- collect tags
- Link to v1: https://lore.kernel.org/r/20251006-gs101-pd-v1-0-f0cb0c01ea7b@linaro.org

---
André Draszik (3):
      dt-bindings: soc: google: add google,gs101-dtzpc
      dt-bindings: soc: samsung: exynos-pmu: split out google,gs101-pmu
      dt-bindings: soc: google: gs101-pmu: allow power domains as children

 .../bindings/soc/google/google,gs101-dtzpc.yaml    |  42 +++++++
 .../bindings/soc/google/google,gs101-pmu.yaml      | 136 +++++++++++++++++++++
 .../bindings/soc/samsung/exynos-pmu.yaml           |  27 ----
 MAINTAINERS                                        |   2 +
 4 files changed, 180 insertions(+), 27 deletions(-)
---
base-commit: 742bc5bf1c12d4ca86de3d45fc3347781332dd54
change-id: 20261223-b4-gs101-pmu-bindings-9389858e8d08

Best regards,
--  
André Draszik <andre.draszik@linaro.org>


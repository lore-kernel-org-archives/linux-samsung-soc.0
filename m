Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.140
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797654961;
	b=rwcz6LnPE+zbLeND1N9a3ocj4O0u2XRPkZ0hiHD8sTGRnucxdZaYo2fWaK8etFGbgmxr
	 Gnf4XeqscdT72Q3czInVZ7hpnvf21Sei+EjSZJCVW4rEbzWoskWn99b4bHV+UmYzaNSZa
	 u+ilsmWkJiNrP3l2Bu4OH0dUdkyF/rWw+w+yIv/57w7hCtWq7OSStqPKD3HHNT6C2vTdc
	 OMn6JwOI0DSk/BZi0Ye6Y9jHx2vTXnzCynu+fNuA4YMjI3CYhzEb8UoMM2m5sIQTbIc2s
	 7OG0SXfcT/fGJFNhQg0ADwbyuz+6xjslhLrZ8Dt1WoLLvDtkJXplOAB4kWZxswcjHPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797654961;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=eoLTj06RTvhNYwXeIG6ZV5wKo34WeIKJJLFMlM1fxpI=;
	b=O+qUJEiURKWyjj5EQHMkEFjUDLCXYd0GNA9S3hWYGel1SHKZ+Sj1bIdMjD/1QOTrAnAu
	 97qK5OU2K6KVm83wIWiCJkSSW1Ez6Nbh2ECWBuy3kFBHb1spCPblhw3PqmGFZ5oPY/5kZ
	 YXScNfkcM5SJtas/XKTNiBZaIK+iEecRCCMA0d76QuXmQ5zyZZrZeIzy7S08ZjrX8NfxE
	 UbK3lurJa+Ax62RooOcuNtq+knaA1eFaZAZdnFh6uXjRoX8frL+KHmT3uQoUooMkPRbI8
	 on2lmsrfPDdIsuLDz4DN8mZE1OESvVscJuNC7fYWZ7lBKH9uHyMKDzfVjz0JRahjNDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lvkasz.us;
	spf=pass smtp.mailfrom=lvkasz.us;
	dkim=pass header.d=lvkasz.us header.i=@lvkasz.us header.a=rsa-sha256 header.s=fm1 header.b=L50RYvEn;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=SR3KjQ4T;
	arc=none smtp.remote-ip=202.12.124.140
Received: from flow-b5-smtp.messagingengine.com (flow-b5-smtp.messagingengine.com [202.12.124.140])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6306C606A32D
	for <linux-samsung-soc@vger.kernel.org>; Sat, 19 Dec 2026 04:36:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6306C606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=lvkasz.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lvkasz.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lvkasz.us header.i=@lvkasz.us header.a=rsa-sha256 header.s=fm1 header.b=L50RYvEn;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=SR3KjQ4T
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailflow.stl.internal (Postfix) with ESMTP id 8F705130023D
	for <linux-samsung-soc@vger.kernel.org>; Fri, 18 Dec 2026 23:35:59 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Fri, 18 Dec 2026 23:35:59 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lvkasz.us; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:message-id:mime-version:reply-to
	:subject:subject:to:to; s=fm1; t=1797654959; x=1797658559; bh=eo
	LTj06RTvhNYwXeIG6ZV5wKo34WeIKJJLFMlM1fxpI=; b=L50RYvEnqEVq2yBGx9
	5dUhFFJHC/7M5VcHekqMMMyyDuN3xykVIX7xN202jfFVHRcWfJN2TCia1tkSZtsc
	reQ7Xm2HmjxVFvjEGVIDObI36zy07rF5Ac8Z0IaJTwT0rk+cuqVeJAqcuVK5QDUF
	5A7IzKpiTDQXLu/zHtkPv/yVVmdE+JtqGQPCV9tRAmlGStgTL6G4VYOwhiDmZjRl
	B+fFubbzEXX0g4ri10FEec2CknQQuSKECULb9JOMkbdBCKwe6OgXHTnbvSbd+423
	g51Evh93JCkd7s7nfmRFW4BwTgZNtm7BqjbtV/RAntbw0FVBlxTCW2b/K6Sh9WOF
	o78A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm1; t=1797654959; x=1797658559; bh=eoLTj06RTvhNYwXeIG6ZV5wKo34W
	eIKJJLFMlM1fxpI=; b=SR3KjQ4Thp79/+bkpB4f2rhwPXApex7/KX7fSXCvLzqe
	9YGTiNI8v1kZ3pCsvX6jhKKiQRoW2NIMjQ4DPfzdDPoooKfzqhEGvYgDRUMrDGbb
	s/DPyFezO0QPxz/JZ83Dyu53qqSZqY/A14OJTTWj3MIuhxMDRJJew1twlmQjQHVi
	2ugfFG96y1bhMldeLEGDKbPkkPGE04MLWZH1QQ+awSCe3b7WoYLMBhq5SwJNg6tD
	BYFS1Qdk049grOQQYkpgDcAK4LKVssoXshI/yr7gbG0ExN6d0qz2y1a30A+3xlT3
	JmOEifvLbQH85wxxOaGK5gN41n1qVBnN4PZ2vOs+OQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=lvkasz.us a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797654959; d=lvkasz.us;
	mf=PGtlcm5lbEBsdmthc3oudXM+;
	rt=PGxpbnV4LXNhbXN1bmctc29jQHZnZXIua2VybmVsLm9yZz4=;
	s=fm1:rsa-sha256:LoWNvvfA74wSiwELnR2a8c3lNWFO0ny8UkIlVum+OPvP0rJ
	EOMvT1GdohxsaYNwHLo7M+B8TFuivMf3ccbi9VfndHX9AxF1OpQvf7tBZ/LYkqvK
	LToOssuWn0Ep2fZ3FsxXDJV7CCpw3Tv8JwN+m++QxISxxT6IZZ3YHB+YM4CUnGBx
	7tlK5g0gxNkwah0cLwf4eLObAG4ek6obQFT91yw6HqmMjwm94OpgT+JLnTt8iVhl
	WxSb82ce1Ong2orwVIHJQ9pwzLgsUw6X2zcIttXZB/YEUGqzRJdWOa9XEsofMC/r
	dePJ/vNQAsX+n7E8rT+RHw7vJCKzIu5SHQCfSAw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:ogVC1BPJXrvtP6bQXuWs2rdCQ18L4vMQWNmBtgNQvJY=:zaMb8GLBe3dPJnuBI/9yFDC+Gc5wx+A4wL/P6Vx7P9Q=;
X-ME-Sender: <xms:rgkma7dDXJYf0elcMRt2yW3GjJpMU-7Dxpz_Lqt0OqdJXxaL1osE8g>
    <xme:rgkma9m-s0lmSG3_8aEecijGXKBz_HBurnOmFWdV_iu8Zuc84E7BVn3ImSJQ_G28m
    AdRge230MAPPMjLdgjVceaa_LsLbHSlpviGZhDwFLuQueWiwVJuDQj8>
X-ME-Received: <xmr:rgkma4_Jxj_ajmL9d_0kraKRu_95gNC3rm9GC7--R6lDuTZrL--qi0ie98JounwTSwnVdJgKCG2cdwpoU9t4UP2L0oVaIzjG>
X-ME-Proxy-Cause: dmFkZTFbhWcaeQHOLg2LwM0hRwwnt64OyQVeV2/PQ3c4vaRp6mg2ekXgb5ug8pju3+g/TH
    MqcEg7EtO4t55OAb42Y3/aAXeDeGWSS9lKe+3hdShRy11MbnBjj1SOyQf5KsKW8RpGfkiz
    RhsZR2+3QPzPZDnAkLGNpGCaktsUblX8SBjze1YCa4QIbeaECqnervVjDY00WNeDMYxYue
    2S0XKmg0r0wsHyon3uWoBWgBIwciFpSiULK4KyOEY9+T3nLirUeSHEDhpjn58VyAT2I7+n
    R3FmTxG/iZWHj+Pqw2uROaae6gEa+yBv+A2Vyqy3DFCdFU4Dgf2Qw5LSBZQyxs4eolh2c4
    LO/nMQ6NHaUnH3kWN0pUnvsu0r0lLLMkM7kOkjUqPLucyOnpmyOTqnPqRPPcip9zP3yBlF
    LfO5jURLW9IVAW7RvokQ5FQ01kFd9f8DoIQhVzmldXhtwioQURG55iwnEEAVYtb0IYCQ4u
    wFIMd+2ltMzrkB3TPw3X/dAFo7S+6SHx/MvmjGz/il5uywTil1220eXp8BQxUQgeXKlj8G
    LKEa/cYzhTEsEbNgYprqHr1isDQmxD+ONiDWujIIdLLmfMswOSSZRhpK7Si9IRZqd8UViI
    RF+/4PF1uZXqfNNW2A2McfXvJ1cmi+Go3kJyUiWlz+4/wpD7+/xKet5q68Yw
X-ME-Proxy: <xmx:rgkma7Fgwxkt_zYBI5IRsTXjz62wEADzMRkqhCxgA0070x5OTLfhRw>
    <xmx:rgkma0LRAc8tzKsmrHzLjG66R3Tv5OA9mGY4K-P9xR2CTx_gJS_CaQ>
    <xmx:rgkmazmJBgZG70zO7tDCOQG0Z1s3vG5PjWS0r7a_7QV9z9oIOA-mkw>
    <xmx:rgkma1yoyPKTitvil4KCVrGv9xWpfqomgxB8E9EhdbHxdNsKZQ7bow>
    <xmx:rwkmayhEg1OyY9X2NLtJaQQK_1azv9CtSkJE6ddL-wx95uWed3I87r8R>
Feedback-ID: id3904a92:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 18 Dec 2026 23:35:56 -0500 (EST)
From: =?utf-8?q?=C5=81ukasz_Lebiedzi=C5=84ski?= <kernel@lvkasz.us>
Subject: [PATCH v2 0/2] arm64: dts: exynos: add initial support for Samsung
 Galaxy A6
Date: Sat, 19 Dec 2026 05:35:31 +0100
Message-Id: <20261219-a6lte-dts-v2-0-04e02f8673b3@lvkasz.us>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/02NQQ6CMBAAv0L2bE131aKc/IfhgHSVKgHTLY1K+
 LsFY+JxksnMCMLesUCRjeA5OnF9l4BWGdRN1V1ZOZsYSJNBQlSVaQMrG0Qxb4i01bst55D8h+e
 Ley6tU/llGc43rsMcmI3GSej9a5lFnL1fl/66EZVWxlimPdaUH/DYxnsl7/UgUE7T9AFM+v0Kt
 AAAAA==
X-Change-ID: 20261211-a6lte-dts-ee3220d054e7
To: Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Rob Herring <robh@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, Kees Cook <kees@kernel.org>, 
 Tony Luck <tony.luck@intel.com>, 
 "Guilherme G. Piccoli" <gpiccoli@igalia.com>
Cc: linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 =?utf-8?q?=C5=81ukasz_Lebiedzi=C5=84ski?= <kernel@lvkasz.us>
X-Mailer: b4 0.15.2
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797654956; l=2478;
 i=kernel@lvkasz.us; s=20260902; h=from:subject:message-id;
 bh=zaMb8GLBe3dPJnuBI/9yFDC+Gc5wx+A4wL/P6Vx7P9Q=;
 b=tcjtJTS9HWmpUdG3mzzyFbA2qqMtQgTPwbxdgr0JslTNfM7RnfS/bsPCyoJgFGqJeZf/c7uWP
 V0yaXbFLd2CBUY5rkwidVLlec3HmUuEFi9QgwHw/lJB4LLTOYXwfE7p
X-Developer-Key: i=kernel@lvkasz.us; a=ed25519;
 pk=QC8jK7n/1I5DKDJZLvjBgYuzA6b9N27+TADQB8+iFFA=

Add initial devicetree support for the Samsung Galaxy A6, codename
a6lte, based on the Exynos7870 SoC, along with the corresponding
dt-bindings entry.

The description covers the eMMC and SDIO (Wi-Fi) controllers with
their power sequence, the Zinitix touchscreen, GPIO keys, the
regulator based vibrator, Bluetooth, USB peripheral mode and a
ramoops region. The display is handled via a simple-framebuffer set
up by the bootloader, so its panel supplies (ldo29 and ldo30) are
kept always on. Values were cross-checked against the vendor kernel
for the device.

The S2MU005 (charger, fuel gauge and MUIC) is intentionally left out
and will be sent separately once the extcon driver is merged.

Tested on a Samsung Galaxy A6 (SM-A600FN) running v7.4-rc6. eMMC,
display, touchscreen, GPIO keys, vibrator, Bluetooth, Wi-Fi, pstore
and USB gadget were verified on real hardware. dtbs_check is clean.
The SD card slot could not be tested, as no card was available.

Signed-off-by: Łukasz Lebiedziński <kernel@lvkasz.us>
---
Changes in v2:
- Remove unused pinctrl nodes accel_irq, hall_irq, wlan_hostwake and
  wlan_enable (Sashiko AI)
- Use interrupts and interrupt-names "host-wakeup" instead of the
  deprecated host-wakeup-gpios for Bluetooth (Sashiko AI)
- Link to v1: https://patch.msgid.link/20261212-a6lte-dts-v1-0-66de281c2791@lvkasz.us

To: Krzysztof Kozlowski <krzk@kernel.org>
To: Peter Griffin <peter.griffin@linaro.org>
To: Alim Akhtar <alim.akhtar@samsung.com>
To: Rob Herring <robh@kernel.org>
To: Conor Dooley <conor+dt@kernel.org>
To: Krzysztof Kozlowski <krzk+dt@kernel.org>
To: Kees Cook <kees@kernel.org>
To: Tony Luck <tony.luck@intel.com>
To: "Guilherme G. Piccoli" <gpiccoli@igalia.com>
Cc: linux-arm-kernel@lists.infradead.org
Cc: linux-samsung-soc@vger.kernel.org
Cc: devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org

---
Łukasz Lebiedziński (2):
      dt-bindings: arm: samsung: Add compatible for Samsung Galaxy A6
      arm64: dts: exynos: add initial support for Samsung Galaxy A6

 .../bindings/arm/samsung/samsung-boards.yaml       |   1 +
 arch/arm64/boot/dts/exynos/Makefile                |   1 +
 arch/arm64/boot/dts/exynos/exynos7870-a6lte.dts    | 531 +++++++++++++++++++++
 3 files changed, 533 insertions(+)
---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261211-a6lte-dts-ee3220d054e7

Best regards,
--  
Łukasz Lebiedziński <kernel@lvkasz.us>


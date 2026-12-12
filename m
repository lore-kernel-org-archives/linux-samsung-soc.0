Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797053243;
	b=Rpam09hyjOcxLD953bCikQAuPtoUHcYeMBCGoWDAUtxycxM5E6AJy+5cA+67QBPEa4rT
	 Xn4hJoOI/I9QrQKI+smTJ7SkIP2q5fgWDXmWw68FAWq/WeQbEr7VxTJDy3fXsi61NwAtN
	 O6AISVScmQ5+8lX5kiaoGMkondNXVL8oDqMfiabcqZYM9HJ4D1l69Du9IatcQUvsSh7BK
	 7S3bqMykRJoNdK4iEQGWw6F92zngtLFzhl3Wsve8q/SqQuci+hSFzmnSiTykGHfHLLN1c
	 LsGZY9CNlI3wYlkBJMHr8keha3sUo6Nbw7iz9ngC7P5SH/5docC2u3VVncbwel06WXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797053243;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:Subject:Date:Message-Id:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key;
	bh=iLMrD83F1qSaV7hNpNOw/DZsO11OomBd4m2VEtyMULc=;
	b=ARkZlYAfsN+THcBGxnaq6+YToKpTNfuITJMKu9FnBSKpGFQRmJj7/Wzi8ztu0Xzv1IiB
	 3cgwlBVA/5iDhXuGShperes1Hyw6qxP/hOK2ApvDYCc8KnQuBdqXMVeSc5EviGm0XjyqD
	 ANmqNMWy9y07IDDb2sNtf0ceokX7eO08MGdYD3e5khWs+NFenNkxJvTu9cs12snlv6fhI
	 3Sx9aHtGOCTbz2fP9lwDvKOkMN+LXF1TvZuwRkczJ4ca7z8pAPj8GV+G8B9VBIm6f/H8f
	 9qEylWkHapFhxBF2StFYDrx8wL/yQbyWABMn68QJb2fG3PD9eJgcsdwoJ5lQpdg6qBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lvkasz.us;
	spf=pass smtp.mailfrom=lvkasz.us;
	dkim=pass header.d=lvkasz.us header.i=@lvkasz.us header.a=rsa-sha256 header.s=fm1 header.b=rzGjKX9b;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=mGLFyAoP;
	arc=none smtp.remote-ip=103.168.172.144
Received: from fout-a1-smtp.messagingengine.com (fout-a1-smtp.messagingengine.com [103.168.172.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BE25A606A31D
	for <linux-samsung-soc@vger.kernel.org>; Sat, 12 Dec 2026 05:27:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BE25A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=lvkasz.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lvkasz.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=lvkasz.us header.i=@lvkasz.us header.a=rsa-sha256 header.s=fm1 header.b=rzGjKX9b;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=mGLFyAoP
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.phl.internal (Postfix) with ESMTP id 1F057EC0361
	for <linux-samsung-soc@vger.kernel.org>; Fri, 11 Dec 2026 20:50:39 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-04.internal (MEProxy); Fri, 11 Dec 2026 20:50:39 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=lvkasz.us; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:message-id:mime-version:reply-to
	:subject:subject:to:to; s=fm1; t=1797040239; x=1797904239; bh=iL
	MrD83F1qSaV7hNpNOw/DZsO11OomBd4m2VEtyMULc=; b=rzGjKX9bF83fxBX8Yp
	uGXg1fr5ybMcE97PoLgCrSHSe934jfkwDVzBQp7nzorKWCVyxZ2NPFQoyhkuVWuf
	L/oZVNwPxVq3oglqGB3ImTyqKHA/D2qSufmb130c121so9ei+wfBHzOZfrXCS43H
	tfaBxiOQm3vCNGi69tnawXaS+yRsnwGBZj/daCWMsvCK7GJhf/JgIXjC5TNtyhUW
	L9TeHaEOo9/dtLrlahTZs9ptyQU3lIyB/ZtZAJDzN1Nk6twkkeBA5NcJSS5Q2Nul
	b72UidW4HPyvKMXxbiN3iid7y9k/Ma44t4nBBAbsT3QA11w3k7EqGquMXy0qnix8
	NMwQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm1; t=1797040239; x=1797904239; bh=iLMrD83F1qSaV7hNpNOw/DZsO11O
	omBd4m2VEtyMULc=; b=mGLFyAoPF8C0KObGOYBkA0oV3zdoXmvO9wiXmQlYu8ke
	x1aRRhTi3fPNhRTWJHkbS2O6q1UruPyKPLokMBNsOFle4cVf1PGNJISXk0tLQAk9
	gxuxi9HM2NI85sNdtrNuXjzbpFT4N5Tt0XGIILxgRVMQoSLPf00z2zsAGlPzbuPR
	eOqkNow+rdDHHRhhudAZrJrHXKVL8xj3vESWeWe4KW7QCiHqgjbtR2UJv+NdRPeJ
	167Fl7wbL3UpY2ZNdEXUbAnGpCcYe8Ii1L6spL1co8aUSJJhVLYczTb1t+FKNR9+
	W+6d5P+aKPbaOG6NdjBZX0jnPSp0xqmCdkNk8b1lCQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=lvkasz.us a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797040239; d=lvkasz.us;
	mf=PGtlcm5lbEBsdmthc3oudXM+;
	rt=PGxpbnV4LXNhbXN1bmctc29jQHZnZXIua2VybmVsLm9yZz4=;
	s=fm1:rsa-sha256:ATOt5ysBpSmQJdgM+nmWo6bpM0NW10+qVsJ2DGInWxXIJgb
	8uiyZRzpm9qWX5wNa9WkEVn+6Ne91RE660xTGxLj+uouuDoz9PbNKpgGUY9BSODQ
	uydEdF+IUM5bESo9mr7blbABOQn2ksnLMmVfCLNek/R2CfRRensy0U+0Gzlx8R3s
	mgRw84qOP7anJOmcNpnRhnJn3wOW8eMt6BMyQLQ4lOKAsAfNuoTi1O+WdcGZJ+8f
	xn9SqyVxbP2II9qVl5OwumqyGT4XSHV2yr0m2rds/zGUKPTExRpOqGAwaYGhM5/j
	ROV+w8Gytma4rKSw5iL6E/b2t1WX/m8THdp1q5w==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:y6fM1MmILNfCVXwCs6k11sqUmfIiLiLQwU/s3cZCV4w=:ZR9vw/4qfHb0QGqXkHwLD4tw6Y2P++gv8EbgPz+2Lzk=;
X-ME-Sender: <xms:bqgca7vOKVs_yxwST8VTPFn8R_B7HdZytgM417c7sD2-vkNp2rGJKQ>
    <xme:bqgca8mYqGF9MP7jvnQVm27qu7c4RqneRE1YVD5NNiqPgqGordBnKx4sb97hRJR2L
    1ETFx6MKPktcr3-JxdgvVnLil-IAVrxH1yrA55ZhXaXrv0EtpY_Am11>
X-ME-Received: <xmr:bqgca2O4jrwchtocB13hdD2vEFN8worx4R1aa04V1TsrP2FNvd01ULsXLdZOP7g6DmJi-bWHYh3o8eOISDWYC_SZhwSldY5qPQ>
X-ME-Proxy-Cause: dmFkZTGz1IdCYWTvJxdeXcGhOTVtdqEnkEqlkO76JLta+bovfg3gUerQXw6OefOmfzCcdm
    uQWorvd83U0vK9oiFeMtudsziPN0wv9j6lqZwQYV/fOjJ9/cvikKS6l9WMQEDPsmkq5QRv
    Mx3f1sq6zPyh4NjTQN6e+l0BIKUo40Qj+jUIKwlMnmTrp5yqCt11rQp65vXk1tnE6aC/hj
    Pv9Ssc4MF1i49JN3e+wddb/3ucyH10+hJ5luzArPoBHOrCdH3QhP1inBQukNnnU0B1ek4X
    wwjQxZT1uaUipK7G5qDxkfLMzeYBYditiDMhGdTZvQA83jtk25WoO3XIuEO9gxKAbMYYSc
    YyDqLxp08tiWXMUhzOSfsu4AbnWhmIZzaaxJhaX/gMUmzgfFwAShH9BWpHxGZBb6NoTihn
    17FTGdpZC/xKln68EfdK5faEPRmssB1bmAu9DyVNlyUsw+0F8OoXT+jXQfq9Htq7zcP62h
    L6vPvIUsS/cW94S/zQG0hk+KCw5OQAkS0zoEV+WYyXLyx9UB9KQKQHzdNhxUQr8CuwoZs3
    H0Zn7ibv17CmZByU3wrpQ75wnQkmDeX0x0jsInPT46jL2Bl4JWlTJXBRpjkUUPDCF36rh0
    NAbZyrV1x41LGyF28eZVL3ROYSfOtK/WuS8w1nQWDhCo7ViDcoRbdoitiRKg
X-ME-Proxy: <xmx:bqgcawwUeAS78KaYrWYuOigj9sr3-f0joD21wgjFaY_Q33Ed0FYt7A>
    <xmx:bqgcazt1msfBywksmFoACp0mAf9D74y0IGPiXYUHAY1qgir3AwkrYw>
    <xmx:bqgcazbxpZJ8up7vMJM4iU5a6rOfrWds8jaWYl_IVLSqXdd8FCF9Yw>
    <xmx:bqgcay2r0OxHnEcCSwdHYHULi1BiOfyg5eTn4aj6_tbhYoBXwMP0yg>
    <xmx:b6gca1P45ZVYbXidyhwm-x4gMOAJByRfRBlXTJ5aSOeJ6qpt77R6ov-L>
Feedback-ID: id3904a92:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 11 Dec 2026 20:50:35 -0500 (EST)
From: =?utf-8?q?=C5=81ukasz_Lebiedzi=C5=84ski?= <kernel@lvkasz.us>
Subject: [PATCH 0/2] arm64: dts: exynos: add initial support for Samsung
 Galaxy A6
Date: Sat, 12 Dec 2026 02:50:32 +0100
Message-Id: <20261212-a6lte-dts-v1-0-66de281c2791@lvkasz.us>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQqDMBBG4avIrBtIRqvQq4gLNb91RGzJRBHEu
 5va5QePd5AiCJRe2UEBm6h8lgT3yKgf2+UNIz6Z2HLp2DnTlnOE8VENkDNbb58FKkr9N2CQ/X7
 Vzd+6dhP6+BvQeV4NrtMWbQAAAA==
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797040235; l=1622;
 i=kernel@lvkasz.us; s=20260902; h=from:subject:message-id;
 bh=ZR9vw/4qfHb0QGqXkHwLD4tw6Y2P++gv8EbgPz+2Lzk=;
 b=8jZ7pxGqXmj76n06DR9BWXkPZ2Cl6MwAplxCTWCVnelUU5G0gVtGHpPbDuM/YXzMsoLg9oBcP
 AHezQSzmjsiCQiDlIk4uLnHYuvww2ZEgZY/TR3NYLzEh2NFICH0YcIO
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
Łukasz Lebiedziński (2):
      dt-bindings: arm: samsung: Add compatible for Samsung Galaxy A6
      arm64: dts: exynos: add initial support for Samsung Galaxy A6

 .../bindings/arm/samsung/samsung-boards.yaml       |   1 +
 arch/arm64/boot/dts/exynos/Makefile                |   1 +
 arch/arm64/boot/dts/exynos/exynos7870-a6lte.dts    | 558 +++++++++++++++++++++
 3 files changed, 560 insertions(+)
---
base-commit: 292ac9b693fa0ccb541abb54c60a8507507ce364
change-id: 20261211-a6lte-dts-ee3220d054e7

Best regards,
--  
Łukasz Lebiedziński <kernel@lvkasz.us>


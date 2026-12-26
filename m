Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798285794;
	b=mNjI5v5lxP3Ayy8vaDJrFgmv2KnAIQFfff3/BnZQzCeU4YmP42z2qhZ8Ep1GtxwnJ5nq
	 hTNrOoeRXmYS7mAIc0NMf8WLpWUAiQzXFUs+1cVx4qmf6Zs2wb3U0LfoIRkwUk+oeHWTR
	 X06Qd5cWEC7RfPrwBIvLoMuLhXLiR4OiW6sxCdkSk/hIdEuxjROjG1LlVgPJ/EvA8aINm
	 gO65xRsRIQWy8UyYNMjWxTKHJWFcMf2OZkpp+NtzBCU4cvaDHWdea5bB7TB7izNFp/sx8
	 uqaWCXzV1mLtIN/cBkDq27kjLcFjHWqTJEj01HNWz00wlM/2PEy+HgVn5P4RPMPSiDA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798285794;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=Rv31uIYqeSQ8A1N4UZ4fikMp3QVrFzamOI8gmmxA/FU=;
	b=Vg7j09+lc4FcttTlET0fXJo8Mn8MSdW7PJtZMbg6y53XtwvaRQlqkQ8IPpqty5YlhJHa
	 fJBJvGfGlx655ihYRLXlrlB4Ll9Z7GWoEIe1Z+odPwAGAvBmRaCge+LqSsEBTdmyA2e0Z
	 weQgN/NOfPZEEexwgBt1/dlCYuMo323lbtr0nELxPlzZ3AJ5SkpRvaGwlgIqP+ptB6Aqz
	 +MILcKn0xqBjRzA6qjIGb0eHSKVtTkyhKSoUK43rgZqEG3NhuYW8xR470CKwmCto/Heh5
	 rkN11R4TYiH138p9BwrOn9lc+cJ+y7q06ANwKm/mh7IiPgb1db1bHOmD+8DKLcvqmqw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="P/0f6f8O";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 062E1606A329;
	Sat, 26 Dec 2026 11:49:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=P/0f6f8O
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798285793;
	b=m4zgzHKQgBV0Onr/lnGQpu3nV0j8qWXPE/N0IZ/t+mtHpmSkIXhjhV9JGaV5RSo10E7q
	 aCtVMtzyjj/LrKWCaY91IGz1rXRl0KvkJ11lc16jjx1HruID8/jOA83leFHPP3L0enYu5
	 Jzf47bovpNDFHNoJnZG7dZur2W/1e3yoVmjcFBGMLKFls7Bi2z0fLvcCLiuVSg6OGG9cQ
	 Gs7YDe1aR+DL9F4n0kORdRxeG6jw4ZjBRzCJyUyOctjiABrHxTM3QMHD96Mc47I+vMUBb
	 +7i5r+Svt4Wi6HHLE0gVU1p0p/P/JRnEwKf2YLpqaNIllZspLlWnM84EqI5OJberG3A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798285793;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=Rv31uIYqeSQ8A1N4UZ4fikMp3QVrFzamOI8gmmxA/FU=;
	b=b6awrLv4YoVEWh4JEi33T0ajPEkRrLx+zM8DwP1JhnypajffH4Ccn2sVjPkhiI0bVJkY
	 htcPppMLVHX/GFolutZXygGPnJr6LfZo5zltupoQp0yHb2ysWbgRNNzjZ+AXxX91033qf
	 Ey6BlEn1cAd2PtcPfa3qJlOKJHY3EuYKRxV8UKa+YdcjySSAiJHZ5UsYyV5LirdP7U4fd
	 j/KxdpUGsWwg6TuLr580pEXQrr2oAzE/MtxzTE0XLquPrHKlglWMHTDTRRZXQcQD+HR7B
	 g48L8q4y8D6n36V1fVmGnpA/I9Kyv75HD/p+93rtqpgy1IjgN1u2Ib5nWr5tLEI6nJA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E31AB1F00936;
	Sat, 26 Dec 2026 11:49:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798285793;
	bh=Rv31uIYqeSQ8A1N4UZ4fikMp3QVrFzamOI8gmmxA/FU=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=P/0f6f8ORxr3oLm3QdBuCxzyWSBS1+TxjBBGT/WfJY/VOX/wDbtrvMGZLvtm1+lBA
	 id7n+PaCHtWx7qcjLRj8helyMLwlWP+OWDYr7oBP1WexekyNT+fjzzb1i7D6tSpOge
	 5n5Ana2tvV9oz9bT4EYvUqjwQa4YsNpdlBjiajQ3+TSuwTIrBhGiHpqIQccqgbh2yd
	 o0xNS/uJxdg6O4adsr+/4k2il5NPwRLtXhwbhtoToPwwDkJC8ZcDE/zvjm+SAFoHuZ
	 A6O+pVi5uEFE2LSwa/JmnJAObVyaUYJsBtQd/apzQZnoCdYoh+5DsS0UNk2xTsqz75
	 9PTpjtxf5cq5g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 6D55C57C7B;
	Sat, 26 Dec 2026 11:49:52 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Subject: [PATCH v2 0/2] mfd: exynos-lpass: Add Exynos7420 LPASS support
Date: Sat, 26 Dec 2026 11:49:51 +0000
Message-Id: <20261226-mfd-exynos-lpass-exynos7420-v2-0-88eb74fe39b1@gmail.com>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/y2NWw6CMBQFt0Lut01qWylhK4aPPm61Rh72FoMh7
 N0qfE7OycwKhCkiQVutkPAdKY5DAXGqwN3NcEMWfWEQXNRnITjrg2e4fIaR2HMyRAdoVTZdG+m
 4l1y6AMUwJQxx+duv3c402we6/FMej4SvuWTzfgNrCJkb+z7mtuJOWKdR69AYVfoXX3sjteGqK
 RRQe68sCgXdtn0BtHS1kssAAAA=
X-Change-ID: 20261220-mfd-exynos-lpass-exynos7420-76a3c0d303cf
To: peter.griffin@linaro.org, s.nawrocki@samsung.com, conor+dt@kernel.org, 
 robh@kernel.org, lee@kernel.org, krzk+dt@kernel.org
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 alim.akhtar@samsung.com, linux-samsung-soc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, mfd@lists.linux.dev
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798285791; l=2602;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=R+A86riYQCB1TbPXpQuryZdN7r3CQQM5BGRgcOsil7w=;
 b=6g8m2IBYd02sGlkMwQOIi8UDAFcbftIg2nRnZZ+3G/Kh9VkqjyQbTYa0+eBbUzKE0CMHBR/cJ
 1vzPzfHb1diBinYwp3Ct0siSAvH9SK+Fb6rRqp+Gip00cLYK8Imf6Ea
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
Reply-To: jiangtianyou189@gmail.com

Add Exynos7420 support to the Samsung Exynos Low Power Audio Subsystem
(LPASS) binding and MFD driver. Exynos7420 retains both the LPASS TOP
(0x11400000) and LPASS-s (0x11500000) register ranges and uses separate
clock sets: sramc stays enabled while LPASS is active, and dmac is
enabled only around the LPASS_DMA_SW_RESET pulse so ADMA can clock-gate
independently afterward.

The Exynos7420 LPASS driver and integration have a runtime dependency on
the Exynos7 clock series providing ACLK_SRAMC, PCLK_UART and SCLK_UART.
The binding example uses literal clock IDs so it validates standalone on
v7.4-rc7.

Changes in v2
- Keep Exynos5433's sfr0_ctrl clock and example untouched while adding a
  separate Exynos7420 schema branch for the reset-only dmac clock and
  sramc clock.
- Document that Exynos7420 CMU_AUD does not register a pclk_sfr0 gate
  (drivers/clk/samsung/clk-exynos7420.c:80, 3320-3332 declares the enum
  entry without a gate), unlike Exynos5433's CLK_PCLK_SFR0_CTRL.
- Expand the Exynos7420 DT binding example with power-domains and child
  nodes (dma-controller with label, i2s and serial using exynos7-uart),
  using literal clock IDs with comments instead of header #undefs.
- Clarify that hardware VERSION 0x00370100 was observed on Exynos7420
  silicon whereas Samsung's universal7420 lpass.c maps the compatible to
  LPASS_VER_370210 without reading a version register.
- Cite vendor sound/soc/samsung/lpass.c:120-123, 634-641, 685,
  1111-1117 and 1209-1210 for the reset sequence and interrupt masks
  (intr_ca5_mask 0x01, intr_cpu_mask 0x5f).
- Set match data explicitly via device_get_match_data(), unwind failed
  enable/probe before enumerating children, and propagate runtime resume
  errors.
- Add explicit array_size.h, dev_printk.h and err.h includes.
- Link to v1: https://lore.kernel.org/r/20261220-mfd-exynos-lpass-exynos7420-v1-0-76a3c0d303cf@gmail.com

The v7.4-rc7 series is compile-tested and DT-schema checked. Hardware
testing of this exact revision has not yet been performed.

---
Jiang Tianyou (2):
      dt-bindings: mfd: samsung,exynos5433-lpass: Describe Exynos7420
      mfd: exynos-lpass: Add Exynos7420 support

 .../bindings/mfd/samsung,exynos5433-lpass.yaml     |  93 +++++++++++-
 drivers/mfd/exynos-lpass.c                         | 163 ++++++++++++++++-----
 2 files changed, 214 insertions(+), 42 deletions(-)
---
base-commit: 0c2bc7e77f8a46125d6da37a048612fe7dd4be24
change-id: 20261220-mfd-exynos-lpass-exynos7420-76a3c0d303cf

Best regards,
--  
Jiang Tianyou <jiangtianyou189@gmail.com>



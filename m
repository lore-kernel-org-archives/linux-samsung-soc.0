Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797813294;
	b=Qf9M4CNnpLrJLrD1figfYBxR1YHIMY65bBUlmX1+SkFcQIsu5WWcgEHl+77CB5Qp2ej0
	 +4oANg9Hw/rDDgkHiZgKY1eejzKs+nOkT5a0BUm1XBvApDkBh9uU85tuSgG3P6JCMywoW
	 nRkuBTqe00qR8WeMW6Pt0Dewp1mF5Uj2LD8I9MAprgnHm0RpR70xRVFgCAYoFIBA4NulG
	 TcwmRKzpvoNpZj06ZMI127nJlIqea40DSquShSPTtuwMH2Pn2zniY255kiAznR9QnWxFE
	 IzFNzZ5zj8TR+J4iER+Srl7Xl3kAbJA+nXhSgfaiyjHJrJdYLl6CcCbtlkw+ad8KsHQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797813294;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=YbtcqRU1QHaanFsdjgdGX2BSGw6+uZzYrbtZBfThUkU=;
	b=49YzfveYhAD6YwGnVxolOGZcRL9x4DJdLR+8h5+aZDjPLGOxFyjhsZUMxBDCmjU6l8/F
	 PaLnMGD13E0Pw5gd8TNxCdm1H7sSNC3nrKPKG+TWa81hF8BTLx1UrUwGTzPA6ImN6rjA/
	 w6Gf3pgfBnbUO67gU59NdprkxKcnwK0mm1n+q75jc2wO0z2h1TPUs9y/YXcyxZdZAUfGx
	 /L3k0isUv1G18kY/HlHxEIG36mltA7Bz+RwWLd3VngYOG45alltoCLMQHEAQrzb0Zh4jR
	 GsY/XBQvEhIADWOUAQhlB0Zj1GdCurkNbPbhQ/KJhRKFhVJCNBFWLocU4OGfCi4F/EQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GfyAHmSn;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41988606A699;
	Mon, 21 Dec 2026 00:34:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GfyAHmSn
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797813293;
	b=qXMZBl43UwD4KL0MXB1fSSb/nD9u5Za0F14mfxlPUJa2L4vA1caBsKEunJB2eyMfM76+
	 IeKItvUGi9nQ52U3dHJ4sCgcj9l3CfD2fZZ49/R6PVA1DTTHLFguvUAEYDEwPUtoMz+he
	 5OSo8iGMldWt7KKoOB94yQR0/j+sA09DjeilxjdGXU33aTUPM4q/Jue8xSUwXWlvIPgqA
	 ZkCnuKygv6emXN1ofbzqjXrZxB50TF5bdzC9tVw/FoCVQkhIflp+3+qDk8WXG/jt/m9lc
	 bZAiKtHxjC8NqJDcS/LliAxL0lDoVsHc1vQHpOnpPUR7pZFunHG4nnZ0cimnQD2CMrg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797813293;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=YbtcqRU1QHaanFsdjgdGX2BSGw6+uZzYrbtZBfThUkU=;
	b=wL2/TSDTjbbgBQyRe6Ece7fbvIIhi3ftkerLITn7YtZ1ad+f4Igj3uj3XUw9758nKQUu
	 t2lwrBJemIrjoX+4TR+R8RPBXylzU+wQCZgf4DRkgKKiP2KZFM+jcqu0iQHktdrHmn4VH
	 9F5JZjwyJukXTVT9SZ/GK5iMfmOhPmOpm8SLIHDIjfV45HG/6WCwt3+huRlGAjaVb0Sco
	 cXyM5PX4efuLJwm3D7GgXO5Iub1B/7c8uDa1nwtF542wgJLkFYI4VP/dD6j1vQaM9JpVX
	 +nKn/eWAzoTmQwwpzEn8dfT2TWp0IkIb4eADggtlKIYUc1EzK9YnycNZGR2K506x9RQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 326B71F000D9;
	Mon, 21 Dec 2026 00:34:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797813293;
	bh=YbtcqRU1QHaanFsdjgdGX2BSGw6+uZzYrbtZBfThUkU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=GfyAHmSnmoTLEJbBy/MXuK2hUgz1odmd2DWtVtBfp0PpfdHuwRiRAM3Qv/WUUmUOv
	 vo4dlX4wYbSjmtYCy+RqCQiWNuc41LIiTNxm64ivsIThV48t193Bcmu7jB3lubb8y5
	 I7dneh0GJV0ej1pimcDNOuNNDMPhvvm3xsWSmjVVG1lQ6ZIHHi3qXuYvcamplhuX0O
	 bWA/QQENrzUt97P3prfuOdn4TlOMPjP1ItRhm9Zxfgd7zWFBxpD830JRcX49jQAEiC
	 bfPXtGaB1iz/ozP8ejccWR+nckGcObK1NQPEf9TX32krcLQaUlpup7gkdlSIfBbKxS
	 arYm+Fd5pvjog==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id B1C2D55E52;
	Mon, 21 Dec 2026 00:34:52 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Mon, 21 Dec 2026 00:34:53 +0000
Subject: [PATCH v3 4/4] clk: samsung: exynos7: Expose MCT and AUD clocks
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
Message-Id: <20261221-clk-exynos7-peric-mct-aud-v3-4-b3c769a3b702@gmail.com>
References: <20261221-clk-exynos7-peric-mct-aud-v3-0-b3c769a3b702@gmail.com>
In-Reply-To: <20261221-clk-exynos7-peric-mct-aud-v3-0-b3c769a3b702@gmail.com>
To: jbrunet+clk@baylibre.com, sboyd@kernel.org, s.nawrocki@samsung.com, 
 bmasney+clk@redhat.com, robh@kernel.org, peter.griffin@linaro.org, 
 krzk@kernel.org, cw00.choi@samsung.com, conor+dt@kernel.org
Cc: linux-samsung-soc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-clk@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, alim.akhtar@samsung.com
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797813290; l=3492;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=6NF89qUR6qFWyby2YpZ1mYFzaspjmapLyFSl/0S/kNI=;
 b=Nu4IgJO8JulDbrttJx3ZNz/6GarG9xizYE2RsQftrZZn0kpeISayTtcH67P4QdQ99lBCaY8Ki
 XbOmiHeKtUfBES0VbPdxKM3P9kvlSWKN+dmNG9HIV7h1bbPJXxbiT49
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
Reply-To: jiangtianyou189@gmail.com
Content-Transfer-Encoding: 7bit

From: Jiang Tianyou <jiangtianyou189@gmail.com>

Export the existing AUD UART gates and add the audio SRAM gate next to
the DMA controller on the AUD bus. The two bus clocks supply the
Exynos7420 LPASS reset sequence.

Register the MCT APB clock at PERIS bit 5. Older device trees use the
architected timer without requesting an MCT clock, so leave the firmware
gate state alone during unused clock cleanup.

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
 drivers/clk/samsung/clk-exynos7.c | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/drivers/clk/samsung/clk-exynos7.c b/drivers/clk/samsung/clk-exynos7.c
index a9108ec..2f29a1e 100644
--- a/drivers/clk/samsung/clk-exynos7.c
+++ b/drivers/clk/samsung/clk-exynos7.c
@@ -849,6 +849,9 @@ static const struct samsung_mux_clock peris_mux_clks[] __initconst = {
 };
 
 static const struct samsung_gate_clock peris_gate_clks[] __initconst = {
+	/* Older DTs use the architected timer without an MCT consumer. */
+	GATE(PCLK_MCT, "pclk_mct", "mout_aclk_peris_66_user",
+	     ENABLE_PCLK_PERIS, 5, CLK_IGNORE_UNUSED, 0),
 	GATE(PCLK_WDT, "pclk_wdt", "mout_aclk_peris_66_user",
 		ENABLE_PCLK_PERIS, 6, 0, 0),
 	GATE(PCLK_TMU, "pclk_tmu_apbif", "mout_aclk_peris_66_user",
@@ -867,7 +870,7 @@ static const struct samsung_cmu_info peris_cmu_info __initconst = {
 	.nr_mux_clks		= ARRAY_SIZE(peris_mux_clks),
 	.gate_clks		= peris_gate_clks,
 	.nr_gate_clks		= ARRAY_SIZE(peris_gate_clks),
-	.nr_clk_ids		= PERIS_NR_CLK,
+	.nr_clk_ids		= PCLK_MCT + 1,
 	.clk_regs		= peris_clk_regs,
 	.nr_clk_regs		= ARRAY_SIZE(peris_clk_regs),
 };
@@ -1280,7 +1283,8 @@ static const struct samsung_gate_clock aud_gate_clks[] __initconst = {
 			ENABLE_SCLK_AUD, 27, CLK_SET_RATE_PARENT, 0),
 	GATE(SCLK_I2S, "sclk_i2s", "dout_sclk_i2s",
 			ENABLE_SCLK_AUD, 28, CLK_SET_RATE_PARENT, 0),
-	GATE(0, "sclk_uart", "dout_sclk_uart", ENABLE_SCLK_AUD, 29, 0, 0),
+	GATE(SCLK_UART, "sclk_uart", "dout_sclk_uart",
+	     ENABLE_SCLK_AUD, 29, 0, 0),
 	GATE(0, "sclk_slimbus", "dout_sclk_slimbus",
 			ENABLE_SCLK_AUD, 30, 0, 0),
 
@@ -1289,7 +1293,8 @@ static const struct samsung_gate_clock aud_gate_clks[] __initconst = {
 	GATE(0, "pclk_wdt1", "dout_aclk_aud", ENABLE_PCLK_AUD, 22, 0, 0),
 	GATE(0, "pclk_wdt0", "dout_aclk_aud", ENABLE_PCLK_AUD, 23, 0, 0),
 	GATE(0, "pclk_slimbus", "dout_aclk_aud", ENABLE_PCLK_AUD, 24, 0, 0),
-	GATE(0, "pclk_uart", "dout_aclk_aud", ENABLE_PCLK_AUD, 25, 0, 0),
+	GATE(PCLK_UART, "pclk_uart", "dout_aclk_aud",
+	     ENABLE_PCLK_AUD, 25, 0, 0),
 	GATE(PCLK_PCM, "pclk_pcm", "dout_aclk_aud",
 			ENABLE_PCLK_AUD, 26, CLK_SET_RATE_PARENT, 0),
 	GATE(PCLK_I2S, "pclk_i2s", "dout_aclk_aud",
@@ -1300,6 +1305,7 @@ static const struct samsung_gate_clock aud_gate_clks[] __initconst = {
 	GATE(0, "aclk_smmu_aud", "dout_aclk_aud", ENABLE_ACLK_AUD, 27, 0, 0),
 	GATE(0, "aclk_acel_lh_async_si_top", "dout_aclk_aud",
 			 ENABLE_ACLK_AUD, 28, 0, 0),
+	GATE(ACLK_SRAMC, "aclk_sramc", "dout_aclk_aud", ENABLE_ACLK_AUD, 30, 0, 0),
 	GATE(ACLK_ADMA, "aclk_dmac", "dout_aclk_aud", ENABLE_ACLK_AUD, 31, 0, 0),
 };
 
@@ -1310,7 +1316,7 @@ static const struct samsung_cmu_info aud_cmu_info __initconst = {
 	.nr_div_clks		= ARRAY_SIZE(aud_div_clks),
 	.gate_clks		= aud_gate_clks,
 	.nr_gate_clks		= ARRAY_SIZE(aud_gate_clks),
-	.nr_clk_ids		= AUD_NR_CLK,
+	.nr_clk_ids		= ACLK_SRAMC + 1,
 	.clk_regs		= aud_clk_regs,
 	.nr_clk_regs		= ARRAY_SIZE(aud_clk_regs),
 };

-- 
2.56.1



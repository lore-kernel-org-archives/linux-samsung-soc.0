Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797778445;
	b=GBMxmMkZ9TnLVay5dXks/Cxvp1JF9+bHPKVQOxAASVxE9Ys0DF22AX6tBa9kS7sj2EOD
	 AuubGaBd31ey5sKUmA80KTIA8vdTSs0xMRucqQ2Qp6wlt3mZcWX/F2cRNFKKP3uz9lggv
	 QhgRtgYmV1O4DaRB70iFjaSFoRML1AJIJZGvDKRyHqOVMyNB60b5T1UPm/uQPzrYw542I
	 Fk2tpWzfoCdcIgiIp5Etrd6f0Srfd2B1aHd5Aq5oLMDHOWkRRyncgroRQ+3fmfr4J1k8C
	 grDqdDz2AC4eOVAmgXf7V5Xy3GLuNeeid9tFxKjRSQrr5IndH0TpeZyT05Il+Pq2Vug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797778445;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+ftsbc0CZgJnbnOvbJKGj/L1B+TqiQfkFyYQfivtNzU=;
	b=uFuVJzQu5QFipuwnNshUflu5eHe1yGKCFhQ7Pmok9/sDdNd+K0hCk25vrC+nx3+E5sqm
	 U7OoUKReQbBULDhdxmT75VKkg3sEjrT8PHIMU9W/n5rC/Qu9ZAWeKW/0KtUloWo6gW2W/
	 KRG+ozUAXAPt/nvt9cd5vWU35vqVoQeVmpJihrsh0DndCZFePdPfZ6ml51bd/lIdBugZH
	 5sl7Q2kbGPqrs3wdMkDDTqAxrkIG8Pn4sBC4PiRdxLXwKWnH1XwYClZ8hQvEUb3iyOAee
	 tBTLRJqwXVkiTYp1vMLmw5PsiU9luofnq1OLH6YXj3fDHlLq0X2X+K3cs/txkHEhPTQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mp0UO5De;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85A73606A33C;
	Sun, 20 Dec 2026 14:54:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mp0UO5De
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797778445;
	b=ervVTWWXzUEj2gi40hUCeYyvF1foshn0TDCccBuen1UanHe5yQ/tATFKyf1NSZ4yDFP9
	 dpS0IIe0MH+IyS9GfK12gypJlHc/XyiK4rknLp/YqfLWfpWvqFP5/WyyeeU96l9r7hdDL
	 jlJguB/OnMnvMuxN6CfX8LH8UujWXsbE39Syvxafd4R/oxfPGX6WS/EyCHNw54eAxo7xG
	 0TnTAHJzGPDPUvq/bEXDuoq66GufsYrGfIflE0e9NVkNM/w7XBF12fgUsrTZ39J5ZgSlR
	 2aNFjvgUaRjca/SuY9ucCHF9d+gKk3EPm33FJDTVOHLbUTm1V8AlCGvHjLgo6eQnshQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797778445;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=+ftsbc0CZgJnbnOvbJKGj/L1B+TqiQfkFyYQfivtNzU=;
	b=Z8uiPzzoScJ8Qy6RtKT8EK21ncgGUymvhbDdTgRGLllWB8Gvro9HG0R2h8DuSsG2gf7m
	 mTO1bPqYFerngMLpgKal00JYMsWPoX7JiC3STFSG9b+x1WF7ABFiidC1KJoXRvsew6f5e
	 rEiICfYGxHMGeXMG/VrHei3wrflZDr+yc4CFVObCojjpEThWISkJe7W+/J/d043dNbL/t
	 +KGYHS48jEeASSLOQADsZ9EJ8tgF5sYOxsRNu0M6qMgRxwvp1NhL1ujcp4wfHQaJUMxA8
	 A6yZKyOR5Tp5fWlV4G/GtRxmZ1+fnTJGppTP+KWds0yV0YYnNIyWSycruR0u8zGI58Q==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id C42C51F000DC;
	Sun, 20 Dec 2026 14:54:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797778445;
	bh=+ftsbc0CZgJnbnOvbJKGj/L1B+TqiQfkFyYQfivtNzU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=mp0UO5DeOUaki4DIlet3+/MUVunlRr6TvjipjCjmRJLtA05FR48nqV179iVEm5DKo
	 OoSkwRavXJx6PAafmI1zaCAr4J4XR5pXMvIrZQn74Q9cCz0mwXxn7no9dPBLmpWZiG
	 CDv2kEsY3/RoM6uv1HOQdmF19D1GpARn/oOd2nUg+QC1Ofkyf7WcsRNCdhPBY+Hiba
	 mBpA4RlJ+swtPF88OH+H7Sa+0UdCT/QnrnhbJgmXFpATHEUpy9tHQBPDzKjdoofAl8
	 G1fkZwl+u8uJHmcHrdiiVmqbDIwLO250NAV1eJ6CJxtCuuijnepIMrUdL2oWk2gUnM
	 scttfhsD3Xg7g==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4FBA755CFE;
	Sun, 20 Dec 2026 14:54:04 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Sun, 20 Dec 2026 14:54:04 +0000
Subject: [PATCH v2 3/3] clk: samsung: exynos7: Keep PERIS accessible and
 expose MCT and AUD clocks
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
Message-Id: <20261220-clk-exynos7-peric-mct-aud-v2-3-391eae0b2f32@gmail.com>
References: <20261220-clk-exynos7-peric-mct-aud-v2-0-391eae0b2f32@gmail.com>
In-Reply-To: <20261220-clk-exynos7-peric-mct-aud-v2-0-391eae0b2f32@gmail.com>
To: cw00.choi@samsung.com, krzk@kernel.org, sboyd@kernel.org, 
 s.nawrocki@samsung.com, conor+dt@kernel.org, bmasney+clk@redhat.com, 
 jbrunet+clk@baylibre.com, robh@kernel.org, peter.griffin@linaro.org
Cc: devicetree@vger.kernel.org, alim.akhtar@samsung.com, 
 linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, linux-clk@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797778441; l=4492;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=E7XCkCJI0xlM1Q60JVLZHuWTlErkCIR6325oQ3xl1Co=;
 b=/niNKTN9h9Ooi5Ed02lZ1DleyXGhsjiF3dFDJkmMS2UyHD7Ui9hBid636a+anBdf6jmk3UnkA
 yCXmGLYg2pJDwHLuQvhfmGGcOY0TSXQU/CK5iqL5KlBXLBm9RnfZ4QG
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

When the PERIS user mux selects the bus clock, disabling the last
peripheral can cut off access to the CMU itself. Mark the TOPC bus
gate critical and save its enable register across suspend. Ignoring
unused clocks on a leaf would not hold a reference to the parent.

Register the MCT APB clock at PERIS bit 5. Older device trees use the
architected timer without requesting an MCT clock, so leave the firmware
gate state alone during unused clock cleanup.

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
 drivers/clk/samsung/clk-exynos7.c | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/drivers/clk/samsung/clk-exynos7.c b/drivers/clk/samsung/clk-exynos7.c
index c3fd207..2f29a1e 100644
--- a/drivers/clk/samsung/clk-exynos7.c
+++ b/drivers/clk/samsung/clk-exynos7.c
@@ -82,6 +82,7 @@ static const unsigned long topc_clk_regs[] __initconst = {
 	DIV_TOPC0,
 	DIV_TOPC1,
 	DIV_TOPC3,
+	ENABLE_ACLK_TOPC1,
 };
 
 static const struct samsung_mux_clock topc_mux_clks[] __initconst = {
@@ -146,8 +147,9 @@ static const struct samsung_gate_clock topc_gate_clks[] __initconst = {
 	GATE(ACLK_MSCL_532, "aclk_mscl_532", "dout_aclk_mscl_532",
 		ENABLE_ACLK_TOPC1, 20, 0, 0),
 
+	/* Keep the PERIS register bus accessible after the last user. */
 	GATE(ACLK_PERIS_66, "aclk_peris_66", "dout_aclk_peris_66",
-		ENABLE_ACLK_TOPC1, 24, 0, 0),
+		ENABLE_ACLK_TOPC1, 24, CLK_IS_CRITICAL, 0),
 
 	GATE(SCLK_AUD_PLL, "sclk_aud_pll", "dout_sclk_aud_pll",
 		ENABLE_SCLK_TOPC1, 20, 0, 0),
@@ -847,6 +849,9 @@ static const struct samsung_mux_clock peris_mux_clks[] __initconst = {
 };
 
 static const struct samsung_gate_clock peris_gate_clks[] __initconst = {
+	/* Older DTs use the architected timer without an MCT consumer. */
+	GATE(PCLK_MCT, "pclk_mct", "mout_aclk_peris_66_user",
+	     ENABLE_PCLK_PERIS, 5, CLK_IGNORE_UNUSED, 0),
 	GATE(PCLK_WDT, "pclk_wdt", "mout_aclk_peris_66_user",
 		ENABLE_PCLK_PERIS, 6, 0, 0),
 	GATE(PCLK_TMU, "pclk_tmu_apbif", "mout_aclk_peris_66_user",
@@ -865,7 +870,7 @@ static const struct samsung_cmu_info peris_cmu_info __initconst = {
 	.nr_mux_clks		= ARRAY_SIZE(peris_mux_clks),
 	.gate_clks		= peris_gate_clks,
 	.nr_gate_clks		= ARRAY_SIZE(peris_gate_clks),
-	.nr_clk_ids		= PERIS_NR_CLK,
+	.nr_clk_ids		= PCLK_MCT + 1,
 	.clk_regs		= peris_clk_regs,
 	.nr_clk_regs		= ARRAY_SIZE(peris_clk_regs),
 };
@@ -1278,7 +1283,8 @@ static const struct samsung_gate_clock aud_gate_clks[] __initconst = {
 			ENABLE_SCLK_AUD, 27, CLK_SET_RATE_PARENT, 0),
 	GATE(SCLK_I2S, "sclk_i2s", "dout_sclk_i2s",
 			ENABLE_SCLK_AUD, 28, CLK_SET_RATE_PARENT, 0),
-	GATE(0, "sclk_uart", "dout_sclk_uart", ENABLE_SCLK_AUD, 29, 0, 0),
+	GATE(SCLK_UART, "sclk_uart", "dout_sclk_uart",
+	     ENABLE_SCLK_AUD, 29, 0, 0),
 	GATE(0, "sclk_slimbus", "dout_sclk_slimbus",
 			ENABLE_SCLK_AUD, 30, 0, 0),
 
@@ -1287,7 +1293,8 @@ static const struct samsung_gate_clock aud_gate_clks[] __initconst = {
 	GATE(0, "pclk_wdt1", "dout_aclk_aud", ENABLE_PCLK_AUD, 22, 0, 0),
 	GATE(0, "pclk_wdt0", "dout_aclk_aud", ENABLE_PCLK_AUD, 23, 0, 0),
 	GATE(0, "pclk_slimbus", "dout_aclk_aud", ENABLE_PCLK_AUD, 24, 0, 0),
-	GATE(0, "pclk_uart", "dout_aclk_aud", ENABLE_PCLK_AUD, 25, 0, 0),
+	GATE(PCLK_UART, "pclk_uart", "dout_aclk_aud",
+	     ENABLE_PCLK_AUD, 25, 0, 0),
 	GATE(PCLK_PCM, "pclk_pcm", "dout_aclk_aud",
 			ENABLE_PCLK_AUD, 26, CLK_SET_RATE_PARENT, 0),
 	GATE(PCLK_I2S, "pclk_i2s", "dout_aclk_aud",
@@ -1298,6 +1305,7 @@ static const struct samsung_gate_clock aud_gate_clks[] __initconst = {
 	GATE(0, "aclk_smmu_aud", "dout_aclk_aud", ENABLE_ACLK_AUD, 27, 0, 0),
 	GATE(0, "aclk_acel_lh_async_si_top", "dout_aclk_aud",
 			 ENABLE_ACLK_AUD, 28, 0, 0),
+	GATE(ACLK_SRAMC, "aclk_sramc", "dout_aclk_aud", ENABLE_ACLK_AUD, 30, 0, 0),
 	GATE(ACLK_ADMA, "aclk_dmac", "dout_aclk_aud", ENABLE_ACLK_AUD, 31, 0, 0),
 };
 
@@ -1308,7 +1316,7 @@ static const struct samsung_cmu_info aud_cmu_info __initconst = {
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



Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797859644;
	b=3QatNW2lRsDAUrJ88JKtGPlkzHUo/DWYzDPjbv4Y/CVRCCVznmDuFvG1SBGrsGpISH4o
	 COxQpo3wbzpASioE7fVfwtnHGZk3rP0DT9j+/+GrPo3uwY6Ei4o1tIOu1gMyvWi8ckumi
	 POIEfIgNymcszmKttuGQ/HjJpSDdu7Bc9g5hn+tW5NCctHEZAwYH0+km1NrV4h2HMCTh9
	 yrcJwtOQLKEg0uNnh5GiMM7ZKpWuAu7SjPwosJkN3YeAaMIs49L05GCUJPFj1W/WHUTtA
	 b5gq35DzzlWgC+zUDbai9XZZUJow/jLygPSdbhxLU4UnWntSbHvWng7yKpHmYRoNfEQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797859644;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=LKeSGW9EatrOuf4q3hBQMtNJlNjmvsGA70ca2pkeOVU=;
	b=dnE9Q3TsfZ6wFykcuJSER96XRmIUOnO0BFG38HLAL+UIP0i9If0Mn3S3safN3HQauJ6F
	 E6OiX73dAmcLAmogiJpTJb5Y9a6+WvIT9q2AA46Lnpb1guwjUN+v03OxEIrmV/2+US6IU
	 LdkvXy7qOkWmuSkpr26qz3Ca2nKaGe+rarEZ9HBQNrMSx+2bR36OXG7U24RJlcujOB2nn
	 zDNwQ8jqgfyLcxhRdwui+3Dh/6CmAxKG8D32+7iKtTMsVRZxwcQbY4xaB244GgudzR2iB
	 I4npQ6M+sJQXugM6notcCAe5vvcPQoLBPfIMbi6jUWyv3YLnpDJs/n0dQ6VRLxvZh1A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="B+eLy1/8";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38C64606A684;
	Mon, 21 Dec 2026 13:27:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=B+eLy1/8
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797859644;
	b=PGPwyWDQIVZapyXXwzH8Vp0RcU//2bucNqaW8LawkzE1c/+f5m6DWL/NN0df5T+p33aM
	 VT8JtGl+c1z1XxZK+7wg+oRp3asTWATkEkAIyZPTpyDFtXn+5Hfa8eqK6xvVxSUkcLPXo
	 /6FptvoRVTYjm+m2LXeweHFKxslFhtwb2/RK7YyVbp/OS53LtJl34WTxUC7Ia0a3e5F3T
	 Qm4X+TxW1TQ63lo59IDJ96L7mu0o4Vhaqoh2kG/RGUQlE01jcoMORyq9+4HvwldOVADhH
	 EXCwMaHDMbWEC1HbwvCEUekP3kblqId5KFiMdQaZ2EhlUTLCiYtWyaHpEZBxnznDd9A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797859644;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=LKeSGW9EatrOuf4q3hBQMtNJlNjmvsGA70ca2pkeOVU=;
	b=vxor0mE8M1QJR48aGW3iSRfxK+z4lisyRVNWcG/BZ+NRZGkZGRCAhi8foJ5X3hWYNk3a
	 7ZHMUGgnJj1qM69BzcO7eChY377VGvCCd63i2gBLbufPB7BloKkvoP9yroOTtbunLv9lV
	 BS97trHKU/XEkUgktrJZs9QiRIZ1Nkieij20sDyuHwB1Ba7l+4Veu9xt+65q/I+6WLZ13
	 /hff0lb6fzbom2igi7g7t06ZJHigOUTxxDMeLsoGOQscUif/5/lRI0GMNNLiEGn3DwYWf
	 OuvScks2myWFGY9MURTqQCAyK1EQBRvakOhanpt6om2pBZjPyVdYrBOI7C2zCRWpgvw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 697721F008B3;
	Mon, 21 Dec 2026 13:27:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797859644;
	bh=LKeSGW9EatrOuf4q3hBQMtNJlNjmvsGA70ca2pkeOVU=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=B+eLy1/8x0tC7qAjlZ8jq/ojW0+1Ck8bdIjPoaI2T2id0BaKC6wH8MXNqcG50DZ5M
	 jlARGEQ6MdkKfCL1kRTliNySUXyMXF/qZxbE9sp6amGgOqvb+YfX74g9FEK1+0SO+V
	 wgPR4S7jG/xiBuIHtiZXCZZYJM9BCI/xxioVOSiFKkIOz1MjoVNoUmgU6VtP6UN1jf
	 /MjC9yLw9snmXP6PYkhA+GfOyF/3v61uT1vtRPWQWsDvb49OCdTVO1Hvi7qbkd3URY
	 Q50FfpgCTOwj7Wsbfr7YB1yVU8U1w6RvwnTxhf9n3CpY8Wpc+2vQ9tgWjBcOuPHMN+
	 xFl6GZIMOBf8Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id E9FA15627E;
	Mon, 21 Dec 2026 13:27:22 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Mon, 21 Dec 2026 13:27:23 +0000
Subject: [PATCH v4 4/4] clk: samsung: exynos7: Expose MCT and AUD clocks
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
Message-Id: <20261221-clk-exynos7-peric-mct-aud-v4-4-9de60e4c7917@gmail.com>
References: <20261221-clk-exynos7-peric-mct-aud-v4-0-9de60e4c7917@gmail.com>
In-Reply-To: <20261221-clk-exynos7-peric-mct-aud-v4-0-9de60e4c7917@gmail.com>
To: bmasney+clk@redhat.com, s.nawrocki@samsung.com, 
 jbrunet+clk@baylibre.com, krzk@kernel.org, conor+dt@kernel.org, 
 sboyd@kernel.org, cw00.choi@samsung.com, robh@kernel.org, 
 peter.griffin@linaro.org
Cc: linux-samsung-soc@vger.kernel.org, alim.akhtar@samsung.com, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 devicetree@vger.kernel.org, linux-clk@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797859639; l=3390;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=acKT0Yjxv/4uPLLsQggaS/irHj7o+OalZXYM+m+UpX8=;
 b=HjZrv6XVq1LGSHjXT6voL6rY2jE2o7zysUGEvIuPceV4xqwNdwGErMqUVNJsiq2yROzMXsjrx
 OzWbj1POrecBOwWERN4PnX2PO1Le2MpEx+O6rPZDQVcntPj9DNFaHZc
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
index cd86196..cb28b2b 100644
--- a/drivers/clk/samsung/clk-exynos7.c
+++ b/drivers/clk/samsung/clk-exynos7.c
@@ -38,11 +38,11 @@
 #define CLKS_NR_CCORE			(PCLK_RTC + 1)
 #define CLKS_NR_PERIC0			(PCLK_ADCIF + 1)
 #define CLKS_NR_PERIC1			(SCLK_SPDIF + 1)
-#define CLKS_NR_PERIS			(SCLK_TMU + 1)
+#define CLKS_NR_PERIS			(PCLK_MCT + 1)
 #define CLKS_NR_FSYS0			(ACLK_PDMA1 + 1)
 #define CLKS_NR_FSYS1			(MOUT_FSYS1_PHYCLK_SEL1 + 1)
 #define CLKS_NR_MSCL			(PCLK_PMU_MSCL + 1)
-#define CLKS_NR_AUD			(ACLK_ADMA + 1)
+#define CLKS_NR_AUD			(ACLK_SRAMC + 1)
 
 static const struct samsung_fixed_factor_clock topc_fixed_factor_clks[] __initconst = {
 	FFACTOR(0, "ffac_topc_bus0_pll_div2", "mout_topc_bus0_pll", 1, 2, 0),
@@ -862,6 +862,9 @@ static const struct samsung_mux_clock peris_mux_clks[] __initconst = {
 };
 
 static const struct samsung_gate_clock peris_gate_clks[] __initconst = {
+	/* Older DTs use the architected timer without an MCT consumer. */
+	GATE(PCLK_MCT, "pclk_mct", "mout_aclk_peris_66_user",
+	     ENABLE_PCLK_PERIS, 5, CLK_IGNORE_UNUSED, 0),
 	GATE(PCLK_WDT, "pclk_wdt", "mout_aclk_peris_66_user",
 		ENABLE_PCLK_PERIS, 6, 0, 0),
 	GATE(PCLK_TMU, "pclk_tmu_apbif", "mout_aclk_peris_66_user",
@@ -1293,7 +1296,8 @@ static const struct samsung_gate_clock aud_gate_clks[] __initconst = {
 			ENABLE_SCLK_AUD, 27, CLK_SET_RATE_PARENT, 0),
 	GATE(SCLK_I2S, "sclk_i2s", "dout_sclk_i2s",
 			ENABLE_SCLK_AUD, 28, CLK_SET_RATE_PARENT, 0),
-	GATE(0, "sclk_uart", "dout_sclk_uart", ENABLE_SCLK_AUD, 29, 0, 0),
+	GATE(SCLK_UART, "sclk_uart", "dout_sclk_uart",
+	     ENABLE_SCLK_AUD, 29, 0, 0),
 	GATE(0, "sclk_slimbus", "dout_sclk_slimbus",
 			ENABLE_SCLK_AUD, 30, 0, 0),
 
@@ -1302,7 +1306,8 @@ static const struct samsung_gate_clock aud_gate_clks[] __initconst = {
 	GATE(0, "pclk_wdt1", "dout_aclk_aud", ENABLE_PCLK_AUD, 22, 0, 0),
 	GATE(0, "pclk_wdt0", "dout_aclk_aud", ENABLE_PCLK_AUD, 23, 0, 0),
 	GATE(0, "pclk_slimbus", "dout_aclk_aud", ENABLE_PCLK_AUD, 24, 0, 0),
-	GATE(0, "pclk_uart", "dout_aclk_aud", ENABLE_PCLK_AUD, 25, 0, 0),
+	GATE(PCLK_UART, "pclk_uart", "dout_aclk_aud",
+	     ENABLE_PCLK_AUD, 25, 0, 0),
 	GATE(PCLK_PCM, "pclk_pcm", "dout_aclk_aud",
 			ENABLE_PCLK_AUD, 26, CLK_SET_RATE_PARENT, 0),
 	GATE(PCLK_I2S, "pclk_i2s", "dout_aclk_aud",
@@ -1313,6 +1318,7 @@ static const struct samsung_gate_clock aud_gate_clks[] __initconst = {
 	GATE(0, "aclk_smmu_aud", "dout_aclk_aud", ENABLE_ACLK_AUD, 27, 0, 0),
 	GATE(0, "aclk_acel_lh_async_si_top", "dout_aclk_aud",
 			 ENABLE_ACLK_AUD, 28, 0, 0),
+	GATE(ACLK_SRAMC, "aclk_sramc", "dout_aclk_aud", ENABLE_ACLK_AUD, 30, 0, 0),
 	GATE(ACLK_ADMA, "aclk_dmac", "dout_aclk_aud", ENABLE_ACLK_AUD, 31, 0, 0),
 };
 

-- 
2.56.1



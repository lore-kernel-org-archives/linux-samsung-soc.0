Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798285783;
	b=H0SlSFuu072xQUfBP3mBrKcLiDWT8eGC0v21SO92CGpaQQHbJ2fsud+Rv64fJnFC9jdw
	 UV6yzgEHuXqpjZTWw+IGH7sw/f824MV+tXTbD+Bd/UydYZG+L4eoH5nBpyJ0EKiQEIK+J
	 PM34OMljgEdx5/M8+125O38sZfHjMyk/ave/myrDI2/D6nJ5CgYSVrs+UwfxzG+1gQKXC
	 iY6ZTegTB3h3k6PROnGWoSwLdYFkftdkF6uZkcPS/7tK5GLJ80rZ9RB5szwB63l8x4DC2
	 ZHd+UY0sOv2tgOKubHW6tz08g3cceqzn8EgJAEF09gnQqhvlOJN8kvbJPYdVvO9zPHQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798285783;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=UilCbWHfLJ5kxbPKbFnUsqwvXJF4WPCa/j/AIATm6Jc=;
	b=QuCeBrDWLBQNOtk9WIOI1vAQNvuzmESz8BeAax/9clcNk7/4FfBmrJHMQ6NKYdkAFGaG
	 K4hOFMK6q8zYEjlGvU6QFchFr6DGxycHqsYPW6UTZ9z0Gb3uBwoOeXK6BW7iUntCzbP/8
	 tLMN8ytiRO4egplpd/7ZQ14zTdKRhbZCNQNOAdvZOWWci2C8DXJwc8f4U9j30/IBs4Nj7
	 dAga5Td+e8vvFLd7PrgkcuNCxpOHzylVHBKgz+irbAOgDqMRchlu4jNghaLeCk0e/N77U
	 unE2Ry1DANOKIZ0EMRaL9/sRK5gcKlo6JAZAaFPU3kesddLPebNqE3GadKwXFJnCuGA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V3nKmIYa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33198606A6BE;
	Sat, 26 Dec 2026 11:49:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=V3nKmIYa
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798285783;
	b=3Cmwyo73A9OF2En1VGEU8Kp582ackJWoQTFNUgNTWJvVAIbo87eud6Q7Y2oF0/1cY399
	 zNMcEFXGGwKvLurGDsmq+nECPQNpVku1bDI6WiM1gZSxq/lK+t+AkzvQgh3LrAYswQAxz
	 fUDMVpE4iQ6PotoMEmXsIbpgOdfnSNnmShCn6VgiNIZ2VCMq4jFtW4tzfNx+s+Z2F8a9R
	 9F15eeara072jp2JgOy+Hxv6fe270fR1hpz9xCviUlXen6wYAVs2Mp/jpWmMW6mgTSBXl
	 +T6hZbIr9qK8tf5H6htYoSWRcow06Yf8GsP68pCNlUmHQ6/92hlEXT7k8wWCkA62z3g==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798285783;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=UilCbWHfLJ5kxbPKbFnUsqwvXJF4WPCa/j/AIATm6Jc=;
	b=tkroW4EFDCUsGzmavLjRF6Zj5d1dyudeYPg3yApw6T9i/9J8WF+/lZ2dPDWFdDaxPfpT
	 f6MwdlcTNw0b8bRPUCvJcaXWVEoGFDE8EQTGGHb7tiEaknBihdExTsd+sfKTTPAHAllWv
	 uBzkjBbJX1L2WJizKbWwpNZjqbCvtpsi5qk5YVXSXcYzcumNwBeDDC6xoEf1XvvCdTygp
	 qFNbqO7iPHLJtfWzzA0r2KB60B4nzfMwHgNAjFdbY6Xq/rKqEe+BPHI5GnUHVT+lT1MLv
	 YPqQlmH6psnozbUk4KYvu9tqTWlexmQpFGQGafNcLD84b4Lndwvt12L3KnboJVNLWNA==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 551DD1F00AC4;
	Sat, 26 Dec 2026 11:49:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798285783;
	bh=UilCbWHfLJ5kxbPKbFnUsqwvXJF4WPCa/j/AIATm6Jc=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=V3nKmIYaxfMy7nGM+ZjSMHg19jQeHolMNwVeSBSGbOqAvQSt5VDw48ppXXV1FwDNf
	 BxFDiAPWESx7rIkADuc1pF52sDuWmrLZAUaw1sjkdFwB68uyCUP8kMrPS0MIgTVMLY
	 GbRn3xjyRpCpxw2oPYQJqLFVLCoRgsdvPNW5CD3Dua3fIiWCCT0lYVas6Jd72bce8V
	 oXS9xEBV3H18JZz0aszd5NQ6ptm1sICaqiTDIoEuihMOgAXVdoN2cp9hQ0gcvBUqwd
	 9ZXVazpu9yDgj9tX3hv7UJGefkK1tI0M4bbhLY/OJDv0ffAUAifUrqK/kXQ+1p8HV5
	 xyDiaIu5z/Puw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id D5CBA57C89;
	Sat, 26 Dec 2026 11:49:41 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Sat, 26 Dec 2026 11:49:43 +0000
Subject: [PATCH v5 4/4] clk: samsung: exynos7: Expose MCT and AUD clocks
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
Message-Id: <20261226-clk-exynos7-peric-mct-aud-v5-4-7487c87b6e8a@gmail.com>
References: <20261226-clk-exynos7-peric-mct-aud-v5-0-7487c87b6e8a@gmail.com>
In-Reply-To: <20261226-clk-exynos7-peric-mct-aud-v5-0-7487c87b6e8a@gmail.com>
To: krzk@kernel.org, conor+dt@kernel.org, s.nawrocki@samsung.com, 
 peter.griffin@linaro.org, cw00.choi@samsung.com, bmasney+clk@redhat.com, 
 robh@kernel.org, sboyd@kernel.org, jbrunet+clk@baylibre.com
Cc: linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 alim.akhtar@samsung.com, linux-clk@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-samsung-soc@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798285779; l=3826;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=RWrLtCHjAxPV8hiPuswlycHCpcldxFA0r4Ht7UjyC6U=;
 b=yxQOM3zQR34FvnZE0Ioyw1cfCeEmIovaUJ0QMw2aFw5BktAUVFKpf8cT/ACVjbLMfHSqN4A/Q
 w3w2voWq1gOAAeUWbvkdRIbcuTLpGquN+U4CjfnuAlU8UFig2cSxw7H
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

Both hardware bit assignments match Samsung's GPL universal7420 kernel
(drivers/clk/samsung/clk-exynos7420.c): pclk_mct uses
EXYNOS7420_ENABLE_PCLK_PERIS bit 5 (line 2343) and aclk_sramc uses
EXYNOS7420_ENABLE_ACLK_AUD bit 30 (line 3329), adjacent to aclk_dmac
at bit 31.

Link: https://github.com/project289/android_kernel_samsung_universal7420/blob/cfd6a2f80d15ff7b8e71a8a3c85b4d174c4bf378/drivers/clk/samsung/clk-exynos7420.c
Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
 drivers/clk/samsung/clk-exynos7.c | 14 ++++++++++----
 1 file changed, 10 insertions(+), 4 deletions(-)

diff --git a/drivers/clk/samsung/clk-exynos7.c b/drivers/clk/samsung/clk-exynos7.c
index f9622a9..7d4adfd 100644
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
@@ -861,6 +861,9 @@ static const struct samsung_mux_clock peris_mux_clks[] __initconst = {
 };
 
 static const struct samsung_gate_clock peris_gate_clks[] __initconst = {
+	/* Older DTs use the architected timer without an MCT consumer. */
+	GATE(PCLK_MCT, "pclk_mct", "mout_aclk_peris_66_user",
+	     ENABLE_PCLK_PERIS, 5, CLK_IGNORE_UNUSED, 0),
 	GATE(PCLK_WDT, "pclk_wdt", "mout_aclk_peris_66_user",
 		ENABLE_PCLK_PERIS, 6, 0, 0),
 	GATE(PCLK_TMU, "pclk_tmu_apbif", "mout_aclk_peris_66_user",
@@ -1292,7 +1295,8 @@ static const struct samsung_gate_clock aud_gate_clks[] __initconst = {
 			ENABLE_SCLK_AUD, 27, CLK_SET_RATE_PARENT, 0),
 	GATE(SCLK_I2S, "sclk_i2s", "dout_sclk_i2s",
 			ENABLE_SCLK_AUD, 28, CLK_SET_RATE_PARENT, 0),
-	GATE(0, "sclk_uart", "dout_sclk_uart", ENABLE_SCLK_AUD, 29, 0, 0),
+	GATE(SCLK_UART, "sclk_uart", "dout_sclk_uart",
+	     ENABLE_SCLK_AUD, 29, 0, 0),
 	GATE(0, "sclk_slimbus", "dout_sclk_slimbus",
 			ENABLE_SCLK_AUD, 30, 0, 0),
 
@@ -1301,7 +1305,8 @@ static const struct samsung_gate_clock aud_gate_clks[] __initconst = {
 	GATE(0, "pclk_wdt1", "dout_aclk_aud", ENABLE_PCLK_AUD, 22, 0, 0),
 	GATE(0, "pclk_wdt0", "dout_aclk_aud", ENABLE_PCLK_AUD, 23, 0, 0),
 	GATE(0, "pclk_slimbus", "dout_aclk_aud", ENABLE_PCLK_AUD, 24, 0, 0),
-	GATE(0, "pclk_uart", "dout_aclk_aud", ENABLE_PCLK_AUD, 25, 0, 0),
+	GATE(PCLK_UART, "pclk_uart", "dout_aclk_aud",
+	     ENABLE_PCLK_AUD, 25, 0, 0),
 	GATE(PCLK_PCM, "pclk_pcm", "dout_aclk_aud",
 			ENABLE_PCLK_AUD, 26, CLK_SET_RATE_PARENT, 0),
 	GATE(PCLK_I2S, "pclk_i2s", "dout_aclk_aud",
@@ -1312,6 +1317,7 @@ static const struct samsung_gate_clock aud_gate_clks[] __initconst = {
 	GATE(0, "aclk_smmu_aud", "dout_aclk_aud", ENABLE_ACLK_AUD, 27, 0, 0),
 	GATE(0, "aclk_acel_lh_async_si_top", "dout_aclk_aud",
 			 ENABLE_ACLK_AUD, 28, 0, 0),
+	GATE(ACLK_SRAMC, "aclk_sramc", "dout_aclk_aud", ENABLE_ACLK_AUD, 30, 0, 0),
 	GATE(ACLK_ADMA, "aclk_dmac", "dout_aclk_aud", ENABLE_ACLK_AUD, 31, 0, 0),
 };
 

-- 
2.98.0



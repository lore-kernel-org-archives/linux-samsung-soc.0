Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797757519;
	b=D30eQ6sQ7ePUPRVU5VsMZ/qlBRzuqzQs2IPR5NX0Ps7R4JNsjoJ8vjLoDXlJ4/1Hh2m+
	 mQndzeSyLCChwe75rDS8EnA9tBY+CZ8U2R5enVvEBet7du07fBx33n2UsMDqBLL1n8Xxb
	 QFwczBzZeYwbQHfjmkQurKvvoTByuFKeAHvB1J0q1BiM5EHCCXtIT22pHMArxHnXCmeDV
	 P9DYtqLZq7Byiib0inzx5vRJ3R858oMbT27pp88pJsOog503URTrOjv4TJn9X8BZ0ECHO
	 e6evo9lJZg6n0imAy0dBX3RKDHO8ri++gxFPikyDnvg0vCJTkUHc7J2VAFYA+/MNEIg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797757519;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=MZXaQ7lsHbYBWhT8ZmEKxrXpcxG7EYSorck5/EFQW1I=;
	b=umCl5hBH6K+A64lWaS6M5wWyT+vYBMHQtN/1Cy+/VULXAGlHGjzJzL+S0/SexGBbtUC8
	 vTwOTgz2xnnJNgFNmSvA+lV1i3dCtENhRac64n1b7cFx+eqfpF9VCW+fZTbzDOsrxtfRP
	 TCDUt6I1J40kjNYtDZx8IDVFDB890Hg3q9HUqFQDuLcyTI0jGizK+xtoLdPf0+y+qui4u
	 Nghrzx21RBcWNG+Dd1eH5K2ZHc/7tBGA3e9HkdTiMVAsmehk2TLPYOygkEb7Y36YrryE1
	 8Od9ORxLy3Y5AnqHdevtfI50XRtJXB/O7L6utpRPWzT9VAmhHcI2m9MmMoZbNXiCLJw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=as5dqCWk;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2242B606A325;
	Sun, 20 Dec 2026 09:05:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=as5dqCWk
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797757519;
	b=g//p4LWu2s2vzVd9So0PPa1wEituVgmq2LsEI/ONJBnCM/tnBYgnQf61JYtpHcA3rYFL
	 QgwM7v88TGJktdgoLTrmew6ZHZe0wiRPhUMNTcT09etu/LTEssbtTaCNIbWDk8DPOMe8t
	 X1kJJ/B4tdHJYKH74Q1yOQAk6W8kx4937FWkRRCiKVqdpCW8xEgPIGAQ08WJ5t7bVTalJ
	 arlEV4fWfdlo3zOvaP5hX7TsxvnUXWKhTPjAqPG4ibiS9qJFi3n+BDFf61NdW8m5gd+Y7
	 nSmwzcADPYSiRnMPOT6snKNULmyAHO/XaxH3MasosQOmo1smd9Hfem71+FA2yypTokA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797757519;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=MZXaQ7lsHbYBWhT8ZmEKxrXpcxG7EYSorck5/EFQW1I=;
	b=LjbrE+AbnAA7KCJw9UwPmVCi/OxA4VGpCmS/o4lwcEgIoAhw/1fH15fpYypGRP/Iujya
	 vtxyp5MHMtYKorMmVlmKR46Baq5pTfDR3Y3VJ76qIOTzSbbPQCY/0QQdQUT5y0Ot00NVi
	 hKOGsPgyjf+EFkLIE6lcSeay3BUxwfv9MY5bsnccfR1gOrb+7JmtA3jGxIw3a7T0CXf2t
	 rKDONaQkNr2JT1n4h7QBV/JyTxcwst2R/l4cqa9JyyVDF/nSLYpUGBxmTD4S14mBj/v1U
	 d8LvmuhoCtOcPkgMxa3xxo0IBo6y0ttX5pTRw2FYYv79tUTvvJsgUpGp0U7XGqcE1PQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 5B9321F000DA;
	Sun, 20 Dec 2026 09:05:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797757518;
	bh=MZXaQ7lsHbYBWhT8ZmEKxrXpcxG7EYSorck5/EFQW1I=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=as5dqCWkjXFzyQKmlsLylI9GASe9q4BX/Qd0d6rcl44qc8+v+EIgZKr8g9cuWalJz
	 1rISdW8aJvoouClfrdAsp9NzNvnozONMwAu29Yq/jRP9Cf4P4cTltbWslClPxv/JFp
	 +TwUUGP5LNIIAZaPYvzxxuJ0mfXnqG9tixsRAzZUse3UVrxytwCsoW+A1THrUoxcp3
	 38awHe7KuWfqXeBgQec4Z6uYwT4K5Td4eoAL9M0Ui7pI6CluJnaX14Z44twNwoMszA
	 uN5Cs0Wo5dE/O1CAAhzVvY7cDYOqVHeeNUxnGPrh64XMHsjYJeuWm0Un1GSpXURwsF
	 YtUmSTR0Uergw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id DD03A55BF6;
	Sun, 20 Dec 2026 09:05:17 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Sun, 20 Dec 2026 09:05:17 +0000
Subject: [PATCH 1/3] clk: samsung: exynos7: Keep the PERIC bus clocks
 enabled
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
Message-Id: <20261220-clk-exynos7-peric-mct-aud-v1-1-a3b2fd8d6c1c@gmail.com>
References: <20261220-clk-exynos7-peric-mct-aud-v1-0-a3b2fd8d6c1c@gmail.com>
In-Reply-To: <20261220-clk-exynos7-peric-mct-aud-v1-0-a3b2fd8d6c1c@gmail.com>
To: krzk@kernel.org, bmasney+clk@redhat.com, sboyd@kernel.org, 
 jbrunet+clk@baylibre.com, s.nawrocki@samsung.com, cw00.choi@samsung.com, 
 robh@kernel.org, peter.griffin@linaro.org, conor+dt@kernel.org
Cc: devicetree@vger.kernel.org, alim.akhtar@samsung.com, 
 linux-arm-kernel@lists.infradead.org, linux-clk@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-samsung-soc@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797757516; l=2646;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=/49w3ECMXd5DHBIZBEO254bnEKH+5K/Z+JkW7zj2qDs=;
 b=zh0gNb1jqgFG2Ln+VyMGshtJo1ip4yoNidT4qthgOiRWyWO6fHSsyt8fCMsKW/DN+XnxchrKG
 zjAmhyD48bdBEPOtTnQaB2PZU4A5b2CwKJGCR4TFcoFqX5W5z7F3l5q
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
Reply-To: jiangtianyou189@gmail.com
Content-Transfer-Encoding: 7bit

From: Jiang Tianyou <jiangtianyou189@gmail.com>

When a PERIC user mux selects its bus clock, releasing the last
peripheral clock (for example, when suspending a UART or I2C controller)
can propagate a disable to aclk_peric0_66 or aclk_peric1_66. The next
register access to that CMU can then hang. Skipping unused clock cleanup
alone does not prevent this last-user transition.

Keep both TOP0 gates critical, retaining rate propagation as for the
other bus clocks. Include their enable register in the TOP0 sleep state
so a restore also covers the two gates.

Fixes: 3f54fb1e09da ("clk: samsung: exynos7: Correct CMU_PERIC0 clocks names")
Fixes: 33b8b739ef5e ("clk: samsung: exynos7: Correct CMU_PERIC1 clocks names")
Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
 drivers/clk/samsung/clk-exynos7.c | 14 ++++++++++++--
 1 file changed, 12 insertions(+), 2 deletions(-)

diff --git a/drivers/clk/samsung/clk-exynos7.c b/drivers/clk/samsung/clk-exynos7.c
index fe0fa5b..527dc8e 100644
--- a/drivers/clk/samsung/clk-exynos7.c
+++ b/drivers/clk/samsung/clk-exynos7.c
@@ -264,6 +264,7 @@ static const unsigned long top0_clk_regs[] __initconst = {
 	DIV_TOP0_PERIC1,
 	DIV_TOP0_PERIC2,
 	DIV_TOP0_PERIC3,
+	ENABLE_ACLK_TOP03,
 	ENABLE_SCLK_TOP0_PERIC0,
 	ENABLE_SCLK_TOP0_PERIC1,
 	ENABLE_SCLK_TOP0_PERIC2,
@@ -334,10 +335,16 @@ static const struct samsung_div_clock top0_div_clks[] __initconst = {
 };
 
 static const struct samsung_gate_clock top0_gate_clks[] __initconst = {
+	/*
+	 * These clocks are required for CMU_PERIC0/1 register access.
+	 * Keep them enabled until runtime PM can manage these CMUs.
+	 */
 	GATE(CLK_ACLK_PERIC0_66, "aclk_peric0_66", "dout_aclk_peric0_66",
-		ENABLE_ACLK_TOP03, 20, CLK_SET_RATE_PARENT, 0),
+		ENABLE_ACLK_TOP03, 20, CLK_SET_RATE_PARENT |
+		CLK_IS_CRITICAL, 0),
 	GATE(CLK_ACLK_PERIC1_66, "aclk_peric1_66", "dout_aclk_peric1_66",
-		ENABLE_ACLK_TOP03, 12, CLK_SET_RATE_PARENT, 0),
+		ENABLE_ACLK_TOP03, 12, CLK_SET_RATE_PARENT |
+		CLK_IS_CRITICAL, 0),
 
 	GATE(CLK_SCLK_SPDIF, "sclk_spdif", "dout_sclk_spdif",
 		ENABLE_SCLK_TOP0_PERIC0, 4, CLK_SET_RATE_PARENT, 0),
@@ -840,6 +847,9 @@ static const struct samsung_mux_clock peris_mux_clks[] __initconst = {
 };
 
 static const struct samsung_gate_clock peris_gate_clks[] __initconst = {
+	/* Older DTs use the architected timer without an MCT consumer. */
+	GATE(PCLK_MCT, "pclk_mct", "mout_aclk_peris_66_user",
+	     ENABLE_PCLK_PERIS, 5, CLK_IGNORE_UNUSED, 0),
 	GATE(PCLK_WDT, "pclk_wdt", "mout_aclk_peris_66_user",
 		ENABLE_PCLK_PERIS, 6, 0, 0),
 	GATE(PCLK_TMU, "pclk_tmu_apbif", "mout_aclk_peris_66_user",

-- 
2.56.1



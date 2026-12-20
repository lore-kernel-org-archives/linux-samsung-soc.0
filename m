Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797757527;
	b=DtXN65/UCjg2XV7gPkwMc91/5U8PFgD1AHhL1Ecqg75b2ppE4hdNqQMhOtPx5y9VArb1
	 J+QxyWCNbsbC/N2lIplpb/5WjluBbF5bxfw5ANgV/vjl5sd/ejlFrJxZQIF8vzyGE8drT
	 lGPOA/zAsFxN5dS/61pcRlTpQigVuG0JUbOP7rhrPnFjrmz4aBWRsMJBeXAdJtIR4KpCh
	 CHEoQemmTpnqoiGP3tNSPzFMpeRD49+49N3N865TOCGQz0sIYj6KxEqCnJwzkN8kXP/5j
	 GPhw5b/sjlXh33E7cTZHJNcGUQSBCHAzEWu8rhsWLLXnlVX+EG/ndzGEXLSpbhdJakg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797757527;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ABNreCoflcGO+iYSFysiV6TVcSsJFmpyD5+QwYfaYBA=;
	b=oty2J6mZ/dYnmJH/nJPZ9Q2g7a76xhszxNf8JdjybM3GqXUSZMoIzL0LWMsCKW6DTCt5
	 hJdmf6F34e3aEVHlC044snPZC997N4qqabMFDhmVtYqSfX96JwGMZUXX9gDVRw9BZEJMr
	 5EhWRLAVQgD4/j/17pUPvH5y+UgdHAJdYF/L+/sYPriTdxUlpJUiRU5TV7w14VP2K/2JU
	 4eQnLyMixa8PJ6TzzV1Ip7SnECoPUvRN+xBCa3xEsqW9/DIrErcEXJFVDa6qA9qNNzEm8
	 4Cr36JdGDevLY6adPYr9betGimUeiKIuGqsFNnwAkVZawZz8z6Y2Z2+JTjnuWM/ZeKg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BJBzUBTJ;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0825606A33E;
	Sun, 20 Dec 2026 09:05:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BJBzUBTJ
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797757527;
	b=sG3B5HzKD00FOZMsd932lXDhOjn0K7JmEPzX7sNC/2eFpqlgBVQ86Cr8QkWp7spUZW00
	 TKZOlgQYb44rT/OWkATGifpmObCBg4tI0QyTudxta/sHhB8sHkkTrxCwpKrXegBWVxrI/
	 RLrD1VTmwCo1YusMor3KKnhwgVnAHhmHpip7vcL9SgNALHFMUweyRBMSa8VVSVh1WGcfA
	 Gem9xX6seYwhXtQ0kP8qpr/bcq29aMzHwdRCSJpPzr+tycz/MyraovuMws+9/EExW5o47
	 98W/yHMhOBgkUSBQGIdse2Dmab2AM6VvRbKqdBO5d6b9b8qA+UFxgrJiwmocgfl7emQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797757527;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=ABNreCoflcGO+iYSFysiV6TVcSsJFmpyD5+QwYfaYBA=;
	b=QxSxNLNrOVW9t1Y4Xbk+CsHihFHLPwYH/247xmrG9DM5wHtGcKpumFxrORgNOnIPwbIt
	 8u+GqDxArtr8iCFY5srMFY7A89S4UeucV1lAYuNkl5p0izhHHVkof6UKHADlh3hZHRvez
	 mdHhW/sBIptqtEZE91v/yEYr9lxTxE4GSR0DHkoCxzPI7jBFUeWVo37aLgmhZ58t5DSOT
	 NnYwujxBQAaxBQ0PKmlVDh0ioH7a7RXGIYSaovu41IjmFON/JC60qDNH9/mKW0VrDXNSe
	 qU4D+BeeJNI0f+hcmvaKO6psSRbJcdNFzJsLFG2PVV5gVLnnrqF7ahI0RgyOFpni2zw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id F29971F000DB;
	Sun, 20 Dec 2026 09:05:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797757527;
	bh=ABNreCoflcGO+iYSFysiV6TVcSsJFmpyD5+QwYfaYBA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=BJBzUBTJ/FRiktRy5CCoYlgFVw0rhDsCyVw2LIvCqhGUarHSsl0v9BHCagFvUjrvY
	 58HzEnZf/OKw5jfJfwybHZ7732kJA3mPut+eTKMkjJi3jl2/4KvwwQi4+PJoFKGclq
	 IhjOYfJCBAb4dWKs1JGl9wBNC6HDD2w9GLcvLA23c02uxcyTff2ux+knHWi/kS8H+D
	 OtG6ivVyAdUlcnDjkGwZ4HQ8+F8lvopfzKbe4NTM5gU69YYdMWC8mQzGK4xocN3QUr
	 nDA8vKD/wqB0JWSSxGVpwb2uF4qeGEfFWHYrJ63/6ylEfQ56SEertFQ2D6yM3k44Ps
	 ZssD77R7Y1f0w==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7B7CE55BFF;
	Sun, 20 Dec 2026 09:05:26 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Sun, 20 Dec 2026 09:05:26 +0000
Subject: [PATCH 2/2] mfd: exynos-lpass: Add Exynos7420 support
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
Message-Id: <20261220-mfd-exynos-lpass-exynos7420-v1-2-76a3c0d303cf@gmail.com>
References: <20261220-mfd-exynos-lpass-exynos7420-v1-0-76a3c0d303cf@gmail.com>
In-Reply-To: <20261220-mfd-exynos-lpass-exynos7420-v1-0-76a3c0d303cf@gmail.com>
To: robh@kernel.org, peter.griffin@linaro.org, lee@kernel.org, 
 krzk+dt@kernel.org, s.nawrocki@samsung.com, conor+dt@kernel.org
Cc: mfd@lists.linux.dev, linux-samsung-soc@vger.kernel.org, 
 alim.akhtar@samsung.com, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797757525; l=6123;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=C/zVFzcThLIKgfMEE29eZ1VvXOyh4ZW8cS7laoLcjy0=;
 b=iQAGLM683euRSyr7ujxonDsXiTcM+xgU37exJvVD7vxbGrbfOQqCPqYyfQGs9CFfZ6I/rLwK+
 qVWag7IcNLvAV1wZ7bSYICX3vmvvKImEfQmeQ63Ae7SvLlR6/UEFxGS
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
Reply-To: jiangtianyou189@gmail.com
Content-Transfer-Encoding: 7bit

From: Jiang Tianyou <jiangtianyou189@gmail.com>

Use the Exynos7420 LPASS v3.70.210 sequence from the Samsung
universal7420 audio driver. Enable DMAC and SRAMC, release memory before
I2S and DMA and leave UART alone. Route SlimBus and PCM to the CPU and
only SFR to the audio core. Keep the existing Exynos5433 masks and reset
order.

Acquire each set of clocks as a group. Do not touch LPASS registers if a
clock fails to start. Unwind failed initialization before enumerating
children and propagate errors on runtime resume. The Exynos7 AUD
provider supplies ACLK_ADMA and ACLK_SRAMC.

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
 drivers/mfd/exynos-lpass.c | 132 ++++++++++++++++++++++++++++++++-------------
 1 file changed, 95 insertions(+), 37 deletions(-)

diff --git a/drivers/mfd/exynos-lpass.c b/drivers/mfd/exynos-lpass.c
index 646bdb8..d8f80d1 100644
--- a/drivers/mfd/exynos-lpass.c
+++ b/drivers/mfd/exynos-lpass.c
@@ -50,39 +50,47 @@
 
-struct exynos_lpass {
-	/* pointer to the LPASS TOP regmap */
-	struct regmap *top;
-	struct clk *sfr0_clk;
+struct exynos_lpass_data {
+	const char *clk_names[2];
+	unsigned int num_clks;
+	u32 intr_ca5_mask;
+	u32 intr_cpu_mask;
+	u32 resets[4];
 };
 
-static void exynos_lpass_core_sw_reset(struct exynos_lpass *lpass, int mask)
-{
-	unsigned int val = 0;
-
-	regmap_read(lpass->top, SFR_LPASS_CORE_SW_RESET, &val);
-
-	val &= ~mask;
-	regmap_write(lpass->top, SFR_LPASS_CORE_SW_RESET, val);
+static const struct exynos_lpass_data exynos5433_lpass_data = {
+	.clk_names = { "sfr0_ctrl" },
+	.num_clks = 1,
+	.intr_ca5_mask = LPASS_INTR_SFR | LPASS_INTR_DMA | LPASS_INTR_I2S,
+	.intr_cpu_mask = LPASS_INTR_SFR | LPASS_INTR_DMA | LPASS_INTR_I2S |
+			 LPASS_INTR_UART,
+	.resets = { LPASS_I2S_SW_RESET, LPASS_DMA_SW_RESET, LPASS_MEM_SW_RESET,
+		    LPASS_UART_SW_RESET },
+};
 
-	usleep_range(100, 150);
+static const struct exynos_lpass_data exynos7420_lpass_data = {
+	.clk_names = { "dmac", "sramc" },
+	.num_clks = 2,
+	.intr_ca5_mask = LPASS_INTR_SFR,
+	.intr_cpu_mask = LPASS_INTR_SFR | LPASS_INTR_DMA | LPASS_INTR_I2S |
+			 LPASS_INTR_PCM | LPASS_INTR_SLIMBUS | LPASS_INTR_UART,
+	/* Release SRAM before the DMA controller can access it. */
+	.resets = { LPASS_MEM_SW_RESET, LPASS_I2S_SW_RESET, LPASS_DMA_SW_RESET },
+};
 
-	val |= mask;
-	regmap_write(lpass->top, SFR_LPASS_CORE_SW_RESET, val);
-}
+struct exynos_lpass {
+	struct regmap *top;
+	struct clk_bulk_data clks[2];
+	const struct exynos_lpass_data *data;
+};
 
-static void exynos_lpass_enable(struct exynos_lpass *lpass)
+static int exynos_lpass_core_sw_reset(struct exynos_lpass *lpass, u32 mask)
 {
-	clk_prepare_enable(lpass->sfr0_clk);
+	int ret;
 
-	/* Unmask SFR, DMA and I2S interrupt */
-	regmap_write(lpass->top, SFR_LPASS_INTR_CA5_MASK,
-		     LPASS_INTR_SFR | LPASS_INTR_DMA | LPASS_INTR_I2S);
+	ret = regmap_clear_bits(lpass->top, SFR_LPASS_CORE_SW_RESET, mask);
+	if (ret)
+		return ret;
 
-	regmap_write(lpass->top, SFR_LPASS_INTR_CPU_MASK,
-		     LPASS_INTR_SFR | LPASS_INTR_DMA | LPASS_INTR_I2S |
-		     LPASS_INTR_UART);
+	usleep_range(100, 150);
 
-	exynos_lpass_core_sw_reset(lpass, LPASS_I2S_SW_RESET);
-	exynos_lpass_core_sw_reset(lpass, LPASS_DMA_SW_RESET);
-	exynos_lpass_core_sw_reset(lpass, LPASS_MEM_SW_RESET);
-	exynos_lpass_core_sw_reset(lpass, LPASS_UART_SW_RESET);
+	return regmap_set_bits(lpass->top, SFR_LPASS_CORE_SW_RESET, mask);
 }
@@ -95,3 +103,36 @@ static void exynos_lpass_disable(struct exynos_lpass *lpass)
 
-	clk_disable_unprepare(lpass->sfr0_clk);
+	clk_bulk_disable_unprepare(lpass->data->num_clks, lpass->clks);
+}
+
+static int exynos_lpass_enable(struct exynos_lpass *lpass)
+{
+	const struct exynos_lpass_data *data = lpass->data;
+	unsigned int i;
+	int ret;
+
+	ret = clk_bulk_prepare_enable(data->num_clks, lpass->clks);
+	if (ret)
+		return ret;
+
+	ret = regmap_write(lpass->top, SFR_LPASS_INTR_CA5_MASK,
+			   data->intr_ca5_mask);
+	if (ret)
+		goto err_disable;
+
+	ret = regmap_write(lpass->top, SFR_LPASS_INTR_CPU_MASK,
+			   data->intr_cpu_mask);
+	if (ret)
+		goto err_disable;
+
+	for (i = 0; i < ARRAY_SIZE(data->resets) && data->resets[i]; i++) {
+		ret = exynos_lpass_core_sw_reset(lpass, data->resets[i]);
+		if (ret)
+			goto err_disable;
+	}
+
+	return 0;
+
+err_disable:
+	exynos_lpass_disable(lpass);
+	return ret;
 }
@@ -120,2 +161,3 @@ static int exynos_lpass_probe(struct platform_device *pdev)
 	void __iomem *base_top;
+	unsigned int i;
 	int ret;
@@ -126,2 +168,6 @@ static int exynos_lpass_probe(struct platform_device *pdev)
 
+	lpass->data = of_device_get_match_data(dev);
+	if (!lpass->data)
+		lpass->data = &exynos5433_lpass_data;
+
 	base_top = devm_platform_ioremap_resource(pdev, 0);
@@ -130,5 +176,8 @@ static int exynos_lpass_probe(struct platform_device *pdev)
 
-	lpass->sfr0_clk = devm_clk_get(dev, "sfr0_ctrl");
-	if (IS_ERR(lpass->sfr0_clk))
-		return PTR_ERR(lpass->sfr0_clk);
+	for (i = 0; i < lpass->data->num_clks; i++)
+		lpass->clks[i].id = lpass->data->clk_names[i];
+
+	ret = devm_clk_bulk_get(dev, lpass->data->num_clks, lpass->clks);
+	if (ret)
+		return dev_err_probe(dev, ret, "Failed to get LPASS clocks\n");
 
@@ -142,5 +191,12 @@ static int exynos_lpass_probe(struct platform_device *pdev)
 	platform_set_drvdata(pdev, lpass);
-	pm_runtime_set_active(dev);
+	ret = exynos_lpass_enable(lpass);
+	if (ret)
+		return ret;
+
+	ret = pm_runtime_set_active(dev);
+	if (ret) {
+		exynos_lpass_disable(lpass);
+		return ret;
+	}
 	pm_runtime_enable(dev);
-	exynos_lpass_enable(lpass);
 
@@ -166,5 +222,3 @@ static int __maybe_unused exynos_lpass_resume(struct device *dev)
 
-	exynos_lpass_enable(lpass);
-
-	return 0;
+	return exynos_lpass_enable(lpass);
 }
@@ -178,2 +232,6 @@ static const struct dev_pm_ops lpass_pm_ops = {
 static const struct of_device_id exynos_lpass_of_match[] = {
+	{
+		.compatible = "samsung,exynos7420-lpass",
+		.data = &exynos7420_lpass_data,
+	},
 	{ .compatible = "samsung,exynos5433-lpass" },

-- 
2.56.1



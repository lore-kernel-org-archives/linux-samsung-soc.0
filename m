Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797859665;
	b=19gW/eh4+2HIsYrNIQecPkIyW17Ii/dbeSXE+yHPLFf1U8oqTrsEocTYbCxwXxXexY03
	 A7UhWXrQDUqDOglJVnZoIfk3tSs97ZlwVhkXmbhmIa4JOdFvMQD0CLb3O8XvOywGp2Xis
	 ph4SDu0gQu+/YGF3Yf5J6pgw3oZ6HzlfR/OOdsWBeg9grgQeJ8VfrIu4juMgTNuXPT8aw
	 irdcyGPARd+S8ksWqEe2Iq6e/7W64cVrg255xWw1Vjc0eSzzte3X2VXmuLeD5W7Qe7ssK
	 AAHir9G1pJrbX14Pva1L/XPEO4rG3JXLzFBMq0/pwH+qrw39yX5un0hDf+WVanWsZoQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797859665;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2EIOZmsWWxgkIhdsRywoMnEdkxFZVaC5H3fueub10sY=;
	b=WnXJ8ABDjCq2mmpzc+TlDcg8/eGeRiqIpcWvVhA+ynflUs3NGuf4MSyhe7p3GBT6lX87
	 nosbSjADjba7KxfjTsp+oYzQMLV9UWczFhg1W8PBMWQRf2HMv76Hk+ttNCYWO7lZBs/x4
	 wc6HAnyiNe0K47kHLIF+pqyJs33r1dOEh2IW4NlqzKrOfgVLGFKRn35vZz5kL3O3EkloA
	 zvyh8HEe4op2u7Pjq8YDQH3AgSBWJEf69r6sXSpnmIg0Vqg22cUK5E9ao5DV0J9tJUjbw
	 C+5AmReTcrdgpKhI/7H0oxwteyrPRRxizW92eYN1rcwqfiEpJxE+N58xQ8AJ6Ko+HfQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eMriHgyI;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A91060A2608;
	Mon, 21 Dec 2026 13:27:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=eMriHgyI
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797859665;
	b=VYlRoY0FGzyOAsbP8KeLNGS9lKM9VWhOlxtpD3HNjimjamCR7xeGZ8GkIkMmhBXxHwBF
	 4upjgZujhfu8iQk3SE6yewUej1Qs1gIrJJS7l3xS+02KzOBv9VdaVxTgmFQmn+AWCl3Zr
	 xYppABwhFoXWdlapuzlkcSphKByp3eCeiOpSxpmNz3sZG/oMbcC5rIZ/ChOwkt1OeO4a6
	 KBfhPoFX2ZxFnfzV3ZIOt5R0n9lYZTRwZ0grQ7TTbmYPm78dSN2kblLx4dtqi5cguM1E4
	 7B0dmlcMrnZuvNxuUDruxPV9yliV14FeOuZLUyPJkoTctqOlVDKiZpYafqdsHqmzGkg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797859665;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=2EIOZmsWWxgkIhdsRywoMnEdkxFZVaC5H3fueub10sY=;
	b=g0PEGhERiQoFSCW/CSXSJcpyP7lUOZc9wqBHTq+Ow4W2EB/gQDIo/QQHFlt5qPEU+O4l
	 KDlTs5Y2JXXdLtOvOu+Fl5/8fcht5ZKPuwO6SVH3b8n+a7S5iY1UqEGqLh8068VVsu1CX
	 pgjGo7pPRKw70qHa9v6MISUdJz9rkBXWKxtSJBj+SNhT4y2WYPHO65b1bgcjRcc9FsYyI
	 o3qCZORt8KoPBl3C2eI32ip4ptyo2bluMaijrh/N3m634dgfGEwH9/Et4OzWRmEBAddVG
	 DcGXrAp4IcWEwWaiH+1TVAuSQvlCx5uyYzDXE0EYznh+6r7gdd2OoB4ShdNwxxCoI6g==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0E98E1F00AEC;
	Mon, 21 Dec 2026 13:27:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797859665;
	bh=2EIOZmsWWxgkIhdsRywoMnEdkxFZVaC5H3fueub10sY=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=eMriHgyISEgn5g2vHCvHSvPQs3O63dFWb9un1tHH4hBBoM/iWXsWaGJl6jqobyeSR
	 E5iUTzdGXsTvAKQUagrd9jzDNBoMAG/FxP9yRUxpeSGaqfnqcEYEY7apJL1F1K26Kr
	 bR29T4XE2vQoAZt+Axw+FdQlfdzjRiCIU8ouCsvV8wZnhKH+d1uKphH2mX7n0Jf3eX
	 NNUDYH2FZXR1JQRjesav2t93MsuLuC/G1nCDAlcfi+zjiTPDO2stcCJ9rDb4a3DPxj
	 F7oR4PCCwUhCBrXK5RnABW8awEiY7w7Pk/l8myF4rdZLsAjGmL2UT3T9aBOjYhbt2p
	 2cGcnFcusfgrQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 9241E562AA;
	Mon, 21 Dec 2026 13:27:43 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Mon, 21 Dec 2026 13:27:44 +0000
Subject: [PATCH v4 3/5] phy: samsung-usb2: Support additional clocks and
 rate checks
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
Message-Id: <20261221-phy-samsung-usb2-exynos7420-hsic-v4-3-322e6107aad7@gmail.com>
References: <20261221-phy-samsung-usb2-exynos7420-hsic-v4-0-322e6107aad7@gmail.com>
In-Reply-To: <20261221-phy-samsung-usb2-exynos7420-hsic-v4-0-322e6107aad7@gmail.com>
To: robh@kernel.org, s.nawrocki@samsung.com, krzk+dt@kernel.org, 
 vkoul@kernel.org, conor+dt@kernel.org, peter.griffin@linaro.org
Cc: linux-kernel@vger.kernel.org, alim.akhtar@samsung.com, 
 m.szyprowski@samsung.com, mani@kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 linux-phy@lists.infradead.org, devicetree@vger.kernel.org, 
 neil.armstrong@linaro.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797859661; l=4403;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=LIL9RouC75kHs02gYIoWdBr4pVhZTdHqCf9JD+C8DQU=;
 b=U3LchSZn6suKrHliGvbPxiqBcrBbU4msAsA6QaIrmjLCzNWpI9GGvGxMxarDHDMJhrXgR1Aqq
 Cmfpjsf2nbcCMmvBj6FNoR3s48bjrshZfOdtvPc8T/ccZWfwSWCEWwK
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
Reply-To: jiangtianyou189@gmail.com
Content-Transfer-Encoding: 7bit

From: Jiang Tianyou <jiangtianyou189@gmail.com>

Some PHYs need multiple bus gates and clock branches with a common
parent. Allow a SoC to request additional clocks in dependency order
and check the final rates after all rate changes. Enable the gates
before register access and unwind them if the power sequence fails.

Keep the two-clock path for configurations without extra clocks.

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
 drivers/phy/samsung/phy-samsung-usb2.c | 53 ++++++++++++++++++++++++++++++++++
 drivers/phy/samsung/phy-samsung-usb2.h |  8 +++++
 2 files changed, 61 insertions(+)

diff --git a/drivers/phy/samsung/phy-samsung-usb2.c b/drivers/phy/samsung/phy-samsung-usb2.c
index 1d2d364..f3bd1ed 100644
--- a/drivers/phy/samsung/phy-samsung-usb2.c
+++ b/drivers/phy/samsung/phy-samsung-usb2.c
@@ -15,6 +15,38 @@
 #include <linux/mutex.h>
 #include "phy-samsung-usb2.h"
 
+static int samsung_usb2_phy_enable_clks(struct samsung_usb2_phy_driver *drv)
+{
+	const struct samsung_usb2_phy_config *cfg = drv->cfg;
+	unsigned int i;
+	int ret;
+
+	if (cfg->ref_rate && clk_get_rate(drv->ref_clk) != cfg->ref_rate)
+		return -EINVAL;
+
+	for (i = 0; i < cfg->num_extra_clks; i++) {
+		unsigned long rate = cfg->extra_clks[i].rate;
+		struct clk *clk = drv->extra_clks[i].clk;
+
+		if (!rate)
+			continue;
+
+		ret = clk_set_rate(clk, rate);
+		if (ret)
+			return ret;
+	}
+
+	/* Check the final rates of all branches sharing a parent. */
+	for (i = 0; i < cfg->num_extra_clks; i++) {
+		unsigned long rate = cfg->extra_clks[i].rate;
+
+		if (rate && clk_get_rate(drv->extra_clks[i].clk) != rate)
+			return -EINVAL;
+	}
+
+	return clk_bulk_prepare_enable(cfg->num_extra_clks, drv->extra_clks);
+}
+
 static int samsung_usb2_phy_power_on(struct phy *phy)
 {
 	struct samsung_usb2_phy_instance *inst = phy_get_drvdata(phy);
@@ -36,6 +68,10 @@ static int samsung_usb2_phy_power_on(struct phy *phy)
 	ret = clk_prepare_enable(drv->ref_clk);
 	if (ret)
 		goto err_instance_clk;
+	ret = samsung_usb2_phy_enable_clks(drv);
+	if (ret)
+		goto err_extra_clks;
+
 	if (inst->cfg->power_on) {
 		mutex_lock(&drv->lock);
 		ret = inst->cfg->power_on(inst);
@@ -47,6 +83,8 @@ static int samsung_usb2_phy_power_on(struct phy *phy)
 	return 0;
 
 err_power_on:
+	clk_bulk_disable_unprepare(drv->cfg->num_extra_clks, drv->extra_clks);
+err_extra_clks:
 	clk_disable_unprepare(drv->ref_clk);
 err_instance_clk:
 	clk_disable_unprepare(drv->clk);
@@ -72,6 +110,7 @@ static int samsung_usb2_phy_power_off(struct phy *phy)
 		if (ret)
 			return ret;
 	}
+	clk_bulk_disable_unprepare(drv->cfg->num_extra_clks, drv->extra_clks);
 	clk_disable_unprepare(drv->ref_clk);
 	clk_disable_unprepare(drv->clk);
 	if (drv->vbus)
@@ -201,6 +240,20 @@ static int samsung_usb2_phy_probe(struct platform_device *pdev)
 		return PTR_ERR(drv->ref_clk);
 	}
 
+	if (cfg->num_extra_clks) {
+		drv->extra_clks = devm_kcalloc(dev, cfg->num_extra_clks,
+					       sizeof(*drv->extra_clks), GFP_KERNEL);
+		if (!drv->extra_clks)
+			return -ENOMEM;
+
+		for (i = 0; i < cfg->num_extra_clks; i++)
+			drv->extra_clks[i].id = cfg->extra_clks[i].name;
+
+		ret = devm_clk_bulk_get(dev, cfg->num_extra_clks, drv->extra_clks);
+		if (ret)
+			return dev_err_probe(dev, ret, "Failed to get PHY clocks\n");
+	}
+
 	drv->ref_rate = clk_get_rate(drv->ref_clk);
 	if (drv->cfg->rate_to_clk) {
 		ret = drv->cfg->rate_to_clk(drv->ref_rate, &drv->ref_reg_val);
diff --git a/drivers/phy/samsung/phy-samsung-usb2.h b/drivers/phy/samsung/phy-samsung-usb2.h
index e5d8832..446dfd6 100644
--- a/drivers/phy/samsung/phy-samsung-usb2.h
+++ b/drivers/phy/samsung/phy-samsung-usb2.h
@@ -35,6 +35,7 @@ struct samsung_usb2_phy_driver {
 	const struct samsung_usb2_phy_config *cfg;
 	struct clk *clk;
 	struct clk *ref_clk;
+	struct clk_bulk_data *extra_clks;
 	struct regulator *vbus;
 	unsigned long ref_rate;
 	u32 ref_reg_val;
@@ -54,8 +55,15 @@ struct samsung_usb2_common_phy {
 	char *label;
 };
 
+struct samsung_usb2_phy_clk {
+	const char *name;
+	unsigned long rate;
+};
 
 struct samsung_usb2_phy_config {
+	const struct samsung_usb2_phy_clk *extra_clks;
+	unsigned int num_extra_clks;
+	unsigned long ref_rate;
 	const struct samsung_usb2_common_phy *phys;
 	int (*rate_to_clk)(unsigned long, u32 *);
 	unsigned int num_phys;

-- 
2.56.1



Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797859666;
	b=oq2i2dgGalkfvsuY20MKOt2hofHmTBBEHbSma3+OflVaCwmhmqP67m0b+wlFGlinrqKJ
	 Rf6USijkA0yIe5hVSMQMWF+q/knVQp3nJHQbFKA6oVJApdCQEIE2ZHA4q3eMNfRPBIWJp
	 PItnvrcFfIQUdKvrw1dONY0NQP2BfsjyCLZsZBKLMPsBY355MnE39hdgC4dqk1T9UlaKA
	 iHd7amh2uvMrbMBaXvFeIn1zWanaIHt5yZBVjJNm6qkmQMmsqkyEYn7y1NzPvJU9A+aWi
	 eKvcR+CX4y6RfygVhaaharR+MTG0joEwEqLtaNWXnUbYcBPwpbSC0AR+TnX20MAk2vA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797859666;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=6hogvVwtgXuk4H2hGAeK39D6bHMC4yCFOPOAzq3hseE=;
	b=wYu/pxouM30+OmlsgWlOEs4hZ23OMkCKQ+laZ4Tj0Qz4vWjT41HGumnGuNijZHrJk7Rx
	 qjedfgdgYfCuoT9eumspiokcGdIqXK9OXNvTG8wrnVst2j0EuoO+mALjaBC/g0QUDLgkC
	 Z5t6btYcRE6LxHF6kvsBqR+1F+8ZlmchKVt0HRLTMz9j/KG29mqz4nrxWhP+mYEuM0qSv
	 EaAC621vdkbd/qe2TW4CMik4r5zyKNgaBCzKOObSuQJbO7sYsO9tqd8PsgJXe1oZjkV0w
	 4mboCN99iBPmjrCHoABPRjAnrZw7aSVOkPcGuKRfdkN/b7nW/ZQmbGZ7Zat6yxMyuug==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oH7YOonm;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 587E8606A6AB;
	Mon, 21 Dec 2026 13:27:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=oH7YOonm
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797859666;
	b=ERRlmgrM8mZHrc417w/21AXUTUhfQe5CrTpceeJT4qsp+QVvtqHDt1V/F1Z0yBTiFgN7
	 G8GDRzFuPgM3fXQEitkvvcvkU9z52gg1ohNiBYGOyRWTCGaHGbVYYBcDrkQWHiNLn41Uc
	 8FcLMfipsPi/OtoAXPk7bUd9G2Z6KF7rBrrYNoHDAluL6hmQqH3C2HDtcbGV5mzBBa9vk
	 Z8CD6r3+7gu6Ikv1cWI38Ljf7RNvizfEoVWREFMlhmh52AHXpjqc2ttAMCkJ07zE3RE4E
	 RCIfJPJnGW4/a2kphH/K+rtEMFElWwMM7oNhq2QW2uBB5zkhQoINl4CFwKJoEI7amnA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797859666;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=6hogvVwtgXuk4H2hGAeK39D6bHMC4yCFOPOAzq3hseE=;
	b=SczdIhBQQIrGLHqhV0sEL4Wh1JqPlR8SVH5UpdeNdab0MUFqsmrLKR07N/EBmwA2NlEA
	 R1OmAlEM+UIchrkosjhoOajR7cKIHz5uLtLjkW4l7ugRuURG9qmcyEkohumcaqPiOcIKh
	 o6Jdcbj7xmUKPZzP7NINdJI8NCGZHWp77AYk1FXJe5FkVYzkevx2BS05SKwsLz8IEyOdW
	 MV/WT9XhjO8HdX3VlWKxo7mjEj6lVQXJMdRqtllNpE/Pny2jzu6zwYj9sA7Whs6KOMVWA
	 EzLETmPDxdhknc2kGMJdts6f1jDWZVQA2cVInN+hmYCvSwf9edCjRLpxkT1zZq6yKNQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 45C541F01546;
	Mon, 21 Dec 2026 13:27:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797859666;
	bh=6hogvVwtgXuk4H2hGAeK39D6bHMC4yCFOPOAzq3hseE=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=oH7YOonmwpAGIC57yaj09j4d9yvofJP/rFPTIqb9Wj1keO0O/ohevTqII34lxlmsn
	 gbVdAvgW0xzEsZpu+i/dO3+5qzHXZ+M9pw+oJsrrgdyTKBudgGqt9+DMF4EHBQKjTs
	 GsN1Zkim7j20vqJZqPqlpna9reEM0RDn4qL6HXUrVivP6Fe/I7DVs67mGcWRKZxclO
	 oyzGEtldqjsfkEOLBrGNcxBaZqQtxMTsMB5XnNiZnHeL4mrv62GwvHdgvsv3bi2UUs
	 H/ezl6P9BC5SxTNSALppQS/b7mThf37eVzEsf6gL8iG6PMISEHDAgBga/RfCvUC35d
	 6JU1zhKKizePA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id C980B562AE;
	Mon, 21 Dec 2026 13:27:43 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Mon, 21 Dec 2026 13:27:45 +0000
Subject: [PATCH v4 4/5] phy: samsung-usb2: Allow internal links without
 VBUS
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
Message-Id: <20261221-phy-samsung-usb2-exynos7420-hsic-v4-4-322e6107aad7@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797859661; l=1672;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=/PA9A60WdtSfXQeBsfKik8mhwLCDXjvT1xtm24kRFgM=;
 b=CYdHR0Ao4AvtGa5ExM5WnQRV8YvMO/oNYhxPb1OyCeY9iysYDLUbO3lH04ThoCvYtu5lZG1ct
 U3km26+FP6fBpdARWMI9RFGy2Dy2RNCJSmkZ1iI8lgQKfKrq9B+c8+z
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
Reply-To: jiangtianyou189@gmail.com
Content-Transfer-Encoding: 7bit

From: Jiang Tianyou <jiangtianyou189@gmail.com>

An internal HSIC link has no VBUS supply. Let the SoC configuration
skip acquiring a regulator for such a link. Leave the existing VBUS
lookup and deferred probe handling in place for external ports.

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
 drivers/phy/samsung/phy-samsung-usb2.c | 14 ++++++++------
 drivers/phy/samsung/phy-samsung-usb2.h |  1 +
 2 files changed, 9 insertions(+), 6 deletions(-)

diff --git a/drivers/phy/samsung/phy-samsung-usb2.c b/drivers/phy/samsung/phy-samsung-usb2.c
index f3bd1ed..014b982 100644
--- a/drivers/phy/samsung/phy-samsung-usb2.c
+++ b/drivers/phy/samsung/phy-samsung-usb2.c
@@ -261,12 +261,14 @@ static int samsung_usb2_phy_probe(struct platform_device *pdev)
 			return ret;
 	}
 
-	drv->vbus = devm_regulator_get(dev, "vbus");
-	if (IS_ERR(drv->vbus)) {
-		ret = PTR_ERR(drv->vbus);
-		if (ret == -EPROBE_DEFER)
-			return ret;
-		drv->vbus = NULL;
+	if (!cfg->no_vbus) {
+		drv->vbus = devm_regulator_get(dev, "vbus");
+		if (IS_ERR(drv->vbus)) {
+			ret = PTR_ERR(drv->vbus);
+			if (ret == -EPROBE_DEFER)
+				return ret;
+			drv->vbus = NULL;
+		}
 	}
 
 	for (i = 0; i < drv->cfg->num_phys; i++) {
diff --git a/drivers/phy/samsung/phy-samsung-usb2.h b/drivers/phy/samsung/phy-samsung-usb2.h
index 446dfd6..2462bf3 100644
--- a/drivers/phy/samsung/phy-samsung-usb2.h
+++ b/drivers/phy/samsung/phy-samsung-usb2.h
@@ -67,6 +67,7 @@ struct samsung_usb2_phy_config {
 	const struct samsung_usb2_common_phy *phys;
 	int (*rate_to_clk)(unsigned long, u32 *);
 	unsigned int num_phys;
+	bool no_vbus;
 	bool has_mode_switch;
 	bool has_refclk_sel;
 };

-- 
2.56.1



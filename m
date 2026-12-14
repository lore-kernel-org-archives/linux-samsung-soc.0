Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253399;
	b=YVt246oBRCIaxg6X9RF6gf5/C6faNop0h13SiCO6KnA4+/nnzfbbtNhy33cGkaYnXkBs
	 mVoshwksJhuNBfCSQ38CTWdgs5sYe+LGhMDIr9of/kK+VaFyGviyQx8ZhoB9PgT7m1son
	 MiBUiq7aqAuK0AOyjaCYRefDK8HyiwQxd7N0NNqyImHVbK6PUK+SICOXc3l4EnSme/Wxc
	 mEPHj/XGub3UxS24xZYXLddSBxPxktqYG0TMYtb3M0b/mem8v+g9i5xtGAuV934dQmy67
	 2jjnCxOORShIua0BUEc0wBvce2otqa4C05cDZcLkK0HyqdD8H41BUpH+T0PRXnRvOLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253399;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=wlBlkIdrd6UrKXG/7DSfUpZ4cnAKVLKr44/m9mfBfZo=;
	b=yyKJ04FcPiSjqlKj9gDnBy3qmRV7E2X6+UiA4jGuHiwQ+2AofZL2Xd2NyVEzg2M+CP3I
	 Q1QNY6Vb6/ZwB9BRK13I44WHHExKFy3bhW0R5O2pGw9Ib1RvBm77foAJTqgfCMHyF3ufp
	 akVr+I2iUtc1GICgiiiUpviDT0O+dVUohGsLvbdOFFBBUYXeggiBt4nUarnj/qTEO9ciw
	 mt2m2Py+8lt58US7C9QHittpv4u9IsCKVzG15mK5RD+6f2W2qvt1FABVYVwh+MReSErzp
	 ljiT+QQxMI7eWS7p67vtoVYN9Jo+WIE3bY9DZHkGU84KbufuvvJtsstEuJZSahB191w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iSC1dugD;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1EAE606A329
	for <linux-samsung-soc@vger.kernel.org>; Mon, 14 Dec 2026 13:03:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A1EAE606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=iSC1dugD
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f03f3631b2so17039725ad.2
        for <linux-samsung-soc@vger.kernel.org>; Mon, 14 Dec 2026 05:03:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797253398; x=1797858198; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wlBlkIdrd6UrKXG/7DSfUpZ4cnAKVLKr44/m9mfBfZo=;
        b=iSC1dugD2FG9MHfgMop1NlpJ1HCP2l7+xvytpPTD/T295nKUv1e5cqTfjBM0VaYBH7
         rxuuzeaasQ0I/jL8CsK83vSRfYU7uFJwwJY9mRt6vccAY5RYc0uCUrLDjPvXBr8/JW0N
         RU3O0YCCaxUKckQYdMwOdzjle3gX/YW/MiJ/0EQzxGF5/KeSYuP+PhfwY+Lygv6WHycs
         wWhXir48SekJbjGlry8RfH43ooHL551uPYX7Jva8ezRuro409CRtoBQ218YtxBAsoYrV
         lvFQ7cDjvfu0E2g31/DtLvINmfDeKPSi7uNy9gSdhz3ElkgowVWkMoq3ntz/ZRvv1rHt
         gDPA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797253398; x=1797858198;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wlBlkIdrd6UrKXG/7DSfUpZ4cnAKVLKr44/m9mfBfZo=;
        b=idEEVtMMrTJiV6W9fXDnYZhezNcxIiyB8r7E7MFDUiTZUvTd9DmYmnl7jafFhFmqjd
         rCd559gaWQw42pJ5r+3qvSj61l4DbiAXYK7tT7/l3B2E3J9nBM7OpPOajB8X2DsmMmes
         H49YsOPn/LOqCBI4/mRRpoI8ABKCDOkSsB2T0RU9QXaHdGrv4XuYF3wx57ojSTDmtcSo
         ihVU5ob3m2UmX+BaK8tAb9CrNUyyjh8lObXpWdYpgCXU5zcZH0KBgsWZlH/d0md7FlN9
         mt3nIIz8cm7AQD0P9GgrD6MeRM6dGGrmEBqiBGCqGVcse4reXRdpJ+4YmJaQJKE37vFd
         KVEA==
X-Forwarded-Encrypted: i=1; AL+hErHb0JLHTlHqd+XFuI3wVB84e1XuCKtrvS2d0fOKGQueX6crmArj30iIYxiXGW8dZcyTciqvG1uFP4i6SEbkFPxzUA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGnManFruCvnKcKqtyoNEVQQS+OlSC8laaJm4VEpCyrtXpJ8Mef
	DKhiOsZ85ZwOG17xXezo6iuOjZQT8tiqRLbXVbw4/+wrzFXu4hy3fSSv5ko2nkBH
X-Gm-Gg: AZFdTZeg6u05UHqWb1OVJ4U/Vmc9F4yBjmejKGJvzwBjoE82kOmfMnuiMor6Tgb40pJ
	mQ4KDj0lbIj2dVspkgzlFiTeSdeJOPspBwJs8kmWLSyFVEgU84NLFXPKm7mquBs/CasFj8WnVgB
	A8xwoZNti1cTHTN06F2uvvimS4+ZTl9y/ZwDV878xIUp8oWgF/mz4gN2wO08xIfN1d46UtwJmE5
	iVmO+qsbY5wZnJEsGnMc2oiCEivMi4dbFMdZZncRihS3Zo8l7jwY976uOWgXZgUId66qJgdlV7I
	ORj8AqqrNb+3XvuxXV20vtxJAIYL+r9sT9iK1egpCywuOjWygmXs9QI4Z3o83yWCnns09lxvPVR
	iZ77frzMX5IGR5CHOq+oWCi5da5jPKS58VwbHEzl2d/10FXnjYY8+glbtq6LS9X24F4uXQVRCkJ
	6yEGDUw4roFY8ARRH6oYhpgShYPW4oW7yHAMBaKg3c+CAjwaWqgkNukERfYeMeImYtZy8H5iXla
	b4Mpcu2AfshmiIsMgl1BmitkrwRocYQKgzuxKU+g/IVZzjktRt7B5zWsI2+YbuXe4qeHOQq+XEH
	ui38BDu8OoakrCwyYR8CULCaToE=
X-Received: by 2002:a17:903:32c5:b0:2ef:e864:e0fe with SMTP id d9443c01a7336-2f49f528743mr50776435ad.25.1797253397709;
        Mon, 14 Dec 2026 05:03:17 -0800 (PST)
Received: from [127.0.1.1] ([182.220.65.167])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b307863fsm43667745ad.18.2026.12.14.05.03.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 05:03:16 -0800 (PST)
From: Chanho Park <parkch98@gmail.com>
Date: Mon, 14 Dec 2026 22:02:51 +0900
Subject: [PATCH 6/6] scsi: ufs: exynos: Fix Auto v9 PCS lane programming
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
Message-Id: <20261214-exynosautov9-ufs-host-v1-6-e191348a384b@gmail.com>
References: <20261214-exynosautov9-ufs-host-v1-0-e191348a384b@gmail.com>
In-Reply-To: <20261214-exynosautov9-ufs-host-v1-0-e191348a384b@gmail.com>
To: Alim Akhtar <alim.akhtar@samsung.com>, 
 "Martin K. Petersen" <mkp@kernel.org>, 
 "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>
Cc: Peter Griffin <peter.griffin@linaro.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>, Bart Van Assche <bvanassche@acm.org>, 
 linux-scsi@vger.kernel.org, linux-samsung-soc@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-kernel@vger.kernel.org, 
 Chanho Park <parkch98@gmail.com>
X-Mailer: b4 0.16.0

The physical Auto v9 host uses standard M-PHY selectors. With the
broken RX selector quirk set, the RX loop sends local DME_SET
commands with selectors 0 and 1 instead of 4 and 5 on a two-lane
link. Drop the quirk for this host so the existing lane loops select
the appropriate RX and TX lanes.

Round the PCS clock period to the nearest nanosecond, with ties
rounded down. At 166562500 Hz, rounding up programs 7 ns instead of
6 ns. Calculate the line-reset counts using 64-bit arithmetic.

The PCS override is shared by all lanes on the host. Link recovery
can run during resume, so hold the host's PHY lock while the
override is open. On a DME error, stop programming lanes, attempt
to close the override and return the first error.

Fixes: cc52e15397cc ("scsi: ufs: ufs-exynos: Support ExynosAuto v9 UFS")
Signed-off-by: Chanho Park <parkch98@gmail.com>
---
 drivers/ufs/host/ufs-exynos.c | 118 +++++++++++++++++++++++++++++-------------
 1 file changed, 81 insertions(+), 37 deletions(-)

diff --git a/drivers/ufs/host/ufs-exynos.c b/drivers/ufs/host/ufs-exynos.c
index 0424edede80d..030457e6365c 100644
--- a/drivers/ufs/host/ufs-exynos.c
+++ b/drivers/ufs/host/ufs-exynos.c
@@ -295,58 +295,103 @@ static int exynos_ufs_get_available_lanes(struct exynos_ufs *ufs)
 	return 0;
 }
 
-static int exynosauto_ufs_pre_link(struct exynos_ufs *ufs)
+static int exynosauto_ufs_config_pcs(struct exynos_ufs *ufs)
 {
 	struct ufs_hba *hba = ufs->hba;
-	int i, ret;
-	u32 tx_line_reset_period, rx_line_reset_period;
-
-	ret = exynos_ufs_get_available_lanes(ufs);
-	if (ret)
-		return ret;
+	u32 tx_line_reset_period, rx_line_reset_period, period;
+	int i, ret, err;
 
-	rx_line_reset_period = (RX_LINE_RESET_TIME * ufs->mclk_rate) / NSEC_PER_MSEC;
-	tx_line_reset_period = (TX_LINE_RESET_TIME * ufs->mclk_rate) / NSEC_PER_MSEC;
-
-	unipro_writel(ufs, get_mclk_period_unipro_18(ufs), COMP_CLK_PERIOD);
+	/* The V9 PCS period rounds half-nanosecond ties down. */
+	period = (NSEC_PER_SEC + (ufs->mclk_rate - 1) / 2) / ufs->mclk_rate;
+	rx_line_reset_period = div_u64((u64)RX_LINE_RESET_TIME * ufs->mclk_rate, USEC_PER_SEC);
+	tx_line_reset_period = div_u64((u64)TX_LINE_RESET_TIME * ufs->mclk_rate, USEC_PER_SEC);
 
-	ufshcd_dme_set(hba, UIC_ARG_MIB(0x200), 0x40);
+	/* Keep another link startup from closing the override mid-sequence. */
+	guard(mutex)(&ufs->phy_lock);
+	ret = ufshcd_dme_set(hba, UIC_ARG_MIB(0x200), 0x40);
+	if (ret)
+		goto disable_override;
 	for_each_ufs_rx_lane(ufs, i) {
-		ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(VND_RX_CLK_PRD, i),
-			       DIV_ROUND_UP(NSEC_PER_SEC, ufs->mclk_rate));
-		ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(VND_RX_CLK_PRD_EN, i), 0x0);
+		ret = ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(VND_RX_CLK_PRD, i),
+				     period);
+		if (ret)
+			goto disable_override;
+		ret = ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(VND_RX_CLK_PRD_EN, i), 0x0);
+		if (ret)
+			goto disable_override;
 
-		ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(VND_RX_LINERESET_VALUE2, i),
-			       (rx_line_reset_period >> 16) & 0xFF);
-		ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(VND_RX_LINERESET_VALUE1, i),
-			       (rx_line_reset_period >> 8) & 0xFF);
-		ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(VND_RX_LINERESET_VALUE0, i),
-			       (rx_line_reset_period) & 0xFF);
+		ret = ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(VND_RX_LINERESET_VALUE2, i),
+				     (rx_line_reset_period >> 16) & 0xFF);
+		if (ret)
+			goto disable_override;
+		ret = ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(VND_RX_LINERESET_VALUE1, i),
+				     (rx_line_reset_period >> 8) & 0xFF);
+		if (ret)
+			goto disable_override;
+		ret = ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(VND_RX_LINERESET_VALUE0, i),
+				     (rx_line_reset_period) & 0xFF);
+		if (ret)
+			goto disable_override;
 
-		ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(0x2f, i), 0x79);
-		ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(0x84, i), 0x1);
-		ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(0x25, i), 0xf6);
+		ret = ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(0x2f, i), 0x79);
+		if (ret)
+			goto disable_override;
+		ret = ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(0x84, i), 0x1);
+		if (ret)
+			goto disable_override;
+		ret = ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(0x25, i), 0xf6);
+		if (ret)
+			goto disable_override;
 	}
 
 	for_each_ufs_tx_lane(ufs, i) {
-		ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(VND_TX_CLK_PRD, i),
-			       DIV_ROUND_UP(NSEC_PER_SEC, ufs->mclk_rate));
+		ret = ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(VND_TX_CLK_PRD, i),
+				     period);
+		if (ret)
+			goto disable_override;
 		/* Not to affect VND_TX_LINERESET_PVALUE to VND_TX_CLK_PRD */
-		ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(VND_TX_CLK_PRD_EN, i),
-			       0x02);
+		ret = ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(VND_TX_CLK_PRD_EN, i),
+				     0x02);
+		if (ret)
+			goto disable_override;
 
-		ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(VND_TX_LINERESET_PVALUE2, i),
-			       (tx_line_reset_period >> 16) & 0xFF);
-		ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(VND_TX_LINERESET_PVALUE1, i),
-			       (tx_line_reset_period >> 8) & 0xFF);
-		ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(VND_TX_LINERESET_PVALUE0, i),
-			       (tx_line_reset_period) & 0xFF);
+		ret = ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(VND_TX_LINERESET_PVALUE2, i),
+				     (tx_line_reset_period >> 16) & 0xFF);
+		if (ret)
+			goto disable_override;
+		ret = ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(VND_TX_LINERESET_PVALUE1, i),
+				     (tx_line_reset_period >> 8) & 0xFF);
+		if (ret)
+			goto disable_override;
+		ret = ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(VND_TX_LINERESET_PVALUE0, i),
+				     (tx_line_reset_period) & 0xFF);
+		if (ret)
+			goto disable_override;
 
 		/* TX PWM Gear Capability / PWM_G1_ONLY */
-		ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(0x04, i), 0x1);
+		ret = ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(0x04, i), 0x1);
+		if (ret)
+			goto disable_override;
 	}
 
-	ufshcd_dme_set(hba, UIC_ARG_MIB(0x200), 0x0);
+disable_override:
+	err = ufshcd_dme_set(hba, UIC_ARG_MIB(0x200), 0x0);
+	return ret ? ret : err;
+}
+
+static int exynosauto_ufs_pre_link(struct exynos_ufs *ufs)
+{
+	struct ufs_hba *hba = ufs->hba;
+	int ret;
+
+	ret = exynos_ufs_get_available_lanes(ufs);
+	if (ret)
+		return ret;
+
+	unipro_writel(ufs, get_mclk_period_unipro_18(ufs), COMP_CLK_PERIOD);
+	ret = exynosauto_ufs_config_pcs(ufs);
+	if (ret)
+		return ret;
 
 	ufshcd_dme_set(hba, UIC_ARG_MIB(PA_LOCAL_TX_LCC_ENABLE), 0x0);
 
@@ -2261,7 +2306,6 @@ static const struct exynos_ufs_drv_data exynosauto_ufs_drvs = {
 				  UFSHCD_QUIRK_SKIP_DEF_UNIPRO_TIMEOUT_SETTING,
 	.opts			= EXYNOS_UFS_OPT_BROKEN_AUTO_CLK_CTRL |
 				  EXYNOS_UFS_OPT_SKIP_CONFIG_PHY_ATTR |
-				  EXYNOS_UFS_OPT_BROKEN_RX_SEL_IDX |
 				  EXYNOS_UFS_OPT_NO_RX_SYNC_MASK |
 				  EXYNOS_UFS_OPT_HCI_NEEDS_CORE_CLK,
 	.iocc_mask		= UFS_EXYNOSAUTO_SHARABLE,

-- 
2.43.0


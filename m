Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253389;
	b=pkkHoMor81UhlplRQIovc1g/aFet5fm5fMD1sE/7eLw4VmfkBo3kKM5ogVOT6Zb6PqPQ
	 onGSSkDkjxSDz9v2seLy1c1FouUyRmlEVHzOFrlvS3jnRHzgkLn3QwsA9bULmxlxJ5fYy
	 ByHFP4q30wIzmzhEk35xdSJ1tr7UJ1937ETJVzqIS+u2/kd2vYi1KRzQfIxd+GgDyh+iH
	 uuqEBxyu6/6dowFAQhl3asAb4M55I53RZwFwoobwggI80KvAFH6CwPqw7yCygafxAnqsL
	 w1gJl5ApC3P9g18zj4JqY645NQmPk8i6LOVVbTtYMpGAL/XWbfrAW7Iz7P8dpFAjsvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253389;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=cWb9oK4O39m2KQ1XZckXG4S3+w3wbKTqAbXja3pSLtM=;
	b=MVKgi5yvPBJmcghDfRq3VS/kNIVn6CnzDREPYdoIVJ3ahL2smx7CZmW/D98vTKiFRVhd
	 ueVj02oDr3CcvO2/lwGO9Ojnomu/H1BwFBs9vJqpWNIxGLpKqPuOI/bXUKpH6rplsFqG9
	 HU1iRRnk2des2emTonjj0BkWElN/a3s1W4IcdHnNUHLoNmGnLoeX661gwKr9QVqcJwRqe
	 Z9GIpg3YnulMdH5X1ZT/Ltp2bNmsOOHO3gh54ZSfDVPZhJtOubRWLN6Yz0kul/WeJYLmy
	 b3zgs0T/GkRXGVosjqLY/q+sYwpIWFnbWHBz7odWkRGk93QICSumBCGszEByZMdnPWg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NDmOsFit;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A675B606A327
	for <linux-samsung-soc@vger.kernel.org>; Mon, 14 Dec 2026 13:03:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A675B606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=NDmOsFit
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2f49818eabfso23127885ad.0
        for <linux-samsung-soc@vger.kernel.org>; Mon, 14 Dec 2026 05:03:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797253387; x=1797858187; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cWb9oK4O39m2KQ1XZckXG4S3+w3wbKTqAbXja3pSLtM=;
        b=NDmOsFitRey9nnAld5o0+psFAbDhDf5og2sQ+z2BaIsx1fLpOCRObtPWCajZ5RXbAQ
         GG9ARlJvNeTILUsnhj2rNYdq71zjkpNPxtNw6lT1p4JgpXFaPVZFhN7i1AtK2Fr4yydz
         8eJny+uRYVWzZj72Q0nvD3YXloQAkQXV3cOefz/z4QkOAc248KrTWWHWe55uR3ubgr/c
         L5J9GGK2f2yRV13Do5b+vrxFbWZ1sXmHJy14o+PVqjPfTtg1YIeZfZbGoe8nUIQZQp1h
         NRsYqj0ZVg2BkQ8AnOxCKoiXTL4WFIalnyLy4tqH/5Tie2DahJuhQUhBLgribAK/sUvf
         ZFrg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797253387; x=1797858187;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cWb9oK4O39m2KQ1XZckXG4S3+w3wbKTqAbXja3pSLtM=;
        b=j1vGN7RIbm/PHh45Y3fjO87sdIZOguioYJm5nCxK1C1IJQP2imevJFxfLxHJzdh5f6
         eIIKXRzFWuKIGgogfU6t/BO66KbyPuncdytmNkoNTt6AEdm1L3pesd1SjKlIihXpWvtR
         GJZw+UF3LIr5aFyMwzYjZzbLaYTecxYswEOFdp0KvyzXHibYeW6qDInLZ0wS89KzewtU
         QYVcb8pe9vAtb61a4EP/eNLZ9dQ1bpw2PqvEQcEbJZzLA4Iy7fZCKSp+sVXLR9OQAUzO
         PUmlVlC684A3iSBu/+AvxsUlq90/MemGy1G3sIul54vbz+IAmITqTwIdmg5DKCraqiy2
         lIyA==
X-Forwarded-Encrypted: i=1; AL+hErEXVIU8EnDuo3B2ytHE3WVJQ3BBfChYPcc95l2ucoz61pCro2sz71Sk07slPkbYek9j8kn9kJTLqSP/J5LIikYGlg==@vger.kernel.org
X-Gm-Message-State: AB4q+uGGMe0uYytSruolulhJl4yEgzpBm4sz2u1ke5m3pA0ra4xLVb0k
	bnh/Y1Fg5ki/bofw4HOmsss3Zlac03ZctIoe/XVSgT68tS7x5ATKTtthUVv99xUv
X-Gm-Gg: AZFdTZc034VtwFtU4KUgScVfI2qA09AlTe/uPOMvxN/0pr06FK7r8y9AiVKSxoZCnXM
	Twl0nJtY2OoKe+wfZi3/SkfwsOdrCy5XH8YcJbeyW6JwwfkkCoV25YCS/688Uj7tDnzH1/pdiqI
	Dj1BfgEtESUF8cdK8KIT1jzpSCOvpIEZoKHpfkVVMAIbFPJyrPbYD4+uPTDwoHK1UJ6hK/tgAPc
	bHLoPrYvFWI4VmNVZxwhfYzv5jiAQP8OgjiZlBaiPwtKciGFj75sT8VCpWuanVuFO0+vB/naQOU
	sVi1Qnpe077CBmnsfVSxxQjROhJhjslE0KOufIpf36YwUdnBMrqXSXN9T1AW+wTU8EPOqr6fv9d
	lgxl3g3nrRrNDVOy6VN3VXm360GDus5IFOEq2u0A7kdKn2PSUwBHo/zeladY96UcCg15CAbUeDj
	BUB6eOgcybx/7/Up42nHVwbIvpikaMJpFJSfT72Zu1BQoP8hcoKIjDsc392p3Ax6YZk0d1ThEL8
	TMM7E8aWe4UriVbkfQC4OcktVDeB7pknDBQlb+ieiEWlszTL4eoZXpopMuBFFM8u3dX3iegqcQB
	L7CAGMNDCNjhxbvQ+cFF1a7C80k=
X-Received: by 2002:a17:902:d512:b0:2ed:916:2a98 with SMTP id d9443c01a7336-2f4a973d410mr50934245ad.45.1797253386909;
        Mon, 14 Dec 2026 05:03:06 -0800 (PST)
Received: from [127.0.1.1] ([182.220.65.167])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b307863fsm43667745ad.18.2026.12.14.05.03.03
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 05:03:06 -0800 (PST)
From: Chanho Park <parkch98@gmail.com>
Date: Mon, 14 Dec 2026 22:02:48 +0900
Subject: [PATCH 3/6] scsi: ufs: exynos: Skip RX sync mask programming on
 Auto v9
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
Message-Id: <20261214-exynosautov9-ufs-host-v1-3-e191348a384b@gmail.com>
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

On a two-lane ExynosAuto v9 link, the HS gear change reports four
failed local DME writes, two to PA_DBG_OV_TM (0x9540) and one per
lane to RX_SYNC_MASK_LENGTH (0x0321). The v9 HS calibration
sequence does not use these attributes.

Skip the RX sync mask sequence for the physical v9 host. Keep PHY
calibration on the HS transition.

Fixes: cc52e15397cc ("scsi: ufs: ufs-exynos: Support ExynosAuto v9 UFS")
Signed-off-by: Chanho Park <parkch98@gmail.com>
---
 drivers/ufs/host/ufs-exynos.c | 6 ++++--
 drivers/ufs/host/ufs-exynos.h | 1 +
 2 files changed, 5 insertions(+), 2 deletions(-)

diff --git a/drivers/ufs/host/ufs-exynos.c b/drivers/ufs/host/ufs-exynos.c
index 8883dab17a7a..7aaabc5183c0 100644
--- a/drivers/ufs/host/ufs-exynos.c
+++ b/drivers/ufs/host/ufs-exynos.c
@@ -966,7 +966,8 @@ static int exynos_ufs_pre_pwr_mode(struct ufs_hba *hba,
 		ufs->drv_data->pre_pwr_change(ufs, dev_req_params);
 
 	if (ufshcd_is_hs_mode(dev_req_params)) {
-		exynos_ufs_config_sync_pattern_mask(ufs, dev_req_params);
+		if (!(ufs->opts & EXYNOS_UFS_OPT_NO_RX_SYNC_MASK))
+			exynos_ufs_config_sync_pattern_mask(ufs, dev_req_params);
 
 		switch (dev_req_params->hs_rate) {
 		case PA_HS_MODE_A:
@@ -2218,7 +2219,8 @@ static const struct exynos_ufs_drv_data exynosauto_ufs_drvs = {
 				  UFSHCD_QUIRK_SKIP_DEF_UNIPRO_TIMEOUT_SETTING,
 	.opts			= EXYNOS_UFS_OPT_BROKEN_AUTO_CLK_CTRL |
 				  EXYNOS_UFS_OPT_SKIP_CONFIG_PHY_ATTR |
-				  EXYNOS_UFS_OPT_BROKEN_RX_SEL_IDX,
+				  EXYNOS_UFS_OPT_BROKEN_RX_SEL_IDX |
+				  EXYNOS_UFS_OPT_NO_RX_SYNC_MASK,
 	.iocc_mask		= UFS_EXYNOSAUTO_SHARABLE,
 	.drv_init		= exynosauto_ufs_drv_init,
 	.post_hce_enable	= exynosauto_ufs_post_hce_enable,
diff --git a/drivers/ufs/host/ufs-exynos.h b/drivers/ufs/host/ufs-exynos.h
index abe7e472759e..1c64d702f992 100644
--- a/drivers/ufs/host/ufs-exynos.h
+++ b/drivers/ufs/host/ufs-exynos.h
@@ -245,6 +245,7 @@ struct exynos_ufs {
 #define EXYNOS_UFS_OPT_SKIP_CONFIG_PHY_ATTR	BIT(5)
 #define EXYNOS_UFS_OPT_UFSPR_SECURE		BIT(6)
 #define EXYNOS_UFS_OPT_TIMER_TICK_SELECT	BIT(7)
+#define EXYNOS_UFS_OPT_NO_RX_SYNC_MASK		BIT(8)
 };
 
 #define for_each_ufs_rx_lane(ufs, i) \

-- 
2.43.0


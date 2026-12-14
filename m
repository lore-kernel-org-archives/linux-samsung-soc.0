Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253383;
	b=lx2X8Sqag8W6lnMP2uRh1eRBDUUZqI7YoLaCfIYnC1Na0ZMaQjkAA5pVYjGdqjQ4CQzo
	 udtLTu8Q9pooXTxS7vy68cSp/IgTLO4yuIvIoJfMKGicjOE0LJ1bB+/oWaHraBnlrXFw5
	 dzPXJfSZndUg0SoFT8GyiJSEDfg3MI2VtB3hiZy60G9WF/3F7v779Xv6XophzZA5CUvaD
	 ddvcqSgDnSE0BSdamiyZJpl/WZeNBOGJ/CPeERbiqeRg9UIZuJJA17nCcboVwtQ+m+Tpo
	 k0kUSAYtnZuFMk/292pO4aLheximWwUW0UmTGoVZmkGt3wxix6/+ksaME9G951k22sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253383;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=6iMbxkY02SrSYru5cKpZWegaumNJrJQwlc/AVS+GMD0=;
	b=x/SoIAFiCBnCU9kOjiox6Kq+tlDNzY9a/lXPhNniQJPw5LA+qSs9TZV1JRW2igfSozXb
	 YDWLhxTiQuK8MTQoblZNdIliN/ZynA8sfHTVW9UoEThouQn8NSKnPiOsraNGsI2rgipBc
	 FjcmCdJUzo00WJJVBLKkUN2ng2e4Ppv5wOUTAHGmkLWHoJp+q56iEfy39SdKgTs7wx7jQ
	 ndt5VTu01deTrDeWK2Nj8fi0u80tzr9ey4QovUE0vFJLCEZZmJa5F9QTeCbckKaOxmGfC
	 Q4zFC9SeGqlT4RtTHj6LOHm3ZkojG+4fx3tCE4SxIGAoDozWgAzFDllGLmpoNpANJBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oH+m29kN;
	arc=none smtp.remote-ip=209.85.214.174
Received: from mail-pl1-f174.google.com (mail-pl1-f174.google.com [209.85.214.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6B8F606A691
	for <linux-samsung-soc@vger.kernel.org>; Mon, 14 Dec 2026 13:03:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B6B8F606A691
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=oH+m29kN
Received: by mail-pl1-f174.google.com with SMTP id d9443c01a7336-2f03eeda984so18188095ad.2
        for <linux-samsung-soc@vger.kernel.org>; Mon, 14 Dec 2026 05:03:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797253380; x=1797858180; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6iMbxkY02SrSYru5cKpZWegaumNJrJQwlc/AVS+GMD0=;
        b=oH+m29kNhcomooSy2P9j7viDGC6FwOWkBCM4ZcYtpc3J/KX/aYIAjIK0Y2fQlOfg/F
         9jA6q8yMKwQhZ1ctFZJVVJylMY7dmM9rUkEysDpBq6LMZyoA2oMiP9/XmZ+GArpr/4ue
         6uDwBhva3dUF+PtiUPTjbxLHzADth9KOlAaGaQ8++rP34OGCCLe4l8+sPpAGYL4hKZd0
         8TBzhth6OOmzGwXLFpXZj910Cw1MKH6pJsw2hvPw1o+DKMXpKubmmj9xplGRU0bxYiIa
         PKrkDHBG7acYLP1NtfLrJY60T+umPdi8l3nDYexnljGM4rrZ++/NGARm8ZBGNYEPhZQ3
         ZQuw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797253380; x=1797858180;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6iMbxkY02SrSYru5cKpZWegaumNJrJQwlc/AVS+GMD0=;
        b=AjmNYfhc/i7pIsHWYiaYfq6K53+BA+CH3y9c+uFwijUntKkzZ07WXKNszAkaw3spnd
         E/vQFsiP4bFVh440hAwwSTB2RopTGAJ0ThfokytAuS1Xa698HqB36JRwRq+wOUpTa13X
         T3jiJkg/sg0QBgZIzeRDv6XVqSyZHqEaPMXUH97sDwX5EI+Wq33okT+7UeHShdD/g80i
         57vlDe7Y09dTZUT+TO9f+OYK2HtTARwjhAzBb4HFctgd+vXJkQjXBGnm0VGOR4kSaavt
         8U/C9QFy0rSPyliU4VENbO8LHU1znKcDcV3Pq8VNdmTEfpca7fhirUdWSv1LcMqERS6S
         oRAA==
X-Forwarded-Encrypted: i=1; AL+hErG/FfDSziyYeeNMO+QTvqu+9Sdixuame6+k6BREsPpBwY+0wAVfdVZPX92JGrM4Jh+JfKA33noTnKrgaxpM2EaN2w==@vger.kernel.org
X-Gm-Message-State: AB4q+uGoBgtBTsb3+JgkFTLskG+1MtbSZiVJ9cfLqamqT9Osy9iBbOo1
	pAvmMkV47W9urwuO1oe4VdJFAty7QCIAXgRUL473kWP6QxyZgr3up+we
X-Gm-Gg: AZFdTZfKt/lsIyFdSrrJ+9rcaL9YBr/BHkFBIs93OdbUsnTyH2AbaMwbVZZhgJlrCbs
	9fWALw9xvW4pJJ+wTJTa+FjkM3aHu46JBI86ZWYMzIzN2h7PQF59mQtgAl31saigShze75XXZvV
	R4lEGsOMiY4vpJqnrYz6nORoqv1oMR5Swzq87+kY7uF8LQrs1UADDQjPh/9JV9zQyHQSEV6sgsv
	CvbWPGLAH946Hp6uZfUfZKhDlvAVXQ/x01+S5WK3Ex57wrHvJDad60LZIxUZ3d4j0iWTfNlLgu8
	Gp8/ojdOfOApT/JSIgV16Wn118cc2kvlUaK8PsuM2ikCL1EMxoK8J3rTRDXd1pQW/XuMxK22Gmn
	qoVOPKmrZDVCorK4JMoaEz1kT95cLNZY/8xSLcFizo1irSSRndCxJRqzVHjPbRdXSBT6wmby8Rb
	oRhXAZscw7sR8EdEolTXgakTyTi2bhM7lgE6cYgKF4LqAML429fhZnkY1f2a0+V/8WlPhTxANHR
	aEhJK1DCRmzWc1BkoG7vWyJw5eAeQsQHBcUxEm4lz19HjXfpxDQ8D4P9w6QTzlLy5CykXEo4Gtg
	fm3LCi6JbreDRsV3K9Lg1maIZjlC
X-Received: by 2002:a17:902:e803:b0:2ed:c9bf:9570 with SMTP id d9443c01a7336-2f4a92b91a8mr51806015ad.26.1797253379942;
        Mon, 14 Dec 2026 05:02:59 -0800 (PST)
Received: from [127.0.1.1] ([182.220.65.167])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b307863fsm43667745ad.18.2026.12.14.05.02.56
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 05:02:59 -0800 (PST)
From: Chanho Park <parkch98@gmail.com>
Date: Mon, 14 Dec 2026 22:02:46 +0900
Subject: [PATCH 1/6] scsi: ufs: exynos: Program the Auto v9 UniPro clock
 period via APB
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
Message-Id: <20261214-exynosautov9-ufs-host-v1-1-e191348a384b@gmail.com>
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

Programming PA_DBG_CLK_PERIOD (0x9514) via DME fails during cold
boot on ExynosAuto v9. The v9 UniPro block takes the clock period
at APB offset 0x44 in units of 1/16 ns.

Give v9 its own UIC attributes to suppress the Exynos7 DME write.
Program COMP_CLK_PERIOD before PCS setup and share the period
calculation with GS101.

Fixes: cc52e15397cc ("scsi: ufs: ufs-exynos: Support ExynosAuto v9 UFS")
Signed-off-by: Chanho Park <parkch98@gmail.com>
---
 drivers/ufs/host/ufs-exynos.c | 20 ++++++++++++++------
 1 file changed, 14 insertions(+), 6 deletions(-)

diff --git a/drivers/ufs/host/ufs-exynos.c b/drivers/ufs/host/ufs-exynos.c
index 3bcbc9ebbb28..3c2ed9b67e80 100644
--- a/drivers/ufs/host/ufs-exynos.c
+++ b/drivers/ufs/host/ufs-exynos.c
@@ -262,6 +262,11 @@ static int exynosauto_ufs_post_hce_enable(struct exynos_ufs *ufs)
 	return 0;
 }
 
+static u32 get_mclk_period_unipro_18(struct exynos_ufs *ufs)
+{
+	return div_u64(16ULL * NSEC_PER_SEC, ufs->mclk_rate);
+}
+
 static int exynosauto_ufs_pre_link(struct exynos_ufs *ufs)
 {
 	struct ufs_hba *hba = ufs->hba;
@@ -271,6 +276,8 @@ static int exynosauto_ufs_pre_link(struct exynos_ufs *ufs)
 	rx_line_reset_period = (RX_LINE_RESET_TIME * ufs->mclk_rate) / NSEC_PER_MSEC;
 	tx_line_reset_period = (TX_LINE_RESET_TIME * ufs->mclk_rate) / NSEC_PER_MSEC;
 
+	unipro_writel(ufs, get_mclk_period_unipro_18(ufs), COMP_CLK_PERIOD);
+
 	ufshcd_dme_set(hba, UIC_ARG_MIB(0x200), 0x40);
 	for_each_ufs_rx_lane(ufs, i) {
 		ufshcd_dme_set(hba, UIC_ARG_MIB_SEL(VND_RX_CLK_PRD, i),
@@ -2007,11 +2014,6 @@ static int fsd_ufs_suspend(struct exynos_ufs *ufs)
 	return 0;
 }
 
-static inline u32 get_mclk_period_unipro_18(struct exynos_ufs *ufs)
-{
-	return (16 * 1000 * 1000000UL / ufs->mclk_rate);
-}
-
 static int gs101_ufs_pre_link(struct exynos_ufs *ufs)
 {
 	struct ufs_hba *hba = ufs->hba;
@@ -2176,8 +2178,14 @@ static struct exynos_ufs_uic_attr exynos7_uic_attr = {
 	.pa_dbg_opt_suite1_off		= PA_DBG_OPTION_SUITE,
 };
 
+static struct exynos_ufs_uic_attr exynosauto_uic_attr = {
+	.tx_trailingclks		= 0x10,
+	.pa_dbg_opt_suite1_val		= 0x30103,
+	.pa_dbg_opt_suite1_off		= PA_DBG_OPTION_SUITE,
+};
+
 static const struct exynos_ufs_drv_data exynosauto_ufs_drvs = {
-	.uic_attr		= &exynos7_uic_attr,
+	.uic_attr		= &exynosauto_uic_attr,
 	.quirks			= UFSHCD_QUIRK_PRDT_BYTE_GRAN |
 				  UFSHCI_QUIRK_SKIP_RESET_INTR_AGGR |
 				  UFSHCD_QUIRK_BROKEN_OCS_FATAL_ERROR |

-- 
2.43.0


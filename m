Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797253387;
	b=GPemPoyrMbKcwREwmqofqWvmqjeCnNTY0Yb3lLNw8IImI24iP66b/fIhWqbYyqr3nBhh
	 cOu59D97dzWVddE8el7xv2AzAaFkrAauG+qZU0iTeBicWUq18foW8oE9DZy8OnAuVRoOM
	 0E+SJAiRQROS9rYiTlvkeGi3pFQejCRoPz9SyisnpXDjocaR2hMPSf4YXhSkpvvbomAY9
	 uG/jtY48oRpLMGIpUkGsiPOgMsJVZJCnCvOE/ADcy0onH6CfQtwHwmIla8pjJY+qGGP/Y
	 7IuBqY122cUTyIH7TQ41SyQOmCDUA4GuBv49DlO2aM1Q+htnM/ek0PPn75+6Vr3fT3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797253387;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=m8oca88Z9NkBI+3hG8HioFNNduzny7KVpwkmb2XyUSk=;
	b=l9F82lfX4W6vdmyVSE52p6bwKOXIactpv0mW/W/uT7UVdYzK6Jl0TzuFExcKvC2hLg1T
	 4u6G4/Ba/mD1PWPGLUubABfI623rNpTF5WfHp2WrXIxeeckU1jx6Wlgaa+yxFwW3iqq7q
	 wnXq97xKD58Rm32EXtkgmk/ELqXEXngSk4pjGFWdWCkrxUPOvIughvy0oK5I1b1eb6akB
	 2GIWh8UTSYMu9swI4H0x1NIsbhoIjKaANa3W5x594TDRKabUIZeoN1Wxou1htT0hB3rwy
	 SGGYSVvwg6+L10sLVZbDplg2D+lQY9dosKjRNqLknDL9oQtAQnPpjlqLrn5XklaWT/g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KZ4IfY2f;
	arc=none smtp.remote-ip=209.85.210.169
Received: from mail-pf1-f169.google.com (mail-pf1-f169.google.com [209.85.210.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56EDE606A684
	for <linux-samsung-soc@vger.kernel.org>; Mon, 14 Dec 2026 13:03:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 56EDE606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KZ4IfY2f
Received: by mail-pf1-f169.google.com with SMTP id d2e1a72fcca58-8dfbecb6b2eso1603043b3a.3
        for <linux-samsung-soc@vger.kernel.org>; Mon, 14 Dec 2026 05:03:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797253384; x=1797858184; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=m8oca88Z9NkBI+3hG8HioFNNduzny7KVpwkmb2XyUSk=;
        b=KZ4IfY2fX3xfd7Vh5XLoNMlGMvfq+pC27xWXiKw+eVYMozQ4z4c8FyHQOUr2kur5mc
         hvrLe8eq9MqWxCe7fSCQXxjIEmaCEonQlP0WaL5qXNBx2ZUV0kARMUJ39R1NKyzWthQr
         +nUxreJL3NmFvXyfQostox2A9ZW++DMtm3JrVXmVnQE+PclMObALPVquxPm8EvECXdJo
         jB7rF03hVGegPkSCiVWE6ecYA82BWrWsJAv4rpG6Y74Zld9CZ5yp/LxeV84GvqO6kFPC
         nvOuVi2RhyED9ZzDpSX0cABUUE8x1ICt2u/pM8JkYoNOjLxa/pX9pmM2pmqvo8aKaPin
         s0jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797253384; x=1797858184;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=m8oca88Z9NkBI+3hG8HioFNNduzny7KVpwkmb2XyUSk=;
        b=mHYF1jekabZeYH+3VT4lM11+CtkgVaklERQX1V/ohxc8suQng0oAtI6Hak8B7RRoiU
         3I2Pi/MypusRHVVzAIvYWzbiAk2SBfRefs7JigqlEvggj0sPusUml1hFBdB3wlbPDmRq
         8KhEuJ0wbY+tter1PjREJsDmlPVSlKSkyoJPeLnUvrL4PjaRovuNZDO+pigzPDQtp3RK
         s2CH+k1b58n/LFmdeDmOZYNnU4fIO6w9fY4m/coMRvCHLVqOfDoWCjdkH9v0E4FyoK5z
         iy6DZWi4mFip+QLH4LOYxv1R43AEiM2sLm/d7BTTHFwiA3aT4OdM4C2YDGOd++jPOi28
         RRHw==
X-Forwarded-Encrypted: i=1; AL+hErGDl8aPNd1m/hz8wJJVHijrt/98akpF1dJwZPoiW73JKAYGRcKwSUzeQQQZHLDE+DcBuH94BEpsLWLzT7EbeFBxfw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFakwYiBlCwfoR7Gy4KJifgR1LlWIoIvR6DXCUS8QOB9MjInAC5
	qCrGnGDRKN0ifTDC6lDV8V/8yQJ4yXFlcaiitnxUg2eCA7inEwjq6Ikl
X-Gm-Gg: AZFdTZeOx++pWEcEfdYeG8xX8/uD7DnB5ENv8dTnv7ySrNUEMycB5rhPGQKjAa08JMV
	zf14CY360CCcuy3hUITXlyRHXYwGDoCp2O5nyUh4bEY+Cy+oFbc7d10xYgZ/5uOdymp/sUVmfW4
	bmgrbfg7HzrV65j/hvZtuJwJUoi+3kxV2/XfNl9KCUVQZGNZOXbtQYL5D+kwlRq8Jd5V4qN4SK2
	A+j33VT57ElYXftZDi2uOsGJzGHUAAFhHnk2sctSyUJRiFJaRpIWSIrEZv7IBR1j4k8Q78RzGGT
	/ek/Iuruze45DxT8PXGsqfITOVv71CLjlbvFxf7z32LyfKI7oqDmnMVz4PptV2/CkW5gMedTn9Y
	0sn5Mg7mH6syCR4GGBB/5gKpnWC8QPFmIRuLAoINKeLo2ICAD8uvNUR8tn62qLOJ2uuVieQtVAt
	NCVLf/SwFcycZsgZuFslJXQeqy0w6uv0ON4pFTy17I2saNQ8fHoeCB+g9OSTeuCc1cQkYI0v5o5
	n9mxp2cSMtCv8yMBbg2DDqn+CmoRzg9Y711cbPS65XEvGwTRZ7h0lpH5UfBX3VFDHJsYVKdlFI1
	K+ZKjSpHHNXsvBXfqqAQTSkCAwo=
X-Received: by 2002:a17:90b:54d0:b0:3b5:5c8a:985e with SMTP id 98e67ed59e1d1-3b8e07529b4mr5561158a91.63.1797253383404;
        Mon, 14 Dec 2026 05:03:03 -0800 (PST)
Received: from [127.0.1.1] ([182.220.65.167])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b307863fsm43667745ad.18.2026.12.14.05.03.00
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 05:03:02 -0800 (PST)
From: Chanho Park <parkch98@gmail.com>
Date: Mon, 14 Dec 2026 22:02:47 +0900
Subject: [PATCH 2/6] scsi: ufs: exynos: Read lane counts before Auto v9 PCS
 setup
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
Message-Id: <20261214-exynosautov9-ufs-host-v1-2-e191348a384b@gmail.com>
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

The v9 pre-link callback now runs before PHY initialization. On the
first link startup both cached lane counts are still zero, so PCS
programming skips every lane.

Read the available RX and TX counts before the v9 lane loops and
reuse them when setting the PHY bus width. Publish both counts only
after both reads succeed and the values fit the UniPro lane range.

Fixes: 3d101165e723 ("scsi: ufs: exynos: Ensure pre_link() executes before exynos_ufs_phy_init()")
Signed-off-by: Chanho Park <parkch98@gmail.com>
---
 drivers/ufs/host/ufs-exynos.c | 48 +++++++++++++++++++++++++++++++++----------
 1 file changed, 37 insertions(+), 11 deletions(-)

diff --git a/drivers/ufs/host/ufs-exynos.c b/drivers/ufs/host/ufs-exynos.c
index 3c2ed9b67e80..8883dab17a7a 100644
--- a/drivers/ufs/host/ufs-exynos.c
+++ b/drivers/ufs/host/ufs-exynos.c
@@ -267,12 +267,44 @@ static u32 get_mclk_period_unipro_18(struct exynos_ufs *ufs)
 	return div_u64(16ULL * NSEC_PER_SEC, ufs->mclk_rate);
 }
 
+static int exynos_ufs_get_available_lanes(struct exynos_ufs *ufs)
+{
+	struct ufs_hba *hba = ufs->hba;
+	u32 rx, tx;
+	int ret;
+
+	if (ufs->avail_ln_rx && ufs->avail_ln_tx)
+		return 0;
+
+	ret = ufshcd_dme_get(hba, UIC_ARG_MIB(PA_AVAILRXDATALANES), &rx);
+	if (ret)
+		return ret;
+
+	ret = ufshcd_dme_get(hba, UIC_ARG_MIB(PA_AVAILTXDATALANES), &tx);
+	if (ret)
+		return ret;
+
+	if (!rx || rx > PA_MAXDATALANES || !tx || tx > PA_MAXDATALANES) {
+		dev_err(hba->dev, "invalid available lanes (rx:%u, tx:%u)\n", rx, tx);
+		return -EINVAL;
+	}
+
+	WARN(rx != tx, "available data lane is not equal(rx:%u, tx:%u)\n", rx, tx);
+	ufs->avail_ln_rx = rx;
+	ufs->avail_ln_tx = tx;
+	return 0;
+}
+
 static int exynosauto_ufs_pre_link(struct exynos_ufs *ufs)
 {
 	struct ufs_hba *hba = ufs->hba;
-	int i;
+	int i, ret;
 	u32 tx_line_reset_period, rx_line_reset_period;
 
+	ret = exynos_ufs_get_available_lanes(ufs);
+	if (ret)
+		return ret;
+
 	rx_line_reset_period = (RX_LINE_RESET_TIME * ufs->mclk_rate) / NSEC_PER_MSEC;
 	tx_line_reset_period = (TX_LINE_RESET_TIME * ufs->mclk_rate) / NSEC_PER_MSEC;
 
@@ -1035,17 +1067,11 @@ static int exynos_ufs_phy_init(struct exynos_ufs *ufs)
 {
 	struct ufs_hba *hba = ufs->hba;
 	struct phy *generic_phy = ufs->phy;
-	int ret = 0;
+	int ret;
 
-	if (ufs->avail_ln_rx == 0 || ufs->avail_ln_tx == 0) {
-		ufshcd_dme_get(hba, UIC_ARG_MIB(PA_AVAILRXDATALANES),
-			&ufs->avail_ln_rx);
-		ufshcd_dme_get(hba, UIC_ARG_MIB(PA_AVAILTXDATALANES),
-			&ufs->avail_ln_tx);
-		WARN(ufs->avail_ln_rx != ufs->avail_ln_tx,
-			"available data lane is not equal(rx:%d, tx:%d)\n",
-			ufs->avail_ln_rx, ufs->avail_ln_tx);
-	}
+	ret = exynos_ufs_get_available_lanes(ufs);
+	if (ret)
+		return ret;
 
 	phy_set_bus_width(generic_phy, ufs->avail_ln_rx);
 

-- 
2.43.0


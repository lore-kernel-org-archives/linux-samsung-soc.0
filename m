Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797589175;
	b=NjdhpVswZCqDVdo9FT9ndkplyW0XoduQsZeEF/HhheTgAdlXR4A9mxGK8IijRmsIO4vt
	 eBuR7x1L7cPmiVWgcuJrrWwCB61Od+h+Ri/WR5O8/zeSoBSDGExmgqNd8uLbeGKV57jUC
	 8Z9/Qm1zOimVoMdSHBgGXRUJQpjxU9+Y162H+qTC+X4033Tha5eVL3k5CmqnuYuW8qhVu
	 bVurYMBq/cFEp3w3BFya56ufWvsg5GhNimPgHfJpA9znCNxGa+WQ2Jcz2T63Su/qJOdjm
	 KEVJxj0xi1oR5LpTNDRE3+AyD4AvMBrRquLF4wqbUbyv3JH1q2AvWzZHfXTYNg8BmKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797589175;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=0OJnurnxIjrOW6tay4tDNG2g8/W9k7dhdwatukWwSEA=;
	b=m+zri44Pajd4NZ79BNUQ38QU1Uz6Z6nKyJVWu1xeiHAGFGqLIiYkN5yJSNZga31UaBzj
	 TSMtM8i2idz3o0PUKZUorq/twfbimzyTH6I+3MCwzLpPkhptZdPZjqk5W1U/BQJKaDVkx
	 ZVKbtmtMMUIC6OhSbabo8k04zkyxgMMdGvckc1WzQNlk4LizxV6faIWkdboyx+sZn7Ket
	 rI9SZ47mLt4RXNaJHcECMfog4alDs22vfCTxcUmdudXIL4KrQbmDX1AqoRqi43gnintKj
	 KuEn1Pw4qh4gVInBjtPZasFEepCfXjaUOPT6WVHTu9Vkzdm0SuByYyfYgKAfiF0IztQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=HYSr40wP;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F42F606A338
	for <linux-samsung-soc@vger.kernel.org>; Fri, 18 Dec 2026 10:19:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F42F606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=HYSr40wP
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c5678b92ac1so261139966b.0
        for <linux-samsung-soc@vger.kernel.org>; Fri, 18 Dec 2026 02:19:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797589174; x=1798193974; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=0OJnurnxIjrOW6tay4tDNG2g8/W9k7dhdwatukWwSEA=;
        b=HYSr40wP2d8McjswJR7OTXh34jFv4n1mzWoYDu1YDuCgzI0kf4DRZR0UVOqk2HlUd4
         1LYgUcqHn19knVTw7q1TzRpJvBpG0RDPFSAGBf1Y454X/wPEseax5zz63HhcZAyqkGfq
         XXe/gxYCXDX7Vc/VE0IhrVAimw2o6WX3XqkO5pw90BTbYjn0QJORIAC2LYKEv54LtHXZ
         CXMbnUfvS8bD6u+U6tHlbWB+qp6Q95FocszYfMfrDBXIvWQzp9zcjQQpLTkZOwYhqXvq
         cPFRIh1w5JVM9ZBtIHQ84H3W7BZ0v7Lf3jECkSYvO1q1DrYuhMl3HmFcceQ0tSg+TxnA
         ejgw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797589174; x=1798193974;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=0OJnurnxIjrOW6tay4tDNG2g8/W9k7dhdwatukWwSEA=;
        b=XI6dXJCASqxtLpYw9JeIFsClycoj915qQ9z9SXxgvv9I2eim7t30rUbVbSCJkSyLTU
         3XKHwmLs2uJQhvmKSsjAvpiSqMT5Mb+e7Ww1Z55hM3Zt5r0yzi5I0fPl2+M8JvcByRoZ
         mqJGFqjDvK8Y4GiacUoSwepAN6+JJ4F4l2zTEOQ/vCZz8lhuQ8N+ZzrUbOvT/2SlTXHn
         TonRMj+vdF3NtI1+v8U6cg+fGIXUStFU0yiV/JdTpxaKu+Gw//MhYyJAjGmvdTGeiM+H
         E4ylS7m3KyMdJnO9FSZPd2AVUBf5+f7VfKosIOaLZtMEephrgXLXRRd9tVLQurLUa2aK
         WlLw==
X-Forwarded-Encrypted: i=1; AL+hErEQnVy/HlE4batKL+PKCffaIqNTZIHnaZ4rFFprNvc+nCSPqF6Ws3db4l/bx3hHkZEs0E5C5HOBt+LygFMkXzTzrA==@vger.kernel.org
X-Gm-Message-State: AB4q+uH4zn20rqeR1ubQZCy7WEQHgViBd82+aNwE4gjTqHSmYTueFpF+
	e1GRimiVadlNBRVjq7qhdnsYK8lBeyONArjDo/fZ/lq8pvN/iE9tYhDaPBuMmHX2XTo=
X-Gm-Gg: AZFdTZeOFurcWsohcQ9mRBzuadFMO0/f3WMYE5EJC/Ed+EQ+iXXhN1MXSEju8mMksJ0
	oPdVK1TLEMbVl89I4uGmckuAEwG2CEs3lg0G21i+FVTeqjFuESluXHwpwNYLA7psfi027ibt7yk
	dzqAD7XYAzOUE3FE3QqkV2+ZPmxyB91fi5Ifqa9AomEX45YuIL0kKlxnQaAGaWBm42bZIvaSkDF
	6A8hcrzqIZ2sU77czoJSiRjo8nLBnJWW1+29BjMohcomROePMuvpWK3r/QFu9pRT4ez4jmKVBWe
	XCIYqA609NoY3k/d9f+LFLy7YfqwP5o+tTSoF95cmgPS6CIYrGlIWBjydUfh9UbnRaC3Bp/comM
	ZvZk0k8AIgrYuM76EJk82l+wF9fu2m30Bmnx0vM4262fH0oCbbZopz0Zaj7euXSLFqx4gWlhYgm
	zrBKYuXCv+qWhSuyznuljR808ioBL5DmCKUnfe71QCgd15cTsBzIYlQEPpUZp/xQsMoePaZvyj8
	g6GwrQyCx3oVRRpi0WuLFPcK43HSA/v4NOddz5wHkyq0a7TemFF9yZ3ivglGxE34IL6n3EcqnpR
	aBJGQ47O/w4MDUgK4zp/WSrARQIxeaUy7a+4AApmtIybnRnK/Q+4B0DI2mAcKaDbzvd+WFM8Lkw
	t7EbW9vcKM4mn2fwCiph1sV29WyhE39ynwBV4QM5oifU5Mk+nsV4e5IgPMRm7
X-Received: by 2002:a17:907:1c8d:b0:c56:61d6:f8ab with SMTP id a640c23a62f3a-c56a37afcadmr370984766b.43.1797589173954;
        Fri, 18 Dec 2026 02:19:33 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c578e59b47fsm26258666b.32.2026.12.18.02.19.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 02:19:33 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Fri, 18 Dec 2026 10:19:32 +0000
Subject: [PATCH v4 2/2] phy: exynos5-usbdrd: apply gs101 postlock tuning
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261218-gs101-usb-phy-orientation-v4-2-21a630cee35f@linaro.org>
References: <20261218-gs101-usb-phy-orientation-v4-0-21a630cee35f@linaro.org>
In-Reply-To: <20261218-gs101-usb-phy-orientation-v4-0-21a630cee35f@linaro.org>
To: Vinod Koul <vkoul@kernel.org>, 
 Neil Armstrong <neil.armstrong@linaro.org>, 
 Manivannan Sadhasivam <mani@kernel.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Tudor Ambarus <tudor.ambarus@linaro.org>, 
 RD Babiera <rdbabiera@google.com>, Juan Yescas <jyescas@google.com>, 
 kernel-team@android.com, phone-devel@vger.kernel.org, 
 linux-phy@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 linux-samsung-soc@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable@vger.kernel.org, 
 Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
X-Mailer: b4 0.15.2

Phy tunings to be applied after lock are never applied on gs101.

On gs101, gs101_tunes_pipe3_postlock[] disables the high-speed squelch
detector when in P3 / U3 to save some power. In U3 (USB3 suspend) there
is no SuperSpeed data traffic to detect, and link wakeup uses LFPS
through a separate low-frequency detector. Disabling the high-speed RX
squelch detector in U3 avoids keeping it powered while the link is
suspended.

Apply PTS_PIPE3_POSTLOCK once the PLL and the CDR have locked.

Fixes: 32267c29bc7d ("phy: exynos5-usbdrd: support Exynos USBDRD 3.1 combo phy (HS & SS)")
Cc: stable@vger.kernel.org
Reviewed-by: Peter Griffin <peter.griffin@linaro.org>
Reviewed-by: Manivannan Sadhasivam <manivannan.sadhasivam@oss.qualcomm.com>
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/phy/samsung/phy-exynos5-usbdrd.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/phy/samsung/phy-exynos5-usbdrd.c b/drivers/phy/samsung/phy-exynos5-usbdrd.c
index 71900530a785..74c48a3d338a 100644
--- a/drivers/phy/samsung/phy-exynos5-usbdrd.c
+++ b/drivers/phy/samsung/phy-exynos5-usbdrd.c
@@ -1750,6 +1750,8 @@ static int exynos5_usbdrd_gs101_pipe3_init(struct exynos5_usbdrd_phy *phy_drd)
 	if (ret)
 		return ret;
 
+	exynos5_usbdrd_apply_phy_tunes(phy_drd, PTS_PIPE3_POSTLOCK);
+
 	/*
 	 * Set these while still holding phy_mutex, so that the orientation
 	 * switch callback can't miss an orientation change.

-- 
2.98.0.rc1.299.g237ac43ce3-goog


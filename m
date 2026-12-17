Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.228.69
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797524691;
	b=N3SWerwAGymLAvyKLxb7eqmE7nqpi+HDQ/1INBSqRM/foT/GByk7iPrP3aECz0kerS6k
	 6PZggriKxBJEAL3eS9/CsbSikkAK2ZeFSpsjjKTZI2SpbYmvBDcZA+OmQmcFSVCapJKgX
	 8hu4JJy8gX9VzIi51nj2pOQdGA3dj1hj5NjF7/i6KBwvIoMIdbfjZw/2PmORuMOqOiskw
	 2Tf/vgXJgNbGOLEI/5wExEcheQF75O+5H04BUq53IRywJonJy6YtgCtT0DzKDZB+R39D7
	 3nCgjpTa1GEriGpX2S/quRHbTJuXB9q+QcCVh6WKshXHOWoOiqljo92mXT+hQPx7Wpw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797524691;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 MIME-Version:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=isZjzNG3ll84ZNcS3INpU572NmAFwprg0mVYdVjhKmE=;
	b=2Qc2hg3eSYkCWy8ybx8ZD38OylL0JvyRMU5w1UGTxjOAhLCW4UKXtt0BOEgO1jeqlH29
	 A8Yy+nCojD84Thk6S2iU8gLVVHC7Sm6OaK2Ez8eh7VTNrC38XcNwAMe8lEGS1M9+SdcEl
	 ev8JE0thho3KrVVqRlpMzOmcxNyedPZKQOxhowOEVlul1NB1mtsvZx50+aFm82xgSLfAp
	 8iaVnE7NzxXBB1/jielTcF9GHHRfVzTFr6i2JhF0E42V4IOQijAAT5Y+j4X4x+dsVwfhX
	 eWK/HUwBDOI4oHi3fLoRGvhMlry4wJ4cTTSKo75awgKGBq599sSvMOEbvGrJhyfCLTA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KSj4TqJa;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.228.69
Received: from mail-ed2-f5.google.com (mail-ed2-f5.google.com [74.125.228.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D252C606A338
	for <linux-samsung-soc@vger.kernel.org>; Thu, 17 Dec 2026 16:24:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D252C606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KSj4TqJa
Received: by mail-ed2-f5.google.com with SMTP id 4fb4d7f45d1cf-6c41c2b12fbso357106a12.1
        for <linux-samsung-soc@vger.kernel.org>; Thu, 17 Dec 2026 08:24:50 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797524689; cv=none;
        d=google.com; s=arc-20260327;
        b=TjGPs0HyvPt2WRtWYCxKqvj5rokwo2NdH06zkS+OzB8ytgI1SLsR6O8hCNvH69ycs1
         Kdu+XDBbDoCUpWC4C44QsJkMYNnHGgn0WSUJDagVY58q1NzuFNN1L3a8PGgIUAH5WB0D
         p5xupDDcwzPx5e0HAm+iBQYIEQMmBm//zcPqAqhfL66D2JlmPpxDjkw4xiNxmn7c5xMu
         rLVX5Kas9ZMPLLsIvIhMv3H1AxgtAt9xLgkHLA1+5leKrAtkpwa8uLxXyfbYnYCy4acp
         quOjSVLI+l6n9QmMfW/1DvKYdZQrSIydThRBKpbMJ5GWhk09hNqEK+9ZHOiDgMi0s0ly
         98IQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=isZjzNG3ll84ZNcS3INpU572NmAFwprg0mVYdVjhKmE=;
        fh=LwRXdgwVFjUckvENCqaeSVbxR5fslxOkUg4wJy8vvjk=;
        b=auZiZXKWrKvpp+5AO/YmbNv9ldR3Rh/f20JlBRS7M7sgh89o8LVm+10O6o/uE9QOwc
         UK1EbX+q7rbrpP5Z2wFeZB7ItYpS6k510T5DDcZ7/s8EzX3qtoR0nMW9EJQF5Bj8VAg7
         lzeFDP7ng5bE10cHmYbri/spU4LJ3fJYaVC2tnrLAb+63fBh8Xm6ELJzHGsw1HxWW6h2
         ERuc2b8mP+e9GNHVuxtkoiMh3urRmOdJnUCY8WyQFMyzw4b6T5/CvUUPV/n5/pxHv8Ua
         1qk/U5JsskC/1XmQ6H5Nv8EVBWKUPbTr5bQ/6hxoEFIzGmWNP2+DuMjVOwCPEL+XbW87
         vRiw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797524689; x=1798129489; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=isZjzNG3ll84ZNcS3INpU572NmAFwprg0mVYdVjhKmE=;
        b=KSj4TqJaM2eBBviFMjLXYPgGWKlH6OeYpdyNymcCg+BEv2tjFLynjr6g0hsd66Q5jb
         HRCXXgzSnrjv+ed1sKuvMWjRdSJcTsGpoi9sMpkw4lmJ0bk4s6sLIFwyUg+aImtIIoqH
         scP7xvpqOVY6PNmDcVRz58Lb+xs9hCNxMW1f1KYgAyCUCl4a28m+jp/ROmVW2XwSuac1
         smyWbewGVVG19eY1pelpQWwIK0hu6DhEnPGSyRHelfSXIa98u73ei+VRuyyunlKcOACo
         m+uVqyVvwTmEXcDNfMgo2Qi4lOx1KQK2ifAuRrmlG7pVsgQCXOjlZQpqOLPT11OpupjW
         oY5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797524689; x=1798129489;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=isZjzNG3ll84ZNcS3INpU572NmAFwprg0mVYdVjhKmE=;
        b=Tz3lZMD1ib9HBPZb1dK7uXAiAmMCyXL/BO7JTZ+4jOCECHhrMvGuXbl4ek9/SjtL8U
         CZwBNW4o/mz5IcRpY5Hz1IUe+KroTJV39oZGWfYFxtE718ruBFZ1Ufo6ztdAPYbcLP37
         dL/H+5ovkCL6skC6GwTZnHdSpJ7adOCncOUA2qY1ZEnysFZcWnB7YEtuR64Tp//pYRYM
         Sg/+vW2/+7ZMkBCKSFBrYeTEkbxjAx56o1dvDfuTmBm3mZjM5HscCPfqGbJVGuR8yVyI
         wKGmrwefEQKPI/e05BvSEXOAz0/9AV4nS3rh8+VJSR3flGbG4HzecYWYVzmTqVLGWc19
         R4xQ==
X-Forwarded-Encrypted: i=1; AL+hErHOjCrM4nYDCByi+9RgypZDGcSzW2SBPJGIVAiUf5ywtewFCf2+w4Q9G2o2vMMtNPYruH2Sfk4ev5QNXKFfaGHLVw==@vger.kernel.org
X-Gm-Message-State: AB4q+uF6l2Wlgu9KGXbfh2nrVqpX6GXGPLagWQH/NaKZ4cci6Zi4RtVM
	Vf8/4ZGxogpXaB7f5AUHpBFMZNwtmTss8+dFywEMQgzAeYlfKwwobqJSyMmfG5uWnAHCVh4WuB9
	7ambQenoJ53GlAUcMZaQZ2nTjxosBlvQ=
X-Gm-Gg: AZFdTZf4AHHVIIHMxx+75VxxTe/KNULQ1z/XxvoX5LM2UJuV0X5pq0V0R5CTucy7+eF
	avVAkCNbZib2yxYlAWaZCJ7afYGV2Fd1rTHA2zArTn1MpdLXFSoj7HMriZZC0qqmQDcpemxdIzm
	BbB3zfZgqsujcZw389LCoDXLsZ80MY2gsVhlDSq0628uvndRQ4FqfipnLzWFbB4pSD4yrTGgm+x
	pjQctLdNtkQMGG7u+uTa4v9BrSxpmp/JETggbJg2edAPvTDU62aGr2yORCLrBrrnbGRGqgv5fcw
	WkLqNKyUO5aRpiPJcNzmRlruRIwo1QLGD5FbIrV5WXt3/V6A9wB+e2A/B7RkQNtGJWcYMslOWAP
	KYfWmInXbOvXmkRgnlm7/DMZDgMSIsaxJ9DPQkRKJhgyjciKNHnRNCppO1ElixP4dOfjv0mL0G1
	4vOKg=
X-Received: by 2002:a05:6402:4506:b0:6c3:ad9d:f3d1 with SMTP id
 4fb4d7f45d1cf-6cb34c9aa31mr1523805a12.15.1797524689152; Thu, 17 Dec 2026
 08:24:49 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Thu, 17 Dec 2026 11:24:48 -0500
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Jiang Tianyou <jiangtianyou189@gmail.com>
Date: Thu, 17 Dec 2026 11:24:48 -0500
X-Gm-Features: Aa3M54rvI-hInycHeA2oi9APSjad5cojwcipfGivgbV4qbfBrC0kTw6pDRWQ-NI
Message-ID: <CANiBRxddcuzwQLyD25sr_vewG1qxnENYCO3i9Emvg7NqSoe9cg@mail.gmail.com>
Subject: [PATCH] pinctrl: samsung: exynos: populate muxed EINT banks before
 registering handler
To: krzk@kernel.org, s.nawrocki@samsung.com, peter.griffin@linaro.org, 
	linusw@kernel.org
Cc: alim.akhtar@samsung.com, linux-samsung-soc@vger.kernel.org, 
	linux-gpio@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

exynos_eint_wkup_init() allocates muxed_data with devm_kzalloc(), sets
nr_banks, and calls irq_set_chained_handler_and_data() before filling the
muxed_data->banks[] array.

If a wakeup EINT is already pending when the chained GIC interrupt is
unmasked and registered, exynos_irq_demux_eint16_31() runs immediately,
sees eintd->nr_banks != 0, reads eintd->banks[0] (still NULL), and
dereferences b->drvdata->pclk in clk_enable(), causing a NULL pointer
dereference.

Populate muxed_data->banks[] and nr_banks before calling
irq_set_chained_handler_and_data().

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
 drivers/pinctrl/samsung/pinctrl-exynos.c | 13 +++++++++----
 1 file changed, 9 insertions(+), 4 deletions(-)

diff --git a/drivers/pinctrl/samsung/pinctrl-exynos.c
b/drivers/pinctrl/samsung/pinctrl-exynos.c
index c45da9f..a7bd47c 100644
--- a/drivers/pinctrl/samsung/pinctrl-exynos.c
+++ b/drivers/pinctrl/samsung/pinctrl-exynos.c
@@ -849,10 +849,6 @@ __init int exynos_eint_wkup_init(struct
samsung_pinctrl_drv_data *d)
 		+ muxed_banks*sizeof(struct samsung_pin_bank *), GFP_KERNEL);
 	if (!muxed_data)
 		return -ENOMEM;
-	muxed_data->nr_banks = muxed_banks;
-
-	irq_set_chained_handler_and_data(irq, exynos_irq_demux_eint16_31,
-					 muxed_data);

 	bank = d->pin_banks;
 	idx = 0;
@@ -862,6 +858,15 @@ __init int exynos_eint_wkup_init(struct
samsung_pinctrl_drv_data *d)

 		muxed_data->banks[idx++] = bank;
 	}
+	muxed_data->nr_banks = muxed_banks;
+
+	/*
+	 * Register the chained handler only after banks[] is populated: if a
+	 * wakeup interrupt is already pending, exynos_irq_demux_eint16_31()
+	 * runs immediately and dereferences eintd->banks[0].
+	 */
+	irq_set_chained_handler_and_data(irq, exynos_irq_demux_eint16_31,
+					 muxed_data);

 	return 0;
 }
-- 
2.56.1

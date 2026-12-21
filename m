Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797871092;
	b=3gxeZ8OyBvzqT5+zjGxn2GwPf+adyc5eDbzcffmPd2ya7o3LgPGTqeqLBNSP9DNBZ1+6
	 4vgdsMfU2wPdRyymDJjKnlGgKh5la7BTVk4mRIhmfjXxK7iR06Wv11eikOoPxUysdvYE7
	 Nw/NIlwqDyXrjv7sT3jmCJyViy22uryFc4T5Ftkl58KVX1MoDnjIcUWpktjjm4Hlmctub
	 ALtWw3f5LGwNEVi7WS17l9ilL4i3oi3NHochzcAID7abiOopugz/JVqe8WkHbQVUvE4K6
	 rtQLNjrImNKlWkjZXXXNXvTMME0cymfUu1cA6x0/3D6hO3Grv4140rnrRfhJuiNeCxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797871092;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=JMjMgiaRz2gOghFwp1/l0z144wy45LT4unm63LE6OVI=;
	b=fbk8saNTWiVWWLZUws8ufNrtsD6zdtXDFGN9pR5lmDhzB/hlqUO2gh/VFLkHKnrPr9Lu
	 TkaEc2NVGkcPGGE4SUEcvRjq5VAXpNiECvrbOtXGSnjDbWKp2oFLvtVEir6tF8inds7T0
	 cQBU2HyMT9JhU5t2Lcw1oMIPKD+3/xb91/wuGjDU81mjxr8sVK1cBg5kY+Bx+UCxlz4sJ
	 Y1eo0/H0eD8LlyZPTbpk5h441IokG3t0uhyWDdH81rKzuKHn1rbZFdhgc9LAXTzwZRIUR
	 6a7so+ZLVtR/L2h0moZDGKOc1J8bND5b4u2EZHSa1BYqER/hyA0gCGJyE8Kf0fNiuOQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J3E8qg6y;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8ADBA606E0A6
	for <linux-samsung-soc@vger.kernel.org>; Mon, 21 Dec 2026 16:38:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8ADBA606E0A6
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=J3E8qg6y
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b9c0600071so1255285a91.1
        for <linux-samsung-soc@vger.kernel.org>; Mon, 21 Dec 2026 08:38:12 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797871092; x=1798475892; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JMjMgiaRz2gOghFwp1/l0z144wy45LT4unm63LE6OVI=;
        b=J3E8qg6ywdASLNPGVH4krvEIyribTuHJfvWQtyNDt0mto3cVA3ZEIxX+5dAgFFumUo
         nrzdfK4L9Z1mGfHXogOMhriOL7rayFSLheZB09lM+phTlA5Us4WKwwgDKNk9uDKk/chM
         JAevmG8YwmCrqBT3r2nuEFhpTx8PTlUQ3o/lucRxuKVYBmhTWpCBELU2e2E2C6aQYcRa
         1KdimINs2Xfs4d86OzdT2YP9axOf+nLetnwr7AKoGAMVjYaXzia93oF64xxXVtfRVSH/
         HgD3L9G3YwczMphBF7uQfzuLeQfHX+PgDXehMsLG9XwCNiuakrNPi3kAc3hhT07CBw2l
         /r4Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797871092; x=1798475892;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JMjMgiaRz2gOghFwp1/l0z144wy45LT4unm63LE6OVI=;
        b=1w7LD+q+4NZEYn5lCjfhYyhSud/7jbIKP5w3IdFSSxY6Fas1Sz0Fh8S38YB4cLsTp3
         BHT46ZVWQEu9nFvYsxC7foFDpOG3xZdrp2jPRNCPBDDzuusMPeLZ8XyXiY/9vgaFDRxv
         6kOcSzJk9YcMs1baGbkliM+uEvo4bg2jDbzruzrq4kekCzqcViB6bprlRmk8O5+8gUGq
         qAnEBvoPI9uhjlauQ48l/1nq8O2vpFmtSO8u2gUab7GVgdu82aJdLhxJkCU9rJvv57Ig
         6GmltPLlIWbmfOEZsXzeeKsryRtDC8I+eFkuhz/CDJfzaidRSyQoagGsL4rxS90/F+Rn
         LY2w==
X-Forwarded-Encrypted: i=1; AL+hErGgKOGEfUi15HVIle9v2UPwPxQIMEzqOmdJf92fLzPbr18XCQi09CroPYpID8rRKyJfCL/qVouhWYYnTunyrtqdVA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEka0GHlMdXDa/XOnW65ycpaBWuGs7HqMJYWpv/iSKh2wyhWS2v
	erBotfytRnDDWKvC69lkZ6KT3G591V/GvDloREq8swzibY8d3xwHNyqG
X-Gm-Gg: AZFdTZcxPLocYx7rpKMOJCZ/ETIbPN2ZoDp9gwAqt8Kd56TripFeg6HKhsTc3P4r4rY
	oLWCcipQjHhjAyYfTuG9hYhyd1SF8jSS4UXtF7Sq1oTonJAvMjyH0s18sewyPxN1Qx5ltu4526D
	BTtYkToVOl1t3zMixIajQKcFrjGam7LEnMvvhbBUm2DMGN/RjgwaTCkQ8TSHQOm2WwjOkLg75LA
	2A0H2SeVXAhbfdm2qRknDtvdzVz2E2BMXGVdzw179ugG6do8AHQGbYy91jyLU9r3V8H9nL3rm/v
	36jjgWvzpW9e6NNZGqHDDMgmG5d9SfLg6qCcVZv1U4lMjs67FLBmBrt3RG0sAjgs5zABKdaEf4Y
	3smPz7jcH4iw8m8qPXrkAyrgiCxTFG00SIAq1wHQoSWq3wIMf2Kih5otKl/DfDbiQ8a0ZJZUU1E
	iX3iLuYHhMbH6+FTxd7sMDDJaolZ9esqcidFvcEk52ZM5CeajSrBq+EjTaIIrad98d8357fcYCq
	9kS+H6zbawZad9CK+zGP5HnKmUWNffO9SL3fZ2/S/kVCe7GYQVzzBIDTZVL1C8pq71nY/3h60N6
	eUIJjLl4hWy5A7+D0dkbEFJdF+8osNZp/xPsVOXJ4UrCFvAHA0S4tTCskb/vk36JaTPuCw5HYid
	2L4HA5KC8qBM1euJLayCXOf38OarwMkLXOV/1Vsnyhsg0gXEV68soqWyveOD5bF/o
X-Received: by 2002:a17:90b:2645:b0:3bb:882c:56a3 with SMTP id 98e67ed59e1d1-3bb882c5fb0mr2355778a91.4.1797871091819;
        Mon, 21 Dec 2026 08:38:11 -0800 (PST)
Received: from NV-9MNJ414.nvidia.com (2001-b011-2019-f1ff-b52f-fe05-2019-2640.dynamic-ip6.hinet.net. [2001:b011:2019:f1ff:b52f:fe05:2019:2640])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm8249663a91.8.2026.12.21.08.38.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:38:11 -0800 (PST)
From: Yiwei Lin <s921975628@gmail.com>
To: Inki Dae <inki.dae@samsung.com>,
	Seung-Woo Kim <sw0312.kim@samsung.com>,
	Kyungmin Park <kyungmin.park@samsung.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Marek Szyprowski <m.szyprowski@samsung.com>
Cc: Maxime Ripard <mripard@kernel.org>,
	Douglas Anderson <dianders@chromium.org>,
	Kaustabh Chakraborty <kauschluss@disroot.org>,
	dri-devel@lists.freedesktop.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org
Subject: [PATCH 1/2] drm/exynos: fimd: Fix runtime PM usage counter underflow
Date: Tue, 22 Dec 2026 00:37:59 +0800
Message-Id: <20261221163800.14863-2-s921975628@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261221163800.14863-1-s921975628@gmail.com>
References: <20261221163800.14863-1-s921975628@gmail.com>
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

fimd_atomic_enable() clears ctx->suspended before resuming the device.
If the resume fails, the flag still says powered, so the next
fimd_atomic_disable() drops a reference that was never taken.

Clear the flag only after the resume succeeds.

Fixes: 445d3bed75de ("drm/exynos: use pm_runtime_resume_and_get()")
Signed-off-by: Yiwei Lin <s921975628@gmail.com>
---
 drivers/gpu/drm/exynos/exynos_drm_fimd.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/exynos/exynos_drm_fimd.c b/drivers/gpu/drm/exynos/exynos_drm_fimd.c
index 60af868ac2141..a1118a501f1af 100644
--- a/drivers/gpu/drm/exynos/exynos_drm_fimd.c
+++ b/drivers/gpu/drm/exynos/exynos_drm_fimd.c
@@ -945,13 +945,13 @@ static void fimd_atomic_enable(struct exynos_drm_crtc *crtc)
 	if (!ctx->suspended)
 		return;
 
-	ctx->suspended = false;
-
 	if (pm_runtime_resume_and_get(ctx->dev) < 0) {
 		dev_warn(ctx->dev, "failed to enable FIMD device.\n");
 		return;
 	}
 
+	ctx->suspended = false;
+
 	/* if vblank was enabled status, enable it again. */
 	if (test_and_clear_bit(0, &ctx->irq_flags))
 		fimd_enable_vblank(ctx->crtc);
-- 
2.34.1


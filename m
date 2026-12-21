Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797871096;
	b=aojK/kcVWwJYYc3Ockl95qTaMDZqyP1QoAkTtV2fyxJlCfta9+/yTUWng5uFhcUoqQJS
	 eKHsRjW6nTC3+PVdJhXBH/LtMyHmqB3ePjWd1y89VzQxJiWSw4cHMB2/LoKYfXTvA8Fk8
	 wjueHiITZi+2A9xG+hVMxwc0fGBHCjm0f98MLrG9ILKM4jQhyigWaQnzccGgV61Al40zX
	 /OTuUygwsCYRcNt3LQmaV+Ly+THgGtWOMJvs3sAEML9p/KSnbXRYNGkI7eJp4iVRmWVEp
	 mpkjpnEnT5zwIpf87FrZqAlqFp07vNwNp5xrpaGRni11g0VTVe51jW8zUQjOWK1zOIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797871096;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cryVvbTeLqvmoNI5iYZ81U2LiExSJu9LLqggTCIgcbk=;
	b=gIa9/kCkHYuu0dZWh0WsXqCcR7i7epbjWHsKVM0qkaLvBprrpjKbzRbN1PcFH5IaPwuk
	 P+tmQrMlnFcNTWjnPebiEEFYjS/yZ5EejXBKMQ703IOEpVKNgREUG6xdc79ii3aUhnLym
	 LCDcu2EVlIaHAgoHJ8hfUnJE5iSawDe/WPkKqojKI77BmkTmwRtfp5pqB3e91u487ptQv
	 sQtI3j92YAjjTUlP4gT/Ro2cE7BaO7kJM7NnNK71Q9jx1YDErl2OVvBbLE1d3j58dDtFE
	 4dqXpr6l7JK+GRCNsJpQ7NbM0/S8nuj1PRvUhHxHnsiFD4e0VkQIHPsc5gk03hbn/mA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QGSByNHQ;
	arc=none smtp.remote-ip=209.85.216.46
Received: from mail-pj1-f46.google.com (mail-pj1-f46.google.com [209.85.216.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ED5FF60A2637
	for <linux-samsung-soc@vger.kernel.org>; Mon, 21 Dec 2026 16:38:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ED5FF60A2637
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QGSByNHQ
Received: by mail-pj1-f46.google.com with SMTP id 98e67ed59e1d1-3b43d30822fso2156057a91.3
        for <linux-samsung-soc@vger.kernel.org>; Mon, 21 Dec 2026 08:38:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797871095; x=1798475895; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=cryVvbTeLqvmoNI5iYZ81U2LiExSJu9LLqggTCIgcbk=;
        b=QGSByNHQ6IEk+Tltsl/KjX+eYtfrYb885EuXAWwU6PjrTwLg61WA+5l/P1PjnRKRpk
         4i4mBWnhgSQTSEdvmwBK468YF7NZrScVK/rtHYqIC98Hns+Q2ZID6MpTtsCR2syoQTcx
         jI/9KJVtml+V8DZAECPLKYVo2jayyNllDZZIJ0RVe4HWJv3WIT6yDdTNJgjSbgvX/EuR
         z7g0kNt3sM7BnATPCtxRDigcdfnL5Q+7aRi8xeASRVHF3shW74DFeCwn0P9Vtg3qwJ3u
         ZSOlmj01HTCCg/TRL9Fw7GmDwLhjuYNEFvx0XDaPzC1nyWQNT0MWUDH7o/QIBCxjFD1h
         lGIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797871095; x=1798475895;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=cryVvbTeLqvmoNI5iYZ81U2LiExSJu9LLqggTCIgcbk=;
        b=rIBRJWoSoH5pv9Cul/pYX/cFKXh+px1Pb4bc1c+eqwD2t+F+kdXtK0VlaeDvusyoah
         x2Au5VJIQqKL3TWRxuxnGjwuYqkJpdFRz0LieZGsGC1JLzWXEanHLMxn1AtJMTBR9nqL
         mWddDgsRP5GpPyZXF46uqJowZQFlyuDRiyHZ0k5NVgygFXrneBlt7wY4aVgcVCbBIJ9r
         bGVsmXvYzHOdtfiuzKNIKVUiHjJ2EUwkUXFRidP7LNLyAhLG9lQFkEWBjSZsVGWuYCLu
         ZdyP0+M+Wc2slD5LWkcoMobQdNEnKBLYujLCTluwdmLv8w0fdeVPcOZs47RimATBtLQj
         m/ZQ==
X-Forwarded-Encrypted: i=1; AL+hErHdjyaCEA9Wc7/In0IV1eHWddOXAt2qDDqRklKNI7yf1X854t7UwD1hrfe2lRD/fGKYNu0GnU3K8rGFDvTgWiVotQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uFYza7yVb7NTEXRitrSwCEkXHOxUm9dhbGYbAxcxhry4K1p1kTu
	k5alBvmUgbvzXfs5K6qOyV9xc2M89Yzd0B6pmBhy6+YSJizzCIc6NylH
X-Gm-Gg: AZFdTZdq2Oyiy8bbqbZMbR57zsHVOF/r0NGcE7DUSi/WscgtcgVrEzfSlOYaqausbsU
	vww1X3iRLVu272TdcfwQNjC1iNrwS+kCAaVBYj8K26706y7v7rvfkr5R7Kkeyh9tf0LogOsWccM
	Vy5kQ9bSpKXJdEoJBkGKfyKs9Zm6jBEy1U0VjLxbtuDfQ/FDP4QR9bAuqF2ozGnCFh4f9UfNKpS
	o2U647nN1zT8nvSPIz4xlIN9tQ9hzncbystwCDQnnW8NWxbOa+NMd9bx4YvhQ0eCChJudgBJj3I
	TEAkeasPvtMS10w/oOanOivbAtdubw2wxG9KtC65SOd6+i/vr4jVsAlNiABJaRQSU/NjDE0TmWi
	MWtfiEUfeNL7vgxRL574mPM4zvbND/BZkkP5kRCrFCvptUowXFFPDI6Q0wNzsXH1umpyvKBQq0Z
	4vFA+DD2NzQknA9u1B6OsE8NqgjM/h9bCWF4U2qe9vAniQy0gNvzTqplHUbslhJRT0FNSikKABR
	wS3wLAXB7bp1D2WfztyDwzJtQuN517vZbnLr291c2ECmxFtd4yS+l9Kosg3t5lJJbXtchCbcu2B
	zQSIWNwHD8FYw/Lf/csnkNKXJgJWMblRRVM0EHjhCkYwA/UzgCQVc3kwsXCgNl1jG3aOu/EErR3
	rRSXHwB7Vc5h8D5VLz0O6+0svIbClWXxRmnsRvuYO1DCGHy4L6dnphokhqEwtGDKa
X-Received: by 2002:a17:90b:3d8e:b0:3b9:a4c7:4d4b with SMTP id 98e67ed59e1d1-3b9b3d6bb54mr5898830a91.62.1797871095179;
        Mon, 21 Dec 2026 08:38:15 -0800 (PST)
Received: from NV-9MNJ414.nvidia.com (2001-b011-2019-f1ff-b52f-fe05-2019-2640.dynamic-ip6.hinet.net. [2001:b011:2019:f1ff:b52f:fe05:2019:2640])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3bb7415ffd7sm8249663a91.8.2026.12.21.08.38.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 08:38:14 -0800 (PST)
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
Subject: [PATCH 2/2] drm/exynos: decon: Fix double disable on unbind
Date: Tue, 22 Dec 2026 00:38:00 +0800
Message-Id: <20261221163800.14863-3-s921975628@gmail.com>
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

exynos_drm_unbind() disables all CRTCs with drm_atomic_helper_shutdown()
before it unbinds the components, yet decon_unbind() calls
decon_atomic_disable() once more. The second call drops a runtime PM
reference that is no longer held and underflows the usage counter.

Drop the redundant call from both DECON drivers.

Fixes: 16ac5b21b31b ("drm/exynos: Call drm_atomic_helper_shutdown() at shutdown/unbind time")
Fixes: e1361a4f1be9 ("drm/exynos: exynos7_drm_decon: remove ctx->suspended")
Signed-off-by: Yiwei Lin <s921975628@gmail.com>
---
 drivers/gpu/drm/exynos/exynos5433_drm_decon.c | 2 --
 drivers/gpu/drm/exynos/exynos7_drm_decon.c    | 2 --
 2 files changed, 4 deletions(-)

diff --git a/drivers/gpu/drm/exynos/exynos5433_drm_decon.c b/drivers/gpu/drm/exynos/exynos5433_drm_decon.c
index 4393ed768996c..b7f23eb53de4c 100644
--- a/drivers/gpu/drm/exynos/exynos5433_drm_decon.c
+++ b/drivers/gpu/drm/exynos/exynos5433_drm_decon.c
@@ -659,8 +659,6 @@ static void decon_unbind(struct device *dev, struct device *master, void *data)
 {
 	struct decon_context *ctx = dev_get_drvdata(dev);
 
-	decon_atomic_disable(ctx->crtc);
-
 	/* detach this sub driver from iommu mapping if supported. */
 	exynos_drm_unregister_dma(ctx->drm_dev, ctx->dev, &ctx->dma_priv);
 }
diff --git a/drivers/gpu/drm/exynos/exynos7_drm_decon.c b/drivers/gpu/drm/exynos/exynos7_drm_decon.c
index 3ab5d35867923..265847fd0aa3b 100644
--- a/drivers/gpu/drm/exynos/exynos7_drm_decon.c
+++ b/drivers/gpu/drm/exynos/exynos7_drm_decon.c
@@ -665,8 +665,6 @@ static void decon_unbind(struct device *dev, struct device *master,
 {
 	struct decon_context *ctx = dev_get_drvdata(dev);
 
-	decon_atomic_disable(ctx->crtc);
-
 	if (ctx->encoder)
 		exynos_dpi_remove(ctx->encoder);
 
-- 
2.34.1


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798748979;
	b=LH8iW27qv2jLEa8WJdMG3cscqZ232/czzb5eVw1iBBEv8e5nCdOlDdkECyQptP5/YFDJ
	 qFL/sbFV9FSOn+E4oAt+aaNAQ6ysahUwDCIFJ3VEqB7fl7U6NnRqtMTOZx0z27znSxoAD
	 ZtBChH1PySjCufZ7ieuPDAsv8OFIn9NTUUJ8Psu38f4XGfJYpL+NgS23ufrNpVadFJkrH
	 c78SJUACiZ7LwZw+BEhMGaJc4MZms0RSgmEekUThsCGPTjInd58Q1R2/57huoaAIe7A5D
	 b3smeGqthT/+nOuCTP+g9rrHcdkGTLDvBNxZFXDY6ZC1c4bcLoBmyH2tbKhpV/LEroA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798748979;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=nLRw/9hHwAufgZYZsGS3lENBqmreRVQfp+ncgN2FZYU=;
	b=Ue6nf+geNHex7S9qYx7BNS3RKUhgLE12rbqe7I+oDgll7FeoLv7WWc1OKBf+0Wr8SQj3
	 M2X6nmNr4ljulrrrJmrwBlkEvqWKXIiHYb49/5IcME/d1OLsxLZt53bH1h/OsYc8K6iVT
	 mxvxlm+Mj1cf1fCRIDdFVKE7uJs+q4DmHHzyn4vSjsv2I5H3ZFRP1Pxxj+h2YilBEN1jG
	 2mhi46Hq78Pv1P1At/tmCUIV7TEjrEvo4qINfitqCXNszQqbg5ays9AYOw1VJxA1mvNhW
	 Ul5bl5JGwr74/cn4VhvkqgJuixx5lpY9v3m7k2AOlBaN840+0G7epn6WWQbouOHSnyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PZU68+rU;
	arc=none smtp.remote-ip=74.125.82.169
Received: from mail-dy1-f169.google.com (mail-dy1-f169.google.com [74.125.82.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD6E7606A683
	for <linux-samsung-soc@vger.kernel.org>; Thu, 31 Dec 2026 20:29:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD6E7606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PZU68+rU
Received: by mail-dy1-f169.google.com with SMTP id 5a478bee46e88-38ab58f2d41so19528768eec.0
        for <linux-samsung-soc@vger.kernel.org>; Thu, 31 Dec 2026 12:29:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798748978; x=1799353778; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=nLRw/9hHwAufgZYZsGS3lENBqmreRVQfp+ncgN2FZYU=;
        b=PZU68+rUUj0BBsi+t0m3WGSqI249/5/xXCyCxXJbepVC7vYRO+CPFk8iqUgBMt5XPm
         2J+TCadGPCMl+8CVFF2XTa0tuUG/smu5oK3YF1VRhPeMaPSeboPDVuuMu35baoEpfPSj
         LRzxGsKTeAkJU9Ev1qH0TzProV0jhdgfFOAtg4Hd0rb4+d0SwLXUx2bBmF5t3kVqhJuK
         SSUVZV2Zy15jVyNB5NojTqkQhLw7+3gowk+kAZe/E+6ml6/S6vC/D6AIv2qK21q0msTU
         4S6FEhXfavfnKKBULdj5w/sypZxIH4EMdTfOiBWIluT5UULfgW+boqMvMfgFANh4qrQ2
         TRmw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798748978; x=1799353778;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=nLRw/9hHwAufgZYZsGS3lENBqmreRVQfp+ncgN2FZYU=;
        b=SotahOBpB13ajmmx2aGstBpGU6Lx//dA1VFTip+eskd2AZJT8mwtNQPgS35eXDSbH2
         Er1j/a7MW8/JtVG9FYfxKi2iVpbOl2oP61p85PVB9KoJPNKdBNqFDPJWtqcxqb8crCml
         3j/nWi+/fMa2xj2l19qaZPozrah6gJHhEi/r0cYd+7ll4GjjiETxum8zUukadc5TFzok
         GBSnn4F1nD6etXSmjy/jL6RBok7luMeZ2PHBaC0vsKB/D+aX5qYrDJCeWUobHD/lmlWR
         Zon77/TGSIRGyJzu3ayVMwLzpuqQcJWWTnrim+QqoKLC21/mFPjJFvvTDHx7antyUIDu
         ouPg==
X-Forwarded-Encrypted: i=1; AL+hErGEGVX/neZ7PgSBto1bPyTLKcPmduElop5eHvrlFBIIrlGrur6MdT1tdlFJ+hMovCVwAOX+mu1I5GabjzXttK3g0g==@vger.kernel.org
X-Gm-Message-State: AB4q+uEoApRS9yg2k68/5R8qZHyOrEWCOPH3x8DZfiIf+cqY9/cIzQRD
	T7EJQpvhq3vHT48NWpJYNKzoaJ8omfmnlOcWgl3mGl8O3fJansfFmYerAYmqlR6Rp30=
X-Gm-Gg: AZFdTZfA37OrCYpAaadREaAwDIHosLCl3J8prLz6EprBjY5EQRFXhe+f3dYLCB5JKxQ
	1BtqOtxTo0d0JtkBdRUyuKyX0xcHTEpv67Mbqa6n/dbgTPoSP5s0dUS/jNZRV5A394blf+Uv9du
	cN98pU4Ms2y2sjlBcY0Vhz3ChMTB+gvckmyxhOtBfJhHi6zAH7mOFXylqlxNGhLZwRkx3e33AKx
	mXDaFNwdGymRhvZfe5yo0cLUB+TXMWybNSEAxG1U/LM/DbDy+ogMLceuIF6UuUMsUr+AvVReOjV
	D9UVOUYnLK8LdVkYpEAhl/a/WTxcTNh0fjHGoIyGf4y+K452ARF7vT1IT2Ss80tiDj4f4MrecGI
	Ayb5pOMhJzMzLjhUmepowyHIJPmSVu7IFKzOWA0S+E7uy/7xpqtEjZdc9br4nEFdRP160w2EDK+
	IvUiZ7vT8WYKAqKUotnsxTiLlKHdPcv25eHBvrGkGBRQuLZuLEq9VcVZJqgLjlbmFgpd0J2Ou2z
	sI++CmuR+G2EZgP3polBhuLAKioijeQNES18tgjLjM/Gn6NNre6xxIvopsniFbaz3XNZnoVccro
	2hhOJ8g6alxCRs6n1ltlg0/YfV9qhLEKfNQ=
X-Received: by 2002:a05:7300:f692:b0:38a:cbdb:3695 with SMTP id 5a478bee46e88-38b27896b1dmr47584861eec.8.1798748977806;
        Thu, 31 Dec 2026 12:29:37 -0800 (PST)
Received: from dell ([82.117.226.23])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c15e18c351sm106315425c88.3.2026.12.31.12.29.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 12:29:37 -0800 (PST)
From: Yuansheng Yang <0xbeac@gmail.com>
To: Inki Dae <inki.dae@samsung.com>,
	Seung-Woo Kim <sw0312.kim@samsung.com>,
	Kyungmin Park <kyungmin.park@samsung.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>
Cc: Alim Akhtar <alim.akhtar@samsung.com>,
	dri-devel@lists.freedesktop.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	stable@vger.kernel.org
Subject: [PATCH] drm/exynos: fix G2D teardown after component master removal
Date: Fri,  1 Jan 2027 04:29:31 +0800
Message-ID: <20261231202931.3226161-1-0xbeac@gmail.com>
X-Mailer: git-send-email 2.53.0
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

g2d_remove() frees the G2D cmdlist DMA allocation through
g2d->drm_dev, but the component master may already have been unbound and
freed the drm_device.  Free the cmdlist in g2d_unbind() while the DRM
device is still alive, and clear g2d->drm_dev afterwards.

The G2D IRQ is devm-managed and therefore stays active until after
g2d_remove() returns, while g2d_remove() destroys the workqueue that the
IRQ handler uses.  Free the IRQ before destroying the workqueue.

Also register the DMA device before allocating the cmdlist so the
allocation and free use the same device.

Fixes: d7f1642c90ab ("drm/exynos: add G2D driver")
Signed-off-by: Yuansheng Yang <0xbeac@gmail.com>
---
 drivers/gpu/drm/exynos/exynos_drm_g2d.c | 16 +++++++++-------
 1 file changed, 9 insertions(+), 7 deletions(-)

diff --git a/drivers/gpu/drm/exynos/exynos_drm_g2d.c b/drivers/gpu/drm/exynos/exynos_drm_g2d.c
index 280c1a4..5dab63a 100644
--- a/drivers/gpu/drm/exynos/exynos_drm_g2d.c
+++ b/drivers/gpu/drm/exynos/exynos_drm_g2d.c
@@ -1407,17 +1407,17 @@ static int g2d_bind(struct device *dev, struct device *master, void *data)
 
 	g2d->drm_dev = drm_dev;
 
-	/* allocate dma-aware cmdlist buffer. */
-	ret = g2d_init_cmdlist(g2d);
+	ret = exynos_drm_register_dma(drm_dev, dev, &g2d->dma_priv);
 	if (ret < 0) {
-		dev_err(dev, "cmdlist init failed\n");
+		dev_err(dev, "failed to enable iommu.\n");
 		return ret;
 	}
 
-	ret = exynos_drm_register_dma(drm_dev, dev, &g2d->dma_priv);
+	/* allocate dma-aware cmdlist buffer. */
+	ret = g2d_init_cmdlist(g2d);
 	if (ret < 0) {
-		dev_err(dev, "failed to enable iommu.\n");
-		g2d_fini_cmdlist(g2d);
+		dev_err(dev, "cmdlist init failed\n");
+		exynos_drm_unregister_dma(drm_dev, dev, &g2d->dma_priv);
 		return ret;
 	}
 	priv->g2d_dev = dev;
@@ -1440,6 +1440,8 @@ static void g2d_unbind(struct device *dev, struct device *master, void *data)
 
 	cancel_work_sync(&g2d->runqueue_work);
 	exynos_drm_unregister_dma(g2d->drm_dev, dev, &g2d->dma_priv);
+	g2d_fini_cmdlist(g2d);
+	g2d->drm_dev = NULL;
 }
 
 static const struct component_ops g2d_component_ops = {
@@ -1543,7 +1545,7 @@ static void g2d_remove(struct platform_device *pdev)
 	pm_runtime_dont_use_autosuspend(&pdev->dev);
 	pm_runtime_disable(&pdev->dev);
 
-	g2d_fini_cmdlist(g2d);
+	devm_free_irq(&pdev->dev, g2d->irq, g2d);
 	destroy_workqueue(g2d->g2d_workq);
 	kmem_cache_destroy(g2d->runqueue_slab);
 }
base-commit: f69035c81d74357401522b7e4275fa6d7f482a85
-- 
2.53.0


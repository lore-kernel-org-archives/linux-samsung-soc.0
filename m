Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=45.254.49.198
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796728605;
	b=ayO7c0noKN5XAPzUEDrncDQMkb5o799JIR9waX4FOZqFmiMoRvjQH/6lhKPXhcj0Rtpp
	 km63BBK6x301svNijQA7T5Wsc3hor5+LUkyrxTmDbiRnmOqsotp76GKWP/hvsTb8xRT07
	 BwrMX8CRea+PGIDlNYgzHb1tVEMAyzKDjs1LzFQrTbQJtwB+NwQWpGpxEW7xXkOhW+obc
	 6aFjGlSh2kYWyJAINdCC3qgVJiki12c47Qnce/IVvqntVuNKWppnp7GIcF5VZpCL16wLJ
	 BAzJ1azqZbiYcnxo89ggK5wmCeWQPI+MCVhZkV0DLrgRG4d3A9ogW99KQigs5g7xxUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796728605;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-HM-Tid:X-HM-MType:
	 X-HM-Spam-Status:DKIM-Signature;
	bh=o3UXCprvWP9krweOwDPPdhZopFCl1yxMy44m/uICofE=;
	b=D2FM5wH6RZvszgbJx9f7MsIxNbEgk4zRMAysWzclb3MHJJ/fDkJgAVvIjYp1byXEi2mA
	 +VVDO/SSzq6IAaVbCbPBW3U/vVIgdXuPDkubFjWXtaY8ECH/TyaSMDPD55VipFBv2V0kb
	 F+G7dyHu2AAIeqBR3YOSLnOVXH0PHtJtvO+yCUrNfovVdjKLN/NWm8rBKei0O0coukUzU
	 pLrZI1I/vRp9kkqmWnAUUtEEXxAzHtElxveRcGy5qZUpj8QziZpweZ4AOmECMe5EA0/yE
	 /4Pbh7ymBoadk+hxQc2DtvZ8/fshMLyM6aVWkt3U1yFglO4ePXZfBaNNiWdsunHWkhA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=mail.sdu.edu.cn;
	spf=pass smtp.mailfrom=mail.sdu.edu.cn;
	dkim=pass header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=LrQ8NdQb;
	arc=none smtp.remote-ip=45.254.49.198
Received: from mail-m49198.qiye.163.com (mail-m49198.qiye.163.com [45.254.49.198])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A34C4606A687;
	Tue,  8 Dec 2026 11:16:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A34C4606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=mail.sdu.edu.cn
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=mail.sdu.edu.cn header.i=@mail.sdu.edu.cn header.a=rsa-sha256 header.s=default header.b=LrQ8NdQb
Received: from user.localdomain (unknown [223.80.110.101])
	by smtp.qiye.163.com (Hmail) with ESMTP id 702864751;
	Tue, 8 Dec 2026 19:16:37 +0800 (GMT+08:00)
From: Tian Xuechen <202300460064@mail.sdu.edu.cn>
To: s.nawrocki@samsung.com,
	mchehab@kernel.org
Cc: krzk@kernel.org,
	peter.griffin@linaro.org,
	alim.akhtar@samsung.com,
	sakari.ailus@linux.intel.com,
	linux-media@vger.kernel.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org
Subject: [PATCH] media: exynos4-is: Get camera clocks before populating child devices
Date: Tue,  8 Dec 2026 19:16:36 +0800
Message-Id: <20261208111636.2420985-1-202300460064@mail.sdu.edu.cn>
X-Mailer: git-send-email 2.34.1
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
X-HM-Tid: 0aa2555eab8c03a2kunm5835a67c12ce17
X-HM-MType: 10
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaGkpDVkJLSx8ZT01ITh5OSFYeHw
	5VEwETFhoSFyQUDg9ZV1kYEgtZQVlJSUhVQ0tVSkpLVUpLSllXWRYaDxIVHRRZQVlPS0hVSktJQk
	NDTFVKS0tVS1kG
DKIM-Signature: a=rsa-sha256;
	b=LrQ8NdQbW2CelrtqpVpiH838JS+C4euKYfaSBN0ovRtn/Pki1YKb4A/5ec9/de6cRQP9K2NQkoCtQQMVFsmeVMC4965MF+M5d/MVqGEaQRGxZlq0gKCnIWes8U2CWYbUN6Ah/FKp75f8RoPPpzUnYnV2/LjAPxXmJEqHlEon+HY=; c=relaxed/relaxed; s=default; d=mail.sdu.edu.cn; v=1;
	bh=o3UXCprvWP9krweOwDPPdhZopFCl1yxMy44m/uICofE=;
	h=date:mime-version:subject:message-id:from;

fimc_md_probe() creates the camera platform devices before looking up
the camera clocks. If the clock lookup fails, probe returns with the
children still registered.

Populate the children after acquiring the clocks, just before
registering their media entities. The clocks come from the SoC clock
controller and can be acquired before the camera children exist.

This issue was found by our static analysis tool under development.

Fixes: 7d3b26da468d ("media: samsung: exynos4-is: drop simple-bus from compatibles")
Signed-off-by: Tian Xuechen <202300460064@mail.sdu.edu.cn>
---
 drivers/media/platform/samsung/exynos4-is/media-dev.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/drivers/media/platform/samsung/exynos4-is/media-dev.c b/drivers/media/platform/samsung/exynos4-is/media-dev.c
index bc7087eb761a..729aba168b5a 100644
--- a/drivers/media/platform/samsung/exynos4-is/media-dev.c
+++ b/drivers/media/platform/samsung/exynos4-is/media-dev.c
@@ -1430,10 +1430,6 @@ static int fimc_md_probe(struct platform_device *pdev)
 	if (!fmd)
 		return -ENOMEM;
 
-	ret = of_platform_populate(dev->of_node, NULL, NULL, dev);
-	if (ret < 0)
-		return -ENOMEM;
-
 	spin_lock_init(&fmd->slock);
 	INIT_LIST_HEAD(&fmd->pipelines);
 	fmd->pdev = pdev;
@@ -1471,6 +1467,10 @@ static int fimc_md_probe(struct platform_device *pdev)
 
 	v4l2_async_nf_init(&fmd->subdev_notifier, &fmd->v4l2_dev);
 
+	ret = of_platform_populate(dev->of_node, NULL, NULL, dev);
+	if (ret < 0)
+		goto err_clk;
+
 	ret = fimc_md_register_platform_entities(fmd, dev->of_node);
 	if (ret)
 		goto err_clk;

base-commit: e7aa57247700733e52a8e2e4dee6a52c2a76de02

Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=154.81.10.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796641318;
	b=GfOcYFLQV8p8EDH6inRfxRugdAwJqNG2SGNrU5tFYpJ2SzPpE0AXH403WQHB/o9gjVlm
	 GyGr4FkQdaIRVpdMvsveIhuHChuc5l9oL/iXw7F0WMmEwm4ob3wI6ywmFGQ2CZNNA/LT3
	 yjyLFekejnYDBNHzZB8pNzsOvwPL2Ndy/VBhPuWJpBuJtb7QUlr1h6oJ4yupSdw9ZfI9Q
	 k/RyUpRaQvYvvTL+y48UWhCzUFs7is61hWfbYYDexY0e+vYRYMHVBdXmxl3m6YzzGYXJQ
	 k0eFA6dlmTNDIG/MOGNcGI6BIjdhOppxxI5WWoHAVSNcLo43WIh11vSwlA8UfZjFG6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796641318;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=8wdlz0LG+mt5/jNeMcYINGDfpLpelVy5XiXlc9r/roo=;
	b=XiCD9eduSUVJD9X+yydfDYamoVwW+V3j+Eb5Avc9uzqrioEDR0WHDm6Q5Wy+9uM4swTt
	 Zl6ECQcqN/+29T8LwlCjjQWFuJr8g09kNgV7Yg40Sj3hHoSh+5/U1Vd5h704qaLVsmrUD
	 KeL+V6GXr4pfURkDj6mHbotlBV38uT1sOxOoqL5vJqpWdbYVhOMoaLIhAfCvuzok7t4Hl
	 hpXr7TYMJeMQMTZWmBUriW6P4g0E88Y51Lecksd9hm8ycXWSPzLvAhleGL+tnP5nyLI9x
	 6ziENpY2loVlkItgkb4XZ9dlU6O4RsrxkaAIoInXo+IcrUW5zqYYtwG0WjbMWz7O7Tg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=ZDRh3+w0;
	arc=none smtp.remote-ip=154.81.10.154
Received: from mail-m10154.netease.com (mail-m10154.netease.com [154.81.10.154])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E524606A32D;
	Mon,  7 Dec 2026 11:01:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E524606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=ZDRh3+w0
Received: from zyb-HP-ProDesk-680-G2-MT.. (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 700072425;
	Mon, 7 Dec 2026 19:01:47 +0800 (GMT+08:00)
From: Damon Ding <damon.ding@rock-chips.com>
To: Neil Armstrong <neil.armstrong@linaro.org>,
	Robert Foss <rfoss@kernel.org>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	Jingoo Han <jingoohan1@gmail.com>,
	Inki Dae <inki.dae@samsung.com>,
	Seung-Woo Kim <sw0312.kim@samsung.com>,
	Kyungmin Park <kyungmin.park@samsung.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Heiko Stuebner <heiko@sntech.de>,
	Sandy Huang <hjc@rock-chips.com>,
	Andy Yan <andyshrk@163.com>
Cc: Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	Damon Ding <damon.ding@rock-chips.com>
Subject: [PATCH v9 14/21] drm/rockchip: analogix_dp: Unbind bridge when connector init fails
Date: Mon,  7 Dec 2026 19:01:05 +0800
Message-Id: <20261207110112.2487420-15-damon.ding@rock-chips.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261207110112.2487420-1-damon.ding@rock-chips.com>
References: <20261207110112.2487420-1-damon.ding@rock-chips.com>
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
X-HM-Tid: 0aa2502abb9e03a8kunm797fa635245f3c
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlDSBpIVkwZSkJPQhhNTk5NQlYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pKQk1VSktLVUpCWQY+
DKIM-Signature: a=rsa-sha256;
	b=ZDRh3+w0dadSqAjUVLGBIqKwLbOveZWA7zRjNfQDny28poNBqH92PT6GSs4fRlYWJltKtiVA6aLETcyGByL3hOXRECtfK1rQovXKipyAnctXSdbpmmwB6bJvsZiO+efyrjA/omC1GLgtgjc3/g6qikXzkZt1CC3Av8VjDbqJE1I=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=8wdlz0LG+mt5/jNeMcYINGDfpLpelVy5XiXlc9r/roo=;
	h=date:mime-version:subject:message-id:from;

The rockchip_dp_bind() returns without unwinding analogix_dp_bind()
when drm_bridge_connector_init() fails.  The aux device registered by
analogix_dp_bind() is then left behind with a dangling drm_dev
pointer, which could be accessed on later AUX transfers.

Call analogix_dp_unbind() in the error path to release the aux device.

Fixes: 99a49ff5ef7a ("drm/bridge: analogix_dp: Apply drm_bridge_connector helper")
Tested-by: Heiko Stuebner <heiko@sntech.de>
Signed-off-by: Damon Ding <damon.ding@rock-chips.com>

---

Changes in v6:
- Add Tested-by tag.

Changes in v7:
- Add Fixes tag.
---
 drivers/gpu/drm/rockchip/analogix_dp-rockchip.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/rockchip/analogix_dp-rockchip.c b/drivers/gpu/drm/rockchip/analogix_dp-rockchip.c
index 635146746b42..39eca3ec7160 100644
--- a/drivers/gpu/drm/rockchip/analogix_dp-rockchip.c
+++ b/drivers/gpu/drm/rockchip/analogix_dp-rockchip.c
@@ -419,6 +419,7 @@ static int rockchip_dp_bind(struct device *dev, struct device *master,
 	if (IS_ERR(connector)) {
 		ret = PTR_ERR(connector);
 		dev_err(dp->dev, "Failed to initialize bridge_connector\n");
+		analogix_dp_unbind(dp->adp);
 		goto err_cleanup_encoder;
 	}
 
-- 
2.34.1


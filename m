Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.79.60.74
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796641319;
	b=CghAWAdAqVNTf9wmaVJYebtyksTDa+JVVMpzC4/h6Q8/6S66csI2U4hOaVZEHp6gLClm
	 o8+0qaoAbEUQxNLJ0YCqFG9uBrm7z7BDe3ASkJ3oNNIYxBAJA+l0k+Jro8QlzXPdT09q1
	 9js42SU5r+BPwZ4Q0ViIFMlaoJhLyM+aCjKoqwAyXmqJ3NClxqlBJ9UmDc9ddKVHhO1fN
	 bKD+7UjsomfMJj8Azc/rkOqlO4UmXbiK7EOSF5siV4BT0f2KV+C4wUDjDWYg/uKbsfAFn
	 2f/fJ7kqpRZDq8xmcwqyEVdIMO1R8Tqjqzug9k0uHEA9EoygN8S7UkCJ4uIX3GfVFig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796641319;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=p4zmPdPsDeiWHAtXZWhH+tPhJrTy6vvnSAwhPV5ND4Q=;
	b=IbyoZULUFK4ujZuDDR8jjps54x46rcZoPlMOrngpEQXJj9d8HjCp/IeeRt15TvjMs0/S
	 eCfrmn6fSVwIacJ6PfERVbI9RciAdStFCnwv6J3pbCt7hN0o8xO1Zr7E1DgouRRcuqkEY
	 NQLXfX0/0sfsIscT2QNuQ1dv1NFgINci8m2GRpJonwjjS77H8nd7EQYPwOOGauNcpXJDF
	 Vz4TlYPzhel0gSNmSYhhmHyiv8JffSBJpdV2iEG7MV7b8nbqw3Z4Tb5xiVjlJR3yARQM7
	 xbYC5jbxjgIihKHyrZ5M0DY6fsbpK7zKUN32OqkvvHWQJj/hbJxtgS5BFBenJTXBChA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=HDWEB5YJ;
	arc=none smtp.remote-ip=210.79.60.74
Received: from mail-m6074.netease.com (mail-m6074.netease.com [210.79.60.74])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B5BC0606A690;
	Mon,  7 Dec 2026 11:01:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B5BC0606A690
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=HDWEB5YJ
Received: from zyb-HP-ProDesk-680-G2-MT.. (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 7000727d9;
	Mon, 7 Dec 2026 19:01:48 +0800 (GMT+08:00)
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
Subject: [PATCH v9 15/21] drm/exynos: exynos_dp: Unbind bridge when connector init fails
Date: Mon,  7 Dec 2026 19:01:06 +0800
Message-Id: <20261207110112.2487420-16-damon.ding@rock-chips.com>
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
X-HM-Tid: 0aa2502ac0b703a8kunm797fa635245f48
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVlCTB9IVk9LHk5IGU5KSk4ZGFYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pKQk1VSktLVUpCWQY+
DKIM-Signature: a=rsa-sha256;
	b=HDWEB5YJJVJo5Wxc39ZGFJyboO3PiVM+ICwmyMjwdimw1zfd65IzRS24lCrZFVba8DsToGo5pHIXxUuuegJqcQrKrKfWNfkj9WikAJEfhyq1vhXSKybjwDkQsqvQ1UzgqtydpCAEncVum6zBNiHtx3IjbeAtUGft+UkVWnZR1sM=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=p4zmPdPsDeiWHAtXZWhH+tPhJrTy6vvnSAwhPV5ND4Q=;
	h=date:mime-version:subject:message-id:from;

The exynos_dp_bind() returns without unwinding analogix_dp_bind() when
drm_bridge_connector_init() fails.  The aux device registered by
analogix_dp_bind() is then left behind with a dangling drm_dev
pointer, which could be accessed on later AUX transfers.

Call analogix_dp_unbind() in the error path to release the aux device.

Fixes: 99a49ff5ef7a ("drm/bridge: analogix_dp: Apply drm_bridge_connector helper")
Tested-by: Marek Szyprowski <m.szyprowski@samsung.com>
Signed-off-by: Damon Ding <damon.ding@rock-chips.com>

---

Changes in v6:
- Add Tested-by tag.

Changes in v7:
- Add Fixes tag.
---
 drivers/gpu/drm/exynos/exynos_dp.c | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/exynos/exynos_dp.c b/drivers/gpu/drm/exynos/exynos_dp.c
index 572e261e09da..86dc53014fff 100644
--- a/drivers/gpu/drm/exynos/exynos_dp.c
+++ b/drivers/gpu/drm/exynos/exynos_dp.c
@@ -121,6 +121,7 @@ static int exynos_dp_bind(struct device *dev, struct device *master, void *data)
 	if (IS_ERR(connector)) {
 		ret = PTR_ERR(connector);
 		dev_err(dp->dev, "Failed to initialize bridge_connector\n");
+		analogix_dp_unbind(dp->adp);
 		return ret;
 	}
 
-- 
2.34.1


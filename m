Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.236.53.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796641303;
	b=fTgqW4fDU9LLtUGnm83yfG27S9X/Pgwxml6QOXMr1ePaw7h2GJJxzCZ0rPcVKNxg825Z
	 CJQW6KMUdLz0v6NQrIwMSqYB2eqpzgZoQ3uuYT4CxKIqtuK+AZMUrP+ombigNm8zpiRK3
	 GnubiBWz/CcMfP6gd2KgklUYR38riWFgy2vJlACKGDWhocXQJs2T791NuKqxhX5LWhneL
	 +1/pR+o491AvhoewXMKV17YJAoCv4vKCZo5z2+0TZjmGfHAVwJL0k8xcYPmQkBInVqMD0
	 X++OVkX+HZ4uSTqPLAugwzxUZLheGJ295rKG9xnHer8SKm3RB0EHYu5Ez1l5LRiVZrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796641303;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=phcf8fYSjH1q86JncCt43uZFuwI97rYCrLRi4cGb0JI=;
	b=D5CUPFVGYgZKgd+uuPCHV8+MeTHpU7YP+tiQ+rMVvqhK6mZJPE4bYuguspW/X7xhLOTU
	 cSota8NQi2SdPZGQTnd9aYLe1qvQecvwhA4YuneOTfCwaz+oy+cK95vQ/9fvTmjMx8gUs
	 wkjUy+UDg6BvrikJ+/p0ClbHfJuHkyBG84wqZAgqGBhWBH65JaS7rguJKbPuFyNNmOopc
	 J/PRQAe5NjKQZyK9Ginv23hkbCOL+RQPr5wMY3xs7fTGQSQtcLTMEXM0YWqRgaIOcCvl7
	 LtYERNzhYHG/Hn5VXjNW7pNaJYedJLv63+V27Lhl7754J9Hze+82/TG+hPDnxxtKMjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=P9ZtZ+bZ;
	arc=none smtp.remote-ip=160.236.53.10
Received: from mail-m1602365310.xmail.ntesmail.com (mail-m1602365310.xmail.ntesmail.com [160.236.53.10])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39646606A31F;
	Mon,  7 Dec 2026 11:01:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 39646606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=P9ZtZ+bZ
Received: from zyb-HP-ProDesk-680-G2-MT.. (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 70006ebee;
	Mon, 7 Dec 2026 19:01:30 +0800 (GMT+08:00)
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
Subject: [PATCH v9 01/21] drm/bridge: Select VIDEOMODE_HELPERS for DRM_OF_DISPLAY_MODE_BRIDGE
Date: Mon,  7 Dec 2026 19:00:52 +0800
Message-Id: <20261207110112.2487420-2-damon.ding@rock-chips.com>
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
X-HM-Tid: 0aa2502a774003a8kunm797fa635245eb3
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZQh8eVktKTksYHkpNTxoZGFYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pKQk1VSktLVUpCWQY+
DKIM-Signature: a=rsa-sha256;
	b=P9ZtZ+bZtDE2EWfEjHGS6WPEMCCMP5sKxgLXAZHZKUBpC5G6HzI22LEwR69GEAAj9/U2Z8CO+84bg2e611nQ13Iq3PNvstXX655MBMU3PS/o12o2PtS3LZ5tzn4oJHnNnQES2l4ZLzxUH/T+JYd6iH5GsgV+TIMJH2G4/Wk/cZk=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=phcf8fYSjH1q86JncCt43uZFuwI97rYCrLRi4cGb0JI=;
	h=date:mime-version:subject:message-id:from;

The of-display-mode-bridge driver calls of_get_drm_display_mode(),
which is provided when VIDEOMODE_HELPERS is selected. So far the
dependency has been satisfied by the users selecting VIDEOMODE_HELPERS
themselves (e.g. the Exynos and i.MX DRM drivers), which breaks as soon
as a user does not, resulting in undefined references to the
of_get_drm_display_mode() at link time.

Select VIDEOMODE_HELPERS from DRM_OF_DISPLAY_MODE_BRIDGE, so that the
dependency is always satisfied.

Fixes: ba2db93cf3d5 ("drm/bridge: Move legacy bridge driver out of imx directory for multi-platform use")
Signed-off-by: Damon Ding <damon.ding@rock-chips.com>

---

Changes in v9:
- Add Fixes tag. (Sashiko)
---
 drivers/gpu/drm/bridge/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/drivers/gpu/drm/bridge/Kconfig b/drivers/gpu/drm/bridge/Kconfig
index c7da6b02d7b6..f717523014e8 100644
--- a/drivers/gpu/drm/bridge/Kconfig
+++ b/drivers/gpu/drm/bridge/Kconfig
@@ -266,6 +266,7 @@ config DRM_NXP_PTN3460
 config DRM_OF_DISPLAY_MODE_BRIDGE
 	tristate
 	depends on DRM_BRIDGE && OF
+	select VIDEOMODE_HELPERS
 	help
 	  This is a DRM bridge implementation that uses of_get_drm_display_mode
 	  to acquire display mode.
-- 
2.34.1


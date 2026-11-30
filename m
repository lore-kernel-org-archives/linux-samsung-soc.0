Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.79.60.98
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796039601;
	b=Se/BvFBn+RwvAXd32sRQC6D2bVBk5wFt+ykCa+1Hp6c5PnEsGvdqEJGk9LfDEYKKCfI5
	 iIZxWLP95Zfh46WAiYUvtowqdSZc0P8cERRFiEIUlFarpfovH9ZsPN9mjliSadVljq32w
	 LMvnDeSsT/1Zv1YhQT9D+5fzhBHy9eN9EOWoggPj8d+gWoO+Le7vegC2GPJ6QNG2/w1m1
	 7aIc32TT6BVa1k8pTa7eSPMr1RIqZnIm84H9GgZOCh4uXqa5UiQVpj3gmoPorJcki8+v8
	 ecm61FpHfEkMvJcVCaJVSSld0HECrk1kxdLJyh0pORXkUrNDl/648HWaZ1+Q/3WeR2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796039601;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=80wam7NVKgH3O2F9cshM67R6DyozoJjvMXzF6HQQCyw=;
	b=NkKi2PZSgL6aA0w2zsr0SkQiCGcsd+OYHYGUke30cTvGehwbcQjahxR9BNmH7Fd/rYGn
	 kTwsI/xyInWNOVYkC2MDlXAnZN27wVuDLgpudDj8RMZqxAPkyLYAwZQW/Ut1ZIT6VVCtf
	 AYAI7QqS8zi2aQTlpko7fmxUpx2WAcHVesMMCQ2eptOTYRswOTn3R2tktbI3sPspC9NhY
	 St0vvJHl9tzRx8UPC14YNug+0/EajsIFpaQX/9YeggxB3KqVmG9Q90KTH0qc/0Cn9Sxa0
	 3dlzTdH3hTZ1ELll3Ho/ecdUo4H88TKvK68/ctR2+xnRfdM2Rtf00O8I3YtQfobG4CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=d9r0+sI4;
	arc=none smtp.remote-ip=210.79.60.98
Received: from mail-m6098.netease.com (mail-m6098.netease.com [210.79.60.98])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52DF7606C425;
	Mon, 30 Nov 2026 11:53:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 52DF7606C425
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=d9r0+sI4
Received: from zyb-HP-ProDesk-680-G2-MT.. (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 568433e76;
	Mon, 30 Nov 2026 19:53:08 +0800 (GMT+08:00)
From: Damon Ding <damon.ding@rock-chips.com>
To: Andrzej Hajda <andrzej.hajda@intel.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Robert Foss <rfoss@kernel.org>,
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
	Jonas Karlman <jonas@kwiboo.se>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Dmitry Baryshkov <dmitry.baryshkov@oss.qualcomm.com>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	Chaoyi Chen <chaoyi.chen@rock-chips.com>,
	linux-kernel@vger.kernel.org,
	dri-devel@lists.freedesktop.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	Damon Ding <damon.ding@rock-chips.com>
Subject: [PATCH v8 20/20] MAINTAINERS: Add entry for Analogix DP controller bridge
Date: Mon, 30 Nov 2026 19:51:52 +0800
Message-Id: <20261130115152.1797928-21-damon.ding@rock-chips.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261130115152.1797928-1-damon.ding@rock-chips.com>
References: <20261130115152.1797928-1-damon.ding@rock-chips.com>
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
X-HM-Tid: 0aa22c4d3b4703a8kunm7cbe3259a518bd
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZSRpDVkhLTkoaGU5NGEkYHlYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pKQk1VSktLVUpCWQY+
DKIM-Signature: a=rsa-sha256;
	b=d9r0+sI4XACF0LJkGAgL5KSyPHKeWXUSVMQT67MRqvk3OBSIYYKKvyD53CCCgeBqbjTTgicbT68zNIX1hdo+/7jDZAtBW9aebjSshY92ExUdUHaa8mfWW78tH9BRFa6zeGZsvZ0SitAeQtWqIpnhe4JfSPsBUsUoC0OBvCh84lw=; s=default; c=relaxed/relaxed; d=rock-chips.com; v=1;
	bh=80wam7NVKgH3O2F9cshM67R6DyozoJjvMXzF6HQQCyw=;
	h=date:mime-version:subject:message-id:from;

Add a MAINTAINERS entry for the Analogix DP controller bridge, covering
the core bridge driver, its register helpers, the public header and the
DT binding, so that get_maintainer.pl routes related patches correctly.

Signed-off-by: Damon Ding <damon.ding@rock-chips.com>
---
 MAINTAINERS | 11 +++++++++++
 1 file changed, 11 insertions(+)

diff --git a/MAINTAINERS b/MAINTAINERS
index 95a897dee61b..fc839f2cfebf 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -8237,6 +8237,17 @@ S:	Supported
 T:	git https://gitlab.freedesktop.org/drm/misc/kernel.git
 F:	drivers/gpu/drm/sun4i/sun8i*
 
+DRM DRIVER FOR ANALOGIX DISPLAYPORT BRIDGE
+M:	Damon Ding <damon.ding@rock-chips.com>
+L:	dri-devel@lists.freedesktop.org
+S:	Maintained
+T:	git https://gitlab.freedesktop.org/drm/misc/kernel.git
+F:	Documentation/devicetree/bindings/display/bridge/analogix,dp.yaml
+F:	drivers/gpu/drm/bridge/analogix/Kconfig
+F:	drivers/gpu/drm/bridge/analogix/Makefile
+F:	drivers/gpu/drm/bridge/analogix/analogix_dp_*
+F:	include/drm/bridge/analogix_dp.h
+
 DRM DRIVER FOR APPLE TOUCH BARS
 M:	Aun-Ali Zaidi <admin@kodeit.net>
 M:	Aditya Garg <aditya.garg@linux.dev>
-- 
2.34.1


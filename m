Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.209.128.120
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796641329;
	b=a9jFNCiQp09/fGPVcondZRM9ubEFjdb9GQO6zM268YSXu9NKqA2ZPXpe0mI0FMaZvolf
	 k+VT4GTvo6+a/HzUjr3vNw4TYzDCz2iTyfoW+AKjAV3OZBynj3MF4P1FB96IO421nerNR
	 6mAdV9YNXt/0aTPUfWEVrONytTxWL5pDKqowNw8hqKlVNk2dx2AssoKbTQ07LRUbInzpJ
	 2Xi2Bw2/z4htBoGRuWtjFp6/F2Y5mFIwTywlCU39PFrChq0LVIR6PQ3Ucttw7qTqcB1jz
	 f1j9ZF9EKeyUxKuzAAtbNX/gTlnGG7jNk+pwHuKIeFzoS9u4PDBoF5TBLUz4CJ+c6bQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796641329;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=80wam7NVKgH3O2F9cshM67R6DyozoJjvMXzF6HQQCyw=;
	b=bKETzFOOQ7UVgx9OArOETy+JPcJZ8Qzl98SmuSLy/gGBFN2diwJxZSoaRQ2A8ooDrRjj
	 +9FcGvRxZe8/HDrGVi0hzEavCN7w/GEDUq7K9wQvw0e//K5g1e5p+XwRJXowyctZsM7/c
	 fzXyPCTo1WbO/XXHZSGRu3sN7NOM1TOXcNjzZ39I14ERejzwT1ux0oBCdTivG4fgj3pgW
	 17EpkIkrTJ/3h8VG+9uTTiGYuJoSSWWs5ed/OPzrjYs1pQQPjJUTpXwh4L6M67lDQycU7
	 3X5iecnzxBvdn3TvLk4JiqPAJfDFUBrBARcerjDX60iiIXGsmEN7QQD5Hm9EJXS3RsA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=DHWB3wIc;
	arc=none smtp.remote-ip=103.209.128.120
Received: from mail-m128120.netease.com (mail-m128120.netease.com [103.209.128.120])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5D24D606A6BF;
	Mon,  7 Dec 2026 11:02:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5D24D606A6BF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=DHWB3wIc
Received: from zyb-HP-ProDesk-680-G2-MT.. (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 700072a26;
	Mon, 7 Dec 2026 19:01:56 +0800 (GMT+08:00)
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
Subject: [PATCH v9 21/21] MAINTAINERS: Add entry for Analogix DP controller bridge
Date: Mon,  7 Dec 2026 19:01:12 +0800
Message-Id: <20261207110112.2487420-22-damon.ding@rock-chips.com>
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
X-HM-Tid: 0aa2502adff703a8kunm797fa635245f7b
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkaHksaVklNTE8ZSx1LHR0aGlYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pKQk1VSktLVUpCWQY+
DKIM-Signature: a=rsa-sha256;
	b=DHWB3wIcTvUtZnM9H5kKjgaFJWkR885rCX81QNGa+4jQlmxfQT6Ve8w8wAj0l/FdVcKxqnzVIc/RCm5w9BzonDbH4YBCZrFtemm5W/g8AHv8ZIHniJwmHW01Fv5bcDkPSu44eSB9hFxdkN5GDEjFH9ImNJDNB2ep+ZEoDcuvJgw=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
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


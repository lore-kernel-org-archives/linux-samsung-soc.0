Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=160.236.52.143
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796641325;
	b=mjao/AVjx4aXGI+AOR5uiFn1Cc57Uysbu1LlEYTmbOlKK68KQL8+epIk2BCwAl0t6nao
	 6d5zy2RLbsrQ5++UziY2W3FEccgBxW6sn813E8YySHv2UtLHw2TgMog6nLunz3E6QiPyw
	 urkAffDAqgQgujR2YkxpoYfRQtrF3iA8/bQflBOkjxtrpG16d0lsOy44cF6sTOVpLZktC
	 IXbuLGlRf3IgbkR3uxt7e4wH+MYmsouium6JJq6a/nuDPwVxkI0uy3T/ciIOHbF1+DEd4
	 +4uj/ycd6pnokI7ZVaJSXFSl9CHFk8pO5CI7G3Mcj2Xy84Co+ElQDqJ8Kc6Ro8pXNTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796641325;
	h=DMARC-Filter:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding:
	 X-HM-Tid:X-HM-MType:X-HM-Spam-Status:DKIM-Signature;
	bh=AYsT1KGoHNtr7Cn/ig05Eph9VRcP9HgcSxt2sDEmv84=;
	b=0shs8xh6JjCkNLffM/XjUxl4j8W8Me6AZz7xMA5WzYAG+80dnoQvqzRmAYQU2w5yE2n6
	 iKs1bSbsmhV0L+f+46nsa1dT62T+v/jJwpc2qOuawyFJfzpRy3rRhXhmZAcxKJEB6SuUB
	 XFjayJLQeWdMQiy5EJO00BBo2LY0S1s7bXqu8ULH6Gl15bfY0eziwZo7w8a4YvDabnaHc
	 Bo629IY8Ybinbezf5T2+1XsH96wwSEbFvsglPFAnJvP7JkQC0h/HsgNW4NHT6Oy8DCenX
	 0QiwV8URILatIUMDznfYjIgFO4uo4nId4oP8SR/oPkBTTy58npBqs+flfbNdmEj5I0g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=rock-chips.com;
	spf=pass smtp.mailfrom=rock-chips.com;
	dkim=pass header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=Mr4cyToL;
	arc=none smtp.remote-ip=160.236.52.143
Received: from mail-m16023652143.xmail.ntesmail.com (mail-m16023652143.xmail.ntesmail.com [160.236.52.143])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC92B606A6BF;
	Mon,  7 Dec 2026 11:02:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC92B606A6BF
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=rock-chips.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=rock-chips.com header.i=@rock-chips.com header.a=rsa-sha256 header.s=default header.b=Mr4cyToL
Received: from zyb-HP-ProDesk-680-G2-MT.. (unknown [61.154.14.86])
	by smtp.qiye.163.com (Hmail) with ESMTP id 700072d8c;
	Mon, 7 Dec 2026 19:01:54 +0800 (GMT+08:00)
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
Subject: [PATCH v9 19/21] drm/bridge: analogix_dp: Drop plug status polling in analogix_dp_detect_hpd()
Date: Mon,  7 Dec 2026 19:01:10 +0800
Message-Id: <20261207110112.2487420-20-damon.ding@rock-chips.com>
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
X-HM-Tid: 0aa2502ad50603a8kunm797fa635245f68
X-HM-MType: 1
X-HM-Spam-Status: e1kfGhgUHx5ZQUpXWQgPGg8OCBgUHx5ZQUlOS1dZFg8aDwILHllBWSg2Ly
	tZV1koWUFITzdXWRgWCB1ZQUpXWS1ZQUlXWQ8JGhUIEh9ZQVkZHU9CVkxCGEoZSk5JSxkdSFYVFA
	kWGhdVEwETFhoSFyQUDg9ZV1kYEgtZQVlNSlVKTk9VSk9VQ01ZV1kWGg8SFR0UWUFZT0tIVUpLSE
	pKQk1VSktLVUpCWQY+
DKIM-Signature: a=rsa-sha256;
	b=Mr4cyToLQkvK6YLtCEzRkyxGwdZ+gWA8YCmTE2Ac+JbcIqBNuK+Bm9lAVkyuyUSd6EXmigZlc1H16P7pQHCvhLhzV+BjZfNLNTK5YLnAuk3pNd/mgpagFDSJ21LeMJCxw/o6cJ83WZixswTlf7yJjTPT/jeSX77yNz/D5SjfhDI=; c=relaxed/relaxed; s=default; d=rock-chips.com; v=1;
	bh=AYsT1KGoHNtr7Cn/ig05Eph9VRcP9HgcSxt2sDEmv84=;
	h=date:mime-version:subject:message-id:from;

The polling is not needed. For the boards with "force-hpd", the plug
status never asserts, so the polling adds an extra delay of about 100ms
per call before applying force-hpd. For the other boards, reading the
plug status once is enough.

Read the plug status once, applying force-hpd first when it is set.

Signed-off-by: Damon Ding <damon.ding@rock-chips.com>

---

Changes in v9:
- Add this patch to drop the redundant plug status polling in
  analogix_dp_detect_hpd(), to avoid the unnecessary delay of at least
  100ms on the boards with "force-hpd" during boot and system resume.
---
 .../drm/bridge/analogix/analogix_dp_core.c    | 32 ++-----------------
 1 file changed, 3 insertions(+), 29 deletions(-)

diff --git a/drivers/gpu/drm/bridge/analogix/analogix_dp_core.c b/drivers/gpu/drm/bridge/analogix/analogix_dp_core.c
index 5d530e8a74ac..3bd7fbcab3ea 100644
--- a/drivers/gpu/drm/bridge/analogix/analogix_dp_core.c
+++ b/drivers/gpu/drm/bridge/analogix/analogix_dp_core.c
@@ -88,40 +88,14 @@ static void analogix_dp_init_dp(struct analogix_dp_device *dp)
 
 static int analogix_dp_detect_hpd(struct analogix_dp_device *dp)
 {
-	int timeout_loop = 0;
-
-	while (timeout_loop < DP_TIMEOUT_LOOP_COUNT) {
-		if (analogix_dp_get_plug_in_status(dp) == 0)
-			return 0;
-
-		timeout_loop++;
-		usleep_range(1000, 1100);
-	}
-
-	/*
-	 * Some edp screen do not have hpd signal, so we can't just
-	 * return failed when hpd plug in detect failed, DT property
-	 * "force-hpd" would indicate whether driver need this.
-	 */
-	if (!dp->force_hpd)
-		return -ETIMEDOUT;
-
-	/*
-	 * The eDP TRM indicate that if HPD_STATUS(RO) is 0, AUX CH
-	 * will not work, so we need to give a force hpd action to
-	 * set HPD_STATUS manually.
-	 */
-	dev_dbg(dp->dev, "failed to get hpd plug status, try to force hpd\n");
-
-	analogix_dp_force_hpd(dp);
+	if (dp->force_hpd)
+		analogix_dp_force_hpd(dp);
 
 	if (analogix_dp_get_plug_in_status(dp) != 0) {
-		dev_err(dp->dev, "failed to get hpd plug in status\n");
+		dev_dbg(dp->dev, "hpd status is detected as disconnected\n");
 		return -EINVAL;
 	}
 
-	dev_dbg(dp->dev, "success to get plug in status after force hpd\n");
-
 	return 0;
 }
 
-- 
2.34.1


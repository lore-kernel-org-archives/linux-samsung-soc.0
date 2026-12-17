Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.118.77.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797523769;
	b=M7hTl8XmgBsB+80yD0HDZ3VbFdq2GFaEPKf83W2j6p/kBiZWzaIN33DFneJgqoqWY08P
	 pmQtBupQF1sTGwk6yIDZGt/qQGt+tC1Ph3Ky7+u5uW9FGZW77n7R5JWzOKoCE/kd0NDAO
	 xAFGF6So3zQz+UNUzrQA1MXM9faDQTMefyYKv20PanmgwlQy6T6frcwzRiXUtgC63qLaz
	 PVcMlWFQ9YwIOnIoN6lX/9pe83+ahns7fj60wmmWQebVHF0QCZOui+oPv/qY+f1E2IY9T
	 Zyg1brCcDZkHhttgRoqFbPfuV6onDVyzbMcAKub9PC/ngiOvisU3zf+C5kTtkr1ARsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797523769;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:MIME-Version:
	 Content-Transfer-Encoding:X-CMS-MailID:X-Msg-Generator:Content-Type:
	 X-RootMTR:X-EPHeader:X-CMS-RootMailID:References;
	bh=2bPJbMFAghVN5Z4xeCZQeNXKJ97BcSB6qsKT5WYpTK0=;
	b=FlJR1eLCsJHos2zDM6GixgNsfPt7UX8yanDQWnn5WP/m2Ye/1YLHBQrW3j1TuEppg/DK
	 WxWylDMJu26HewJIrO8wIAqmTgOUCYp0F410qnCzGbqx7UfpgyCmIwOAv8EN16DQAx5Xx
	 ugBXHmVU2ekgY77f0Mbl6sWhUfyC4XxUev08uUIHFA0ReKxhZptP0Hv0lkDNTG/Jk+7xR
	 +iR9fllkY0+djRndkdUf3Gl2/gEyq8TOEK5pI16zzTyb1+sx+CDgSLFYcGPfMpfkFRW8U
	 1ZomTsdWZhdpzHJAE2poPJff1TPWSQeT8OftLiJG3/m8ZBCxgOrt3aqa7oIA20ieXHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=YSogwzPQ;
	arc=none smtp.remote-ip=210.118.77.12
Received: from mailout2.w1.samsung.com (mailout2.w1.samsung.com [210.118.77.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38382606A323
	for <linux-samsung-soc@vger.kernel.org>; Thu, 17 Dec 2026 16:09:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38382606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=YSogwzPQ
Received: from eucas1p2.samsung.com (unknown [182.198.249.207])
	by mailout2.w1.samsung.com (KnoxPortal) with ESMTP id 20261217160926euoutp02a431b267a7132cd0f22e96fc5aca7271~yFledEgTU0336203362euoutp02C
	for <linux-samsung-soc@vger.kernel.org>; Thu, 17 Dec 2026 16:09:26 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.w1.samsung.com 20261217160926euoutp02a431b267a7132cd0f22e96fc5aca7271~yFledEgTU0336203362euoutp02C
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1797523766;
	bh=2bPJbMFAghVN5Z4xeCZQeNXKJ97BcSB6qsKT5WYpTK0=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=YSogwzPQe89GL/emegW1pm6kaDO80dGc5DMc2R/Lx7JYjHv+CNzIMWPTUGhi/V+O5
	 IERICIPhTovs+903rurTJxKddF7SNYvVxvGVqfEPrdMFhytx19n/fTUYciWaNcJq02
	 VT/WroLLBSR/TwQyilbjKJswC+cuVaaMe2lySE0Y=
Received: from eusmtip1.samsung.com (unknown [203.254.199.221]) by
	eucas1p1.samsung.com (KnoxPortal) with ESMTPA id
	20261217160926eucas1p1646fe091fa497246c627650faf4c1d28~yFleCx0wW2127621276eucas1p1C;
	Thu, 17 Dec 2026 16:09:26 +0000 (GMT)
Received: from AMDC4653.digital.local (unknown [106.120.51.32]) by
	eusmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261217160925eusmtip1a784d07a38f5aa5cb5bb61ffdbe255b6~yFldek4WF2112721127eusmtip1e;
	Thu, 17 Dec 2026 16:09:25 +0000 (GMT)
From: Marek Szyprowski <m.szyprowski@samsung.com>
To: dri-devel@lists.freedesktop.org, linux-samsung-soc@vger.kernel.org
Cc: Marek Szyprowski <m.szyprowski@samsung.com>, Inki Dae
	<inki.dae@samsung.com>, Seung-Woo Kim <sw0312.kim@samsung.com>, Andrzej
	Hajda <andrzej.hajda@intel.com>, David Airlie <airlied@gmail.com>, Simona
	Vetter <simona@ffwll.ch>, Krzysztof Kozlowski <krzk@kernel.org>, Peter
	Griffin <peter.griffin@linaro.org>, Alim Akhtar <alim.akhtar@samsung.com>,
	Maxime Ripard <mripard@kernel.org>
Subject: [PATCH v2 1/2] drm/bridge: samsung-dsim: Unregister the TE
 interrupt before detaching
Date: Thu, 17 Dec 2026 17:09:14 +0100
Message-ID: <20261217160917.2405309-2-m.szyprowski@samsung.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261217160917.2405309-1-m.szyprowski@samsung.com>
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
X-CMS-MailID: 20261217160926eucas1p1646fe091fa497246c627650faf4c1d28
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261217160926eucas1p1646fe091fa497246c627650faf4c1d28
X-EPHeader: CA
X-CMS-RootMailID: 20261217160926eucas1p1646fe091fa497246c627650faf4c1d28
References: <20261217160917.2405309-1-m.szyprowski@samsung.com>
	<CGME20261217160926eucas1p1646fe091fa497246c627650faf4c1d28@eucas1p1.samsung.com>

samsung_dsim_host_detach() called the platform detach hook before it
unregistered the TE interrupt. A platform can tear down the DRM objects
used by the TE interrupt handler from that hook, for example by removing
the component that owns them, so the handler could still run on freed
objects.

Unregister the TE interrupt first.

Signed-off-by: Marek Szyprowski <m.szyprowski@samsung.com>
---
 drivers/gpu/drm/bridge/samsung-dsim.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/bridge/samsung-dsim.c b/drivers/gpu/drm/bridge/samsung-dsim.c
index 480e568dd2c9..ebb7e8571c50 100644
--- a/drivers/gpu/drm/bridge/samsung-dsim.c
+++ b/drivers/gpu/drm/bridge/samsung-dsim.c
@@ -1989,13 +1989,17 @@ static int samsung_dsim_host_detach(struct mipi_dsi_host *host,
 	struct samsung_dsim *dsi = host_to_dsi(host);
 	const struct samsung_dsim_plat_data *pdata = dsi->plat_data;
 
+	/*
+	 * The TE interrupt handler may use objects owned by the DRM device,
+	 * which can be torn down by the detach hook. Stop it first.
+	 */
+	samsung_dsim_unregister_te_irq(dsi);
+
 	if (pdata->host_ops && pdata->host_ops->detach)
 		pdata->host_ops->detach(dsi, device);
 
 	drm_bridge_clear_and_put(&dsi->bridge.next_bridge);
 
-	samsung_dsim_unregister_te_irq(dsi);
-
 	drm_bridge_remove(&dsi->bridge);
 
 	return 0;
-- 
2.43.0


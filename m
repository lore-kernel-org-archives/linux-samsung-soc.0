Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=210.118.77.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797523769;
	b=KyLF93LhekcU1vxuXV4H4Dfcj6c5U91T0SXL4LdUEjN76eYVL14eEajzqy5A7aYvBW1x
	 0aX2jqxr3WpuxIT/7hCVqtN4du1S9FPhaKnuL1XaTWas62cWcJ/t5sJosFh33wcFei/Ir
	 EO4zQtBBhMOQ1UEjwc73fUrVO0gwKVXgTkO537CCBpzus5f7YwAyTmhWUtqbzsWnmyjFW
	 KwnTVvHXZ0omHbKy0SiAPq0atMCJl7F7GTOfysw0daoabbsOP+3SxGN+bpERn1tnYjPkI
	 obIiW85PsViC9Jxl12V1r/bcw197OfmHSxDzupC7dLPKWR9Eab8WH1ZyUXeRAqIAz1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797523769;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding:X-CMS-MailID:X-Msg-Generator:Content-Type:
	 X-RootMTR:X-EPHeader:X-CMS-RootMailID:References;
	bh=HPr46Y9dBQEfeH2HUeq8gvjGlpDM2aJlu5tv61vdlJ0=;
	b=kjyFLjMfUOMLjP1jWlpn6xan0YcT/6TaMGRzFx5651576WfFVC4Cjdzbyig0OSfTT03g
	 qWsqDYQvPixfqNTkpLSUOcIym/9nPy7uCmWpbeHkMh/J5Yxo0FAABAuHiahdw1aLyBY4u
	 0sZRaYzL5hV/YZi/awtQACo7UK55lw9LUiHRo9+wkI3HhzobKubFp4MHcepa5BkZvBHit
	 c6tIOcmRzuEGmPVYiywkQI+qpj8y0k48H3CfTaIPDOpI92szxSc5U6IC6+IcPp9fwC+v4
	 w1F8D8CycgQSylHGxNKiEN3vvWOlOzaQVOtFcV5yEidrEpoW5agrGf/1/jOZg9U2Eug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b="XP6f7/ad";
	arc=none smtp.remote-ip=210.118.77.12
Received: from mailout2.w1.samsung.com (mailout2.w1.samsung.com [210.118.77.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 382E4606A31D
	for <linux-samsung-soc@vger.kernel.org>; Thu, 17 Dec 2026 16:09:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 382E4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=XP6f7/ad
Received: from eucas1p2.samsung.com (unknown [182.198.249.207])
	by mailout2.w1.samsung.com (KnoxPortal) with ESMTP id 20261217160926euoutp02fc8801dc50af71260ce5244de4cf2834~yFldzbybp0337403374euoutp02D
	for <linux-samsung-soc@vger.kernel.org>; Thu, 17 Dec 2026 16:09:26 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout2.w1.samsung.com 20261217160926euoutp02fc8801dc50af71260ce5244de4cf2834~yFldzbybp0337403374euoutp02D
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1797523766;
	bh=HPr46Y9dBQEfeH2HUeq8gvjGlpDM2aJlu5tv61vdlJ0=;
	h=From:To:Cc:Subject:Date:References:From;
	b=XP6f7/adCZ5JqnQHN3nx3wQv5aDgdR3mz+st4TsgDeQcnRyTeBwWtdrfXE1wpUjhn
	 i38FdWEpmZdQXRjBSlWHynTtvOh/Pf6oviDqLK1N8G/zCdQqFL8MxJ9lpgyMByBr3M
	 6C9ObOxxmvzF+EjW980c2YF4HDqzUnGT0NtVu3Fk=
Received: from eusmtip1.samsung.com (unknown [203.254.199.221]) by
	eucas1p2.samsung.com (KnoxPortal) with ESMTPA id
	20261217160925eucas1p23f25d54f3bbce738fcfe3c7f87f57242~yFlddZte00165201652eucas1p2a;
	Thu, 17 Dec 2026 16:09:25 +0000 (GMT)
Received: from AMDC4653.digital.local (unknown [106.120.51.32]) by
	eusmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261217160925eusmtip116726e7cd62f458fedc291073e4867cc~yFlc1QDfw2588825888eusmtip1Z;
	Thu, 17 Dec 2026 16:09:25 +0000 (GMT)
From: Marek Szyprowski <m.szyprowski@samsung.com>
To: dri-devel@lists.freedesktop.org, linux-samsung-soc@vger.kernel.org
Cc: Marek Szyprowski <m.szyprowski@samsung.com>, Inki Dae
	<inki.dae@samsung.com>, Seung-Woo Kim <sw0312.kim@samsung.com>, Andrzej
	Hajda <andrzej.hajda@intel.com>, David Airlie <airlied@gmail.com>, Simona
	Vetter <simona@ffwll.ch>, Krzysztof Kozlowski <krzk@kernel.org>, Peter
	Griffin <peter.griffin@linaro.org>, Alim Akhtar <alim.akhtar@samsung.com>,
	Maxime Ripard <mripard@kernel.org>
Subject: [PATCH v2 0/2] drm/exynos: dsi: Add the component from the DSI host
 attach hook
Date: Thu, 17 Dec 2026 17:09:13 +0100
Message-ID: <20261217160917.2405309-1-m.szyprowski@samsung.com>
X-Mailer: git-send-email 2.43.0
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
X-CMS-MailID: 20261217160925eucas1p23f25d54f3bbce738fcfe3c7f87f57242
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-RootMTR: 20261217160925eucas1p23f25d54f3bbce738fcfe3c7f87f57242
X-EPHeader: CA
X-CMS-RootMailID: 20261217160925eucas1p23f25d54f3bbce738fcfe3c7f87f57242
References: <CGME20261217160925eucas1p23f25d54f3bbce738fcfe3c7f87f57242@eucas1p2.samsung.com>

Hi,

This series reworks the Exynos DSI glue to follow the preferred design
described in the "special care dsi" section of drivers/gpu/drm/drm_bridge.c
and implemented by vc4_dsi: the MIPI-DSI host is registered in probe and
the component is added to the DRM master only once a downstream panel or
bridge has attached to the host. The bind hook then attaches the whole
bridge chain, so the downstream device is always attached before the DRM
device is registered.

The current design lets the panel or bridge attach at any time after the
bind, including between the creation of the initial KMS state and
drm_dev_register(). Together with panel_bridge_attach() only creating the
connector state on an already registered device, this can leave the panel
connector without a state.

The first patch fixes a TE interrupt ordering issue that the rework would
otherwise expose, the second one is the rework itself.

This patchset has been developed with an aid of LLM under my supervision.
It has been tested on real Trats, Trats2, Arndale and TM2e boards.

Best regards
Marek Szyprowski, PhD
Samsung R&D Institute Poland


Changelog:

v2:
- Added patch 1/2: unregister the TE interrupt before the platform detach
  hook runs, as the hook now removes the component and tears down the DRM
  objects the TE handler uses, as pointed out by the Sashiko review
- Attach the bridge in the bind hook without a previous bridge instead of
  looking at the encoder's bridge chain, which is empty at that point, as
  pointed out by the Sashiko review
- Dropped the unused drm/drm_probe_helper.h include

v1: https://lore.kernel.org/all/20261217131257.2270956-1-m.szyprowski@samsung.com/


Patch summary:

Marek Szyprowski (2):
  drm/bridge: samsung-dsim: Unregister the TE interrupt before detaching
  drm/exynos: dsi: Add the component from the DSI host attach hook

 drivers/gpu/drm/bridge/samsung-dsim.c   |  8 ++-
 drivers/gpu/drm/exynos/exynos_drm_dsi.c | 78 +++++++++++--------------
 2 files changed, 39 insertions(+), 47 deletions(-)

-- 
2.43.0


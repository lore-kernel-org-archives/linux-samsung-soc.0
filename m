Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.254.224.24
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796310456;
	b=C+O3e80OnGK5DkoQiEfvasl1vM8+mscjzX4MV13CM4aQspTZ8tPZgX1rLSAuzarF1208
	 qW+6iug8oxfeMnUZgp/oYBlV9tevv5pc+Nf0rfJTw3hzf3tueLWmPnRXKnR+XjqFb5e84
	 KUgAve1SGuSbQvfuC765ZTYtkTlqTHjOisehWJ+CE3rcRn288bCmAYVCQk9//ZBrCtNks
	 fZwzRGUU1sOOsy01RgP7eK0Ow4jleUvd9RTicbBXrdJu2lCVKzPuHZdw607V+sJwlP/Ud
	 V691bAV2pqAxzMwTwprYVUhBvRFohuZgTjwtH8nS43sziZhygHkgTpXBG7w4G77KcjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796310456;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding:X-CMS-MailID:X-Msg-Generator:
	 Content-Type:X-Sendblock-Type:CMS-TYPE:X-CPGSPASS:cpgsPolicy:
	 X-CFilter-Loop:X-CMS-RootMailID:References;
	bh=cDPP3PyTwz6fyREpKQRjF+rHeg11nXwZhKRP5VQBbiM=;
	b=XjXFU44ySv5xfmbxKaWyPBCCoX9d8XycvwuqWF4oiCl4Mj+j/aMBTgInFVZBiwqLpi/W
	 Dm5f26DYUkINQ6VHrgtTBhK1pghSAKn2ked9axCenxaPgCAEzsDGBug3zZou8W8biUi2z
	 WTzMwhzYOg/pCZymQiVR89rgc4ucA6PpX4N+J7Noix+v/8T9C9PduOf17uNb710bUECSQ
	 4U38rsTFHquCUfUo5v+pviVxpwGPaIJlURnGEe9mrT5TZ2SDFw6QJDKZLABH7i1MATPB9
	 8uJmU+ajH4sYLpXUE2vCOZH17vVJk61EI0FSbYqAwTUCOmW5Sxog5xpUdePUJL0hWgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b="Lj/kChs6";
	arc=none smtp.remote-ip=203.254.224.24
Received: from mailout1.samsung.com (mailout1.samsung.com [203.254.224.24])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79FAA606A68C
	for <linux-samsung-soc@vger.kernel.org>; Thu,  3 Dec 2026 15:07:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79FAA606A68C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=Lj/kChs6
Received: from epcas5p1.samsung.com (unknown [182.195.41.39])
	by mailout1.samsung.com (KnoxPortal) with ESMTP id 20261203150727epoutp015bf9f8f37673299929ef8a455381c4ff~txtW1Gm0e2016720167epoutp01E
	for <linux-samsung-soc@vger.kernel.org>; Thu,  3 Dec 2026 15:07:27 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.samsung.com 20261203150727epoutp015bf9f8f37673299929ef8a455381c4ff~txtW1Gm0e2016720167epoutp01E
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796310447;
	bh=cDPP3PyTwz6fyREpKQRjF+rHeg11nXwZhKRP5VQBbiM=;
	h=From:To:Cc:Subject:Date:References:From;
	b=Lj/kChs6fBJMrnG6O8rU9LpGgMC33X2wZsYIEQWQc9YTdDv0cCp9tXWfVDaMeY3yY
	 BE2rDnKLTF2d/TMlNepyfB80mpMt4hi8BdSSlebqPt0ZAFIfCFUK6NYFSV4t7hV8po
	 mXomUfhbqkzgEyVhZSgOSELSihgi49e/lv3HtAdc=
Received: from epsnrtp04.localdomain (unknown [182.195.42.156]) by
	epcas5p1.samsung.com (KnoxPortal) with ESMTPS id
	20261203150726epcas5p15a8f76ade35a645b76d7c293cd7db583~txtV6vQ-12533725337epcas5p1j;
	Thu,  3 Dec 2026 15:07:26 +0000 (GMT)
Received: from epcas5p1.samsung.com (unknown [182.195.38.86]) by
	epsnrtp04.localdomain (Postfix) with ESMTP id 4jgHzd5Rdxz6B9m7; Thu,  3 Dec
	2026 15:07:25 +0000 (GMT)
Received: from epsmtip1.samsung.com (unknown [182.195.34.30]) by
	epcas5p1.samsung.com (KnoxPortal) with ESMTPA id
	20261203145310epcas5p19b1f51b9777ac211d368dff8022d0497~txg43TY7u0535305353epcas5p10;
	Thu,  3 Dec 2026 14:53:10 +0000 (GMT)
Received: from bose.samsungds.net (unknown [107.108.83.9]) by
	epsmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261203145308epsmtip108b8a9af71a671c2f906ddd0ab77116b~txg2fb4a43144431444epsmtip1e;
	Thu,  3 Dec 2026 14:53:08 +0000 (GMT)
From: Raghav Sharma <raghav.s@samsung.com>
To: krzk@kernel.org, s.nawrocki@samsung.com, cw00.choi@samsung.com,
	peter.griffin@linaro.org, alim.akhtar@samsung.com, sboyd@kernel.org,
	bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, robh@kernel.org,
	conor+dt@kernel.org, raghav.s@samsung.com
Cc: linux-samsung-soc@vger.kernel.org, linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, is.gandhi@samsung.com, ts.amit@samsung.com,
	pokala.reddy@samsung.com
Subject: [PATCH v4 00/14] Add clock support for Exynos8855 SoC
Date: Thu,  3 Dec 2026 20:40:32 +0530
Message-Id: <20261203151046.1562399-1-raghav.s@samsung.com>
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
X-CMS-MailID: 20261203145310epcas5p19b1f51b9777ac211d368dff8022d0497
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-Sendblock-Type: REQ_APPROVE
CMS-TYPE: 105P
X-CPGSPASS: Y
cpgsPolicy: CPGSC10-543,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261203145310epcas5p19b1f51b9777ac211d368dff8022d0497
References: <CGME20261203145310epcas5p19b1f51b9777ac211d368dff8022d0497@epcas5p1.samsung.com>

This patch series adds clock support for below blocks
found in Exynos8855 SoC
TOP & PERIC
PERIS
HSI
USB
There are many other blocks, for which the support will be
added in a forthcoming patch series.
Signed-off-by: Raghav Sharma <raghav.s@samsung.com>
---
Changes in V4:
- Addressed Peter Griffin comments about adding QCH clocks etc
- splited CMU_PERIC to a seperate patch
- collected Reviewed-by tags
- no change in dt-binding, only .h in include/dt-binding is
  updated with new clock defination, so kept all earlier Rb tags
Chanegs in v3:
 - Addressed Sashiko review comments
 - Collected Reviewed-by tags
 - In patch#2, added samsung,sysreg property to the binding,
   somehow this was not cought by dt_binding_check
   Have kept reviewed-by of Krzysztof on this patch  
Changes in v2:
- Removed name duplicates login, as pointed by Krzysztof Kozlowski
-Corrected the sequence of binding, driver and DT entries
- Removed <linux/mod_devicetable.h>, as pointed by Uwe
- Added all the TOP clocks in single patch
- Organised the patches in the order: dt-bindings → clk-driver → dtsi
- Added Automatic Clock Gating, as suggested by Peter Griffin
-Since we are adding ACG, we need to add SYSREG, hence, added that
- Followed the name mangling strategy as mentioned in clk-gs101

Link to v3: https://lore.kernel.org/all/20261113110612.3265841-1-raghav.s@samsung.com/
Link to v2: https://lore.kernel.org/all/20261009120137.2801911-1-raghav.s@samsung.com/
Link to v1: https://lore.kernel.org/all/20260728121111.2077860-1-raghav.s@samsung.com/


Alim Akhtar (2):
  clk: samsung: clk-pll: Add support for pll_4313
  clk: samsung: exynos8855: add block peric clock

Raghav Sharma (12):
  dt-bindings: clock: exynos8855: add top & peric clock definitions
  dt-bindings: clock: exynos8855: add peris clock definitions
  dt-bindings: clock: exynos8855: add hsi clock definitions
  dt-bindings: clock: exynos8855: add usb clock definitions
  clk: samsung: exynos8855: add block top clock support
  clk: samsung: exynos8855: add block peris clock support
  clk: samsung: exynos8855: add block hsi clock support
  clk: samsung: exynos8855: add block usb clock support
  arm64: dts: exynos8855: add cmu_top & cmu_peric clock DT nodes
  arm64: dts: exynos8855: add cmu_peris clock DT nodes
  arm64: dts: exynos8855: add cmu_hsi clock DT nodes
  arm64: dts: exynos8855: add cmu_usb clock DT nodes

 .../clock/samsung,exynos8855-clock.yaml       |  196 ++
 arch/arm64/boot/dts/exynos/exynos8855.dtsi    |   95 +
 drivers/clk/samsung/Makefile                  |    1 +
 drivers/clk/samsung/clk-exynos8855.c          | 2752 +++++++++++++++++
 drivers/clk/samsung/clk-pll.c                 |   11 +-
 drivers/clk/samsung/clk-pll.h                 |    1 +
 .../dt-bindings/clock/samsung,exynos8855.h    |  396 +++
 7 files changed, 3451 insertions(+), 1 deletion(-)
 create mode 100644 Documentation/devicetree/bindings/clock/samsung,exynos8855-clock.yaml
 create mode 100644 drivers/clk/samsung/clk-exynos8855.c
 create mode 100644 include/dt-bindings/clock/samsung,exynos8855.h


base-commit: e5aad2bdbbee783611d32599f89cea3f12f9593d
-- 
2.34.1


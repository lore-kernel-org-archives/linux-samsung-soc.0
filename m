Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.254.224.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796884485;
	b=B9QKj6tMig55RPK1ZRkn0pEDtrBjeCkoGFJDlLFhzjhkCujNkx9Rc4evXSS6OLM3qrYV
	 oT7ce+LNn1/zAIYhXIqQzbZecIz6gvm2OCdrR81NW3UtCe4VU8OiNpN6UTc+/odkylnX6
	 6tmUN00GP9Kak05JrENGyrSV+p31VFxWFjnVlTcebkz73AXFwxs8eRk9mtIuzKh/udtlH
	 M/yEkyXvI1GrOc+pjK7bdKAEwLgT2jGWA474TfM76jty27qRup7nFPLEjJShxLtyBTmV2
	 hhR4OmuQHNxbgQhSHPWuoEqTUGi/Sc1q7LftGe80EYRpXDlXnL44F1ORehVH+MsoC9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796884485;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:MIME-Version:Content-Transfer-Encoding:X-CMS-MailID:
	 X-Msg-Generator:Content-Type:X-Sendblock-Type:CMS-TYPE:X-CPGSPASS:
	 cpgsPolicy:X-CFilter-Loop:X-CMS-RootMailID:References;
	bh=/Sw2AaoE5qb97fcuANhlunyb1IlMHfzlvBHS23dWjGk=;
	b=p6E0etaKAnABZ+jHWhTT01fT0ENyv28qTX8PgGDEdCzGDZtXWvmVHA4ri4mETiGqWbIS
	 1cq3KMA7KDDlTQKdeYoh84ruWfklqxhncmFu7/uEcm6490JFfxU3RTjNKWyoojSuAeT5Z
	 J67zymbywG4tL07vcec+3sFOepvjj+4nqupkBlRmjICpTXSUlqROjNrumCRIt2xISljMa
	 GAEFfho1qGs8ts8wrzT+GA058PEHdND3Oi7THwSvnrbPS/bUGB5hQMawPfRUpvvQPthL5
	 9hFDdDwiZqY2iwMRKHjefqBmWmLsz0joRWIHT2sS80D4PQMfC0K0WgbwcHdM0ZPoHMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=jSfrTQNa;
	arc=none smtp.remote-ip=203.254.224.34
Received: from mailout4.samsung.com (mailout4.samsung.com [203.254.224.34])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63842606A68B
	for <linux-samsung-soc@vger.kernel.org>; Thu, 10 Dec 2026 06:34:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 63842606A68B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=jSfrTQNa
Received: from epcas5p4.samsung.com (unknown [182.195.41.42])
	by mailout4.samsung.com (KnoxPortal) with ESMTP id 20261210063442epoutp04ec02333c26e16a28218aca6655df32ed~v0Oq1JerX2978929789epoutp04B
	for <linux-samsung-soc@vger.kernel.org>; Thu, 10 Dec 2026 06:34:42 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout4.samsung.com 20261210063442epoutp04ec02333c26e16a28218aca6655df32ed~v0Oq1JerX2978929789epoutp04B
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796884482;
	bh=/Sw2AaoE5qb97fcuANhlunyb1IlMHfzlvBHS23dWjGk=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=jSfrTQNacxUXome03/fUWq8dAe69yTeJcI18s7WDT+TLs9qOjulpR4zJj3AyZ7+2a
	 y6GMJC005fu4DKgtDT6rASIJcl4EgvPfVdl3T11ir9b97NxJQcakrRikw8gn2ZYl94
	 24FkeHMa7RCtVUdKUHRGxfi+ThdNHpwsDUWipINI=
Received: from epsnrtp02.localdomain (unknown [182.195.42.154]) by
	epcas5p4.samsung.com (KnoxPortal) with ESMTPS id
	20261210063442epcas5p4d3664259e2f05ef80a292d20ca1dd9e5~v0OqNpcyW0927709277epcas5p4D;
	Thu, 10 Dec 2026 06:34:42 +0000 (GMT)
Received: from epcas5p4.samsung.com (unknown [182.195.38.95]) by
	epsnrtp02.localdomain (Postfix) with ESMTP id 4jlNGn1Trcz2SSKk; Thu, 10 Dec
	2026 06:34:41 +0000 (GMT)
Received: from epsmtip1.samsung.com (unknown [182.195.34.30]) by
	epcas5p2.samsung.com (KnoxPortal) with ESMTPA id
	20261210063327epcas5p2f303c514e60c268feff0b86b6c91f9b0~v0NkbeJN01153111531epcas5p21;
	Thu, 10 Dec 2026 06:33:27 +0000 (GMT)
Received: from bose.samsungds.net (unknown [107.108.83.9]) by
	epsmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261210063324epsmtip10e423cadd0e96d92d23b85d07344beab~v0Nh8GlZm2268222682epsmtip1E;
	Thu, 10 Dec 2026 06:33:24 +0000 (GMT)
From: Raghav Sharma <raghav.s@samsung.com>
To: krzk@kernel.org, s.nawrocki@samsung.com, cw00.choi@samsung.com,
	peter.griffin@linaro.org, alim.akhtar@samsung.com, sboyd@kernel.org,
	bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, robh@kernel.org,
	conor+dt@kernel.org, raghav.s@samsung.com
Cc: linux-samsung-soc@vger.kernel.org, linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, is.gandhi@samsung.com, ts.amit@samsung.com,
	pokala.reddy@samsung.com
Subject: [PATCH v5 14/14] arm64: dts: exynos8855: add cmu_usb clock DT nodes
Date: Thu, 10 Dec 2026 12:20:23 +0530
Message-Id: <20261210065023.3056582-15-raghav.s@samsung.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261210065023.3056582-1-raghav.s@samsung.com>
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
X-CMS-MailID: 20261210063327epcas5p2f303c514e60c268feff0b86b6c91f9b0
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-Sendblock-Type: REQ_APPROVE
CMS-TYPE: 105P
X-CPGSPASS: Y
cpgsPolicy: CPGSC10-543,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261210063327epcas5p2f303c514e60c268feff0b86b6c91f9b0
References: <20261210065023.3056582-1-raghav.s@samsung.com>
	<CGME20261210063327epcas5p2f303c514e60c268feff0b86b6c91f9b0@epcas5p2.samsung.com>

Add required dt node for cmu_usb block, while at this
add sysreg_usb which contains bits for DRCG and MEMCLK
which are used by clk driver

Reviewed-by: Peter Griffin <peter.griffin@linaro.org>
Signed-off-by: Alim Akhtar <alim.akhtar@samsung.com>
Signed-off-by: Raghav Sharma <raghav.s@samsung.com>
---
 arch/arm64/boot/dts/exynos/exynos8855.dtsi | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/arch/arm64/boot/dts/exynos/exynos8855.dtsi b/arch/arm64/boot/dts/exynos/exynos8855.dtsi
index 8ce136e1e4f7..94ddf53556c9 100644
--- a/arch/arm64/boot/dts/exynos/exynos8855.dtsi
+++ b/arch/arm64/boot/dts/exynos/exynos8855.dtsi
@@ -192,6 +192,27 @@ pinctrl_cmgp: pinctrl@12030000 {
 			interrupts = <GIC_SPI 114 IRQ_TYPE_LEVEL_HIGH>;
 		};
 
+		cmu_usb: clock-controller@13000000 {
+			compatible = "samsung,exynos8855-cmu-usb";
+			reg = <0x13000000 0x10000>;
+			#clock-cells = <1>;
+
+			clocks = <&oscclk>,
+				 <&cmu_top CLKCMU_DOUT_USB_NOC>,
+				 <&cmu_top CLKCMU_DOUT_USB_USB20DRD>;
+			clock-names = "oscclk",
+				      "bus",
+				      "usb20drd";
+			samsung,sysreg = <&sysreg_usb>;
+		};
+
+		sysreg_usb: syscon@13020000 {
+			compatible = "samsung,exynos8855-usb-sysreg",
+				      "syscon";
+			reg = <0x13020000 0x10000>;
+			clocks = <&cmu_usb CLK_GOUT_USB_SYSREG_USB_PCLK>;
+		};
+
 		cmu_top: clock-controller@13900000 {
 			compatible = "samsung,exynos8855-cmu-top";
 			reg = <0x13900000 0x10000>;
-- 
2.34.1


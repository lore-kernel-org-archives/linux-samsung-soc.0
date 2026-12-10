Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.254.224.24
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796884594;
	b=CoP4QpmIf2yw1Llt6f7mtJkATVTZsUp/UkWJZFOX3d42exce+aLg+shWvQtnssEQGuKq
	 qQT16CcsPPLhcaO07g6GpThcOVqKwYHHr/hgy0FzSbgpfFVOQYf1OdyLlDe6AuHFBJ5iY
	 ZOsxQquVEZAzixj3vGzRTNx+dZzbUOATB74VfRYI2P4CJVD8XH3qwI1T7KhUUufPsA5cM
	 SLz9Gn6gtSO+7UADjAJGNHnteHCyorfHssaXNdQ4npXt1iK1Ma3lIVCgSoMc6KC5q5CdK
	 IkXIa6hDFYxVMSI4mLYUeF6O0PKG4AwSxu1hca/9u5Z5q/qFCDnPRttVyq4eOfNWU2Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796884594;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:MIME-Version:Content-Transfer-Encoding:X-CMS-MailID:
	 X-Msg-Generator:Content-Type:X-Sendblock-Type:CMS-TYPE:X-CPGSPASS:
	 cpgsPolicy:X-CFilter-Loop:X-CMS-RootMailID:References;
	bh=+mVA8tIQIPPY8tqzseGpt9iUrEU9kNgyxdqQM/4SdMg=;
	b=JsIyzwuyOCpSUKx4lY3nRRz9lvojWCAFkyYdDzmkIAzHzTmMvYUEwnXwpJlo9S5ivg9L
	 K3wKz7PBVASMYpG5z284BwECiDhN4s92L/J8oXQ3A4tHGUg2IZFBd+vyfUJF6D4OcD4O1
	 rCtS+OtC5d2Ixn5Jg3d9YbxWUt3MQfqiXJiY3rpk2xEOnb4vcvj5pIoVX9HX88tQemwoB
	 SjjTDo39kWCe3fn6GbgjN8xBRacwm48lfp5prqWwEOBcOLWXB4QPdT2Ka2SSrhXvMhttK
	 +7wGlkk/hBi7/Oz8UDEDi+sYKgtxbOGttX4lAkAnyZNiIaHvcJUGof43MZUFBju/8+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=Kt2pEUQR;
	arc=none smtp.remote-ip=203.254.224.24
Received: from mailout1.samsung.com (mailout1.samsung.com [203.254.224.24])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7618606A325
	for <linux-samsung-soc@vger.kernel.org>; Thu, 10 Dec 2026 06:36:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B7618606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=Kt2pEUQR
Received: from epcas5p4.samsung.com (unknown [182.195.41.42])
	by mailout1.samsung.com (KnoxPortal) with ESMTP id 20261210063631epoutp01078ac0930d050c9cbf788728ec394e64~v0QQanD2V0345403454epoutp017
	for <linux-samsung-soc@vger.kernel.org>; Thu, 10 Dec 2026 06:36:31 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout1.samsung.com 20261210063631epoutp01078ac0930d050c9cbf788728ec394e64~v0QQanD2V0345403454epoutp017
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796884591;
	bh=+mVA8tIQIPPY8tqzseGpt9iUrEU9kNgyxdqQM/4SdMg=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=Kt2pEUQREtsbFkKIr7mgJEo5DqSbUVtxkp73unRUSwYpj8dZ4gZw3GFfutGwZsyi8
	 dB72IxDgT0t0BSyJt+OwSqkJPTkEcnk101YLRYNFgQLDBnejQEiD+VKsHQQjSaa90S
	 QwuZsyT7LAJavebA2bd+vIKb5X0/0YwFjtP786aA=
Received: from epsnrtp04.localdomain (unknown [182.195.42.156]) by
	epcas5p1.samsung.com (KnoxPortal) with ESMTPS id
	20261210063631epcas5p14d6ec9b3bfe6d23693ffd96de91b51ce~v0QPpeIXa2898928989epcas5p1c;
	Thu, 10 Dec 2026 06:36:31 +0000 (GMT)
Received: from epcas5p4.samsung.com (unknown [182.195.38.89]) by
	epsnrtp04.localdomain (Postfix) with ESMTP id 4jlNJt2fNFz6B9m7; Thu, 10 Dec
	2026 06:36:30 +0000 (GMT)
Received: from epsmtip1.samsung.com (unknown [182.195.34.30]) by
	epcas5p4.samsung.com (KnoxPortal) with ESMTPA id
	20261210063300epcas5p472aa4cb48993f21178f9ae1ed521f7f1~v0NLcWJQ-2763627636epcas5p4R;
	Thu, 10 Dec 2026 06:33:00 +0000 (GMT)
Received: from bose.samsungds.net (unknown [107.108.83.9]) by
	epsmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261210063257epsmtip16ab087f542f92523f3e2394a0cba0834~v0NIvq_5W1861118611epsmtip18;
	Thu, 10 Dec 2026 06:32:57 +0000 (GMT)
From: Raghav Sharma <raghav.s@samsung.com>
To: krzk@kernel.org, s.nawrocki@samsung.com, cw00.choi@samsung.com,
	peter.griffin@linaro.org, alim.akhtar@samsung.com, sboyd@kernel.org,
	bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, robh@kernel.org,
	conor+dt@kernel.org, raghav.s@samsung.com
Cc: linux-samsung-soc@vger.kernel.org, linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, is.gandhi@samsung.com, ts.amit@samsung.com,
	pokala.reddy@samsung.com
Subject: [PATCH v5 05/14] clk: samsung: clk-pll: Add support for pll_4313
Date: Thu, 10 Dec 2026 12:20:14 +0530
Message-Id: <20261210065023.3056582-6-raghav.s@samsung.com>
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
X-CMS-MailID: 20261210063300epcas5p472aa4cb48993f21178f9ae1ed521f7f1
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-Sendblock-Type: REQ_APPROVE
CMS-TYPE: 105P
X-CPGSPASS: Y
cpgsPolicy: CPGSC10-543,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261210063300epcas5p472aa4cb48993f21178f9ae1ed521f7f1
References: <20261210065023.3056582-1-raghav.s@samsung.com>
	<CGME20261210063300epcas5p472aa4cb48993f21178f9ae1ed521f7f1@epcas5p4.samsung.com>

From: Alim Akhtar <alim.akhtar@samsung.com>

PLLs 4313 are found in the Exynos8855 SoC and it is similar
to pll_531x except for PLL_CON8 offset, so re-using code for
pll_4313.

Reviewed-by: Peter Griffin <peter.griffin@linaro.org>
Signed-off-by: Alim Akhtar <alim.akhtar@samsung.com>
Signed-off-by: Raghav Sharma <raghav.s@samsung.com>
---
 drivers/clk/samsung/clk-pll.c | 11 ++++++++++-
 drivers/clk/samsung/clk-pll.h |  1 +
 2 files changed, 11 insertions(+), 1 deletion(-)

diff --git a/drivers/clk/samsung/clk-pll.c b/drivers/clk/samsung/clk-pll.c
index 3d837bd74355..7b0756127306 100644
--- a/drivers/clk/samsung/clk-pll.c
+++ b/drivers/clk/samsung/clk-pll.c
@@ -1306,7 +1306,15 @@ static unsigned long samsung_pll531x_recalc_rate(struct clk_hw *hw,
 	u64 mdiv, fout = parent_rate;
 
 	pll_con0 = readl_relaxed(pll->con_reg);
-	pll_con8 = readl_relaxed(pll->con_reg + 20);
+	if (pll->type == pll_4313) {
+		/* Offset for PLL_CON8 which hold FDIV different for PLL_4313
+		 * which is PLL_LOCKTIME_OFFSET - 0x4
+		 */
+		pll_con8 = readl_relaxed(pll->lock_reg - 4);
+	} else {
+		pll_con8 = readl_relaxed(pll->con_reg + 20);
+	}
+
 	mdiv = (pll_con0 >> PLL531X_MDIV_SHIFT) & PLL531X_MDIV_MASK;
 	pdiv = (pll_con0 >> PLL531X_PDIV_SHIFT) & PLL531X_PDIV_MASK;
 	sdiv = (pll_con0 >> PLL531X_SDIV_SHIFT) & PLL531X_SDIV_MASK;
@@ -1729,6 +1737,7 @@ static void __init _samsung_clk_register_pll(struct samsung_clk_provider *ctx,
 	case pll_309:
 	case pll_531x:
 	case pll_4311:
+	case pll_4313:
 		init.ops = &samsung_pll531x_clk_ops;
 		break;
 	case pll_1031x:
diff --git a/drivers/clk/samsung/clk-pll.h b/drivers/clk/samsung/clk-pll.h
index 2457cf47c109..4825e1f5b9db 100644
--- a/drivers/clk/samsung/clk-pll.h
+++ b/drivers/clk/samsung/clk-pll.h
@@ -49,6 +49,7 @@ enum samsung_pll_type {
 	pll_0718x,
 	pll_0732x,
 	pll_4311,
+	pll_4313,
 	pll_1017x,
 	pll_1031x,
 	pll_a9fracm,
-- 
2.34.1


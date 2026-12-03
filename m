Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.254.224.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796310608;
	b=4Ue2Jn0otsneOPBoV1tLH1Eg4DVlPabbDoKxerYtzXzNuRKJDDCu/0ujPV2RHkyEteKZ
	 cPmGOcbqq4+PuCSCI8gWNyCNetn4pTO9yY2oMQ1C/Dr10rtaGN6cCs5SV+Kd0UGTn1xat
	 Ki01gOLudzfh6kZsHC9zLJ05h7HD6kxohYw4QB/Z8pf0jjBte/o0R/+WjZSW9B5nT6iLa
	 ZqZLg6XGmXGLRoaefCyzadcJ6CI1HFLUL66HVAiBtgDYkus60UpjzrONTZ8Aq7gd3w204
	 wzPp/cV5qnHAj8Tmf29O5T82yTEPLijecWg1MbbCznDkP/Df/yA8xyg7XUKcqGHomEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796310608;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:MIME-Version:Content-Transfer-Encoding:X-CMS-MailID:
	 X-Msg-Generator:Content-Type:X-Sendblock-Type:CMS-TYPE:X-CPGSPASS:
	 cpgsPolicy:X-CFilter-Loop:X-CMS-RootMailID:References;
	bh=NTw6KKgTuJFoHincb1qRCGxegGRyM67Mpy7tBhgClpc=;
	b=0SBqQmdjWhOrRw9dpHXomtsj/MIE3ZdkIz3h1AgRjnRx8SC8y2o4a6vrmQSzKtV1aY7n
	 5IJHvy5b1H1q/fRYcWCKZXjlo28JR7MIuh/K9hhlunri3/f7FUhIwEvKeTF0B7xjdH9/k
	 1MD8dQZwzBL6vwCvwmn5x5EcAvRk0/78DUVKiF+43VCChKHa4eWciqH2NnBgxUQIgeQZ7
	 kjVj1p4duVPxSTREG3kq27pQXwT/bU/lbE/zVTfCZQjBoDbGmkw88n/OXSj5pJWezNE8T
	 XPVUM6mFpm+sTCwyiAguonI5ED/AnfxydfCiVbuQTDdLjcyIoURJdozPUZ4FB05atZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=hh6+X62n;
	arc=none smtp.remote-ip=203.254.224.34
Received: from mailout4.samsung.com (mailout4.samsung.com [203.254.224.34])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6646C606A68E
	for <linux-samsung-soc@vger.kernel.org>; Thu,  3 Dec 2026 15:10:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6646C606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=hh6+X62n
Received: from epcas5p4.samsung.com (unknown [182.195.41.42])
	by mailout4.samsung.com (KnoxPortal) with ESMTP id 20261203151005epoutp040d4936dd4957877a86452075009fcc76~txvqJ-wDy3095830958epoutp04V
	for <linux-samsung-soc@vger.kernel.org>; Thu,  3 Dec 2026 15:10:05 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout4.samsung.com 20261203151005epoutp040d4936dd4957877a86452075009fcc76~txvqJ-wDy3095830958epoutp04V
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796310605;
	bh=NTw6KKgTuJFoHincb1qRCGxegGRyM67Mpy7tBhgClpc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=hh6+X62nlb5xQU/JV75yBpjvYBEcCp8YynQW4F+hs3euM+2aeAYvOr2QO4URpwbMy
	 oF+Vah3YpNvccM5lLoSrrEpzjVVEC+7gDKfMskhXEFBAngOC0YSpgbkR+UdSjZMGo0
	 /8znytoKWciH3ao3ACrh+RyZiL8Xj2RyaKChv3/8=
Received: from epsnrtp02.localdomain (unknown [182.195.42.154]) by
	epcas5p2.samsung.com (KnoxPortal) with ESMTPS id
	20261203151004epcas5p249a95eae4b833610f5db8fce0f75b230~txvpZkjwC2116421164epcas5p2A;
	Thu,  3 Dec 2026 15:10:04 +0000 (GMT)
Received: from epcas5p3.samsung.com (unknown [182.195.38.89]) by
	epsnrtp02.localdomain (Postfix) with ESMTP id 4jgJ2h1zllz2SSKX; Thu,  3 Dec
	2026 15:10:04 +0000 (GMT)
Received: from epsmtip1.samsung.com (unknown [182.195.34.30]) by
	epcas5p4.samsung.com (KnoxPortal) with ESMTPA id
	20261203145325epcas5p4cbe000c2566285b42739adc780ed2812~txhGUDkFE2112921129epcas5p4w;
	Thu,  3 Dec 2026 14:53:25 +0000 (GMT)
Received: from bose.samsungds.net (unknown [107.108.83.9]) by
	epsmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261203145322epsmtip139e692b30264d2d3ea1cdbd47e94c934~txhD8pGGg3144431444epsmtip1i;
	Thu,  3 Dec 2026 14:53:22 +0000 (GMT)
From: Raghav Sharma <raghav.s@samsung.com>
To: krzk@kernel.org, s.nawrocki@samsung.com, cw00.choi@samsung.com,
	peter.griffin@linaro.org, alim.akhtar@samsung.com, sboyd@kernel.org,
	bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, robh@kernel.org,
	conor+dt@kernel.org, raghav.s@samsung.com
Cc: linux-samsung-soc@vger.kernel.org, linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, is.gandhi@samsung.com, ts.amit@samsung.com,
	pokala.reddy@samsung.com
Subject: [PATCH v4 05/14] clk: samsung: clk-pll: Add support for pll_4313
Date: Thu,  3 Dec 2026 20:40:37 +0530
Message-Id: <20261203151046.1562399-6-raghav.s@samsung.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261203151046.1562399-1-raghav.s@samsung.com>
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
X-CMS-MailID: 20261203145325epcas5p4cbe000c2566285b42739adc780ed2812
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-Sendblock-Type: REQ_APPROVE
CMS-TYPE: 105P
X-CPGSPASS: Y
cpgsPolicy: CPGSC10-543,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261203145325epcas5p4cbe000c2566285b42739adc780ed2812
References: <20261203151046.1562399-1-raghav.s@samsung.com>
	<CGME20261203145325epcas5p4cbe000c2566285b42739adc780ed2812@epcas5p4.samsung.com>

From: Alim Akhtar <alim.akhtar@samsung.com>

PLLs 4313 are found in the Exynos8855 SoC and it is similar
to pll_531x except for PLL_CON8 offset, so re-using code for
pll_4313.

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


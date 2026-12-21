Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797842158;
	b=JiV27WJTR+AhwaNxbsQS/4p2tOyiazTYwv1UBcfAfZqt/UQBZWDrMPzKPmqaW5S1kevz
	 g/FgIb00EBZn7MTGKGIBBHqfkspcUNVwAVeARM2fA8Wa2j1N4VlP8sM3IFTftdHjxdkDL
	 RbtKAO+1uZmrPYHLy2CAXc7WQYBY/4eEcLU4s6mK3LTlUrfCW51wdUTPdviriSNdbq2DV
	 dA0UjNnzljNVcseE+Seylqw3j0cuAafuVvvWGhdSN+0g4i8uVSEwkd2O54kIGKb9YzGAm
	 kyRpc7pum/p1aLt6u62FSg/B9J30FMFT7Z+nu2jHQFRNxq6EHMtvKA8qc9r8s2fsJUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797842158;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-Spam-Info:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=gzVuOXDzE4Q512Griy1JGbC0PfMEVzqTInBAYRCl1tY=;
	b=ClCU8viXrpXUrAwdSBphr+QMQxbcOjHGiSWoX303AJXcX1OdXb8pkzweu+Fw8pgUqQOx
	 76AtoEnhqHsRXH3ot6HtxhgWH8hBcuKRz7XWraLkFd1qA2kHFMlNVjblZzpt2qZnUV88/
	 uRYv6u2nyN4xTBBWCbODhu1v8J6YxCnWjHX1ZMrVygyA+04eTvr0SZPgI4dvSIAwUnht2
	 zGgh919Ei58XYeqpaMWKOqzJStNrY4GRmSwJSR1cuzM4pz4s1phNZDWmk0Yl8li7wbJdc
	 XVn8h+CNPWVhx7a4H3TNniKLWI5cj16ZQlEthOQB4uZ5PVdr8G2h6mQurY387o5sMpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GZ1fsw0b;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bN0ZBHPi;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2BB9606A334
	for <linux-samsung-soc@vger.kernel.org>; Mon, 21 Dec 2026 08:35:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2BB9606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=GZ1fsw0b;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bN0ZBHPi
Received: from pps.filterd (m0279866.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BL7pIdY783940
	for <linux-samsung-soc@vger.kernel.org>; Mon, 21 Dec 2026 08:35:57 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	gzVuOXDzE4Q512Griy1JGbC0PfMEVzqTInBAYRCl1tY=; b=GZ1fsw0bx8pVFjvZ
	ZImYMTr7aU57XiYVATn96qk8xRQ4nDLklxVKPRCAioA8x/A3/lLwDUBVIjKPq+cX
	6WNKBhuyhE+GtL4jG4wpFuzxr3tw9FUlsWyCJGgi0M3JIRsqnMu+UteVngqTp+ul
	gLRMzdzsrfi0BXX+p3o4DMf3tBFeLPgXj7hEfYMUg//4FnVLlaz2mkYXuXwoTXSw
	gjwZkupjdeP5aD40hcvC6kEt3uzyHvzRUbVxIiQLYFqpQIVCfKhzjhdBrsi56JYm
	/t0Yk5Hop+kVoYrs9u/zKuGZYb6ETo6BbW6CaK6yFOm4h9YdwmW0ayQdHfT1yF0T
	+4QfgQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jnk79w6s2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-samsung-soc@vger.kernel.org>; Mon, 21 Dec 2026 08:35:57 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9531089004bso250111685a.0
        for <linux-samsung-soc@vger.kernel.org>; Mon, 21 Dec 2026 00:35:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797842156; x=1798446956; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gzVuOXDzE4Q512Griy1JGbC0PfMEVzqTInBAYRCl1tY=;
        b=bN0ZBHPiBktogWUW0ta9D9AZQ+wt3evjcyM2C51kykcQIs3M4PWCn9gdPNm52lChs6
         6C3ww3PxiDJduKuVj6ifTt2qTWcfg3i4K49tYKGRDUqM2cAuyieo8PX57u4AXxotJ9pv
         2wne7HMSLSVKXvKvO4cOvk3Ic1IfzhJx684dg784Oz80N4nzo3GBusOpH0Er4lTOxZ/d
         MZrCkIVDlKNLZF/bPL8ky4cImLv7a9WIzKplxCS5q4seFsCZWUUYA3ElGtGum8padDYG
         bj11mY4KPz51yZK3GaPIHpnEt1zheV8Vm5EptcvqJ8C5OJov28w6sKdJd/inrqkZoLMC
         ow1w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797842156; x=1798446956;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gzVuOXDzE4Q512Griy1JGbC0PfMEVzqTInBAYRCl1tY=;
        b=fhJeb0k7eo3WkIwz6oCQbPiJy+v+p0Z75teGP02qHpUwgN6QUXpugzBsVNwrVZbutN
         Pa0WxsDsOLe01yhctPQ3+dWInXWHjKSjZVnyu0eElJOhxve+3191u4wTwL/GMi5aN8tG
         sWP6xkoAkbAjt0idFIpeTPWvmxRSKTPRn3LV5N/SWomIMYgEC5BNSG/kAZbgO79YQYIj
         GSNTI/DMQsg+REKXzjTDWx3xqg32Ng4gPgJWXAJdSluHrcc5LP7SbxEvlRDKnSLz4NgQ
         dQ6NSXZD7b/PDhn9qjONEfm2I852ibXLjH1mXEDCIub95jv9o4BoOp52RlSkNvW+mBL1
         a0SQ==
X-Gm-Message-State: AB4q+uFLHcTjL4BdYX2y4kmawFYstX8NHSmyUuT+VeU0PqibRaW3r+e7
	wZ8s6IhbgQ4B8jDtKrWPmf4K9scIx9empm6YOM/Ubd03X5Jgjiv75TRp+KlF3FKgAf1gvnaPews
	fO7cVjByxRosn4rKe047QdgVHeUV79CzNBIQ+jhmY7Y/pF5qKwUmPpn5KwAQUb7yBpGv2PSWAeQ
	==
X-Gm-Gg: AZFdTZcjxSdHoTlx4h83U1H20r6uj0ikcbFi89xqBTVzvGkJysCLIujhH49kKbBA0NN
	UkzqAbjCaytP312W5Z0nDWsqcUqkoD90wymSF4yesT5Exhd6n4w4W3jtwhAXt13XPXHfk9T/XDu
	ljUCiJVEPKNcRPWthQRDvHgWffjsyDYGXLniGcg0jjepGLZcy3362o1eWP5laW53DVTu2z06VHG
	RA+WjW2rNxDpATnYaYHc8alA1UgOSR7se9/pIKNqEZqFGKsh1yQPOWkHSwEc6zlHj8KLHKaQ990
	8ENmZL6g1ZL6z10WrSjv2x7N5Ia00j5AE3BfLjZSWbR473s2bQ1OJ0+3hsVa/7CYow9n1mszjk4
	4h8fM7B2+a/f4n/m4CooQSIp4TLgiclY+jknjLu1L9TqQvdGEjUt0NwDrfS/RNdHHomf8AZtM/0
	g/1SpN
X-Received: by 2002:a05:620a:4489:b0:953:1885:7644 with SMTP id af79cd13be357-95318857852mr735479085a.19.1797842156164;
        Mon, 21 Dec 2026 00:35:56 -0800 (PST)
X-Received: by 2002:a05:620a:4489:b0:953:1885:7644 with SMTP id af79cd13be357-95318857852mr735476285a.19.1797842155720;
        Mon, 21 Dec 2026 00:35:55 -0800 (PST)
Received: from localhost ([2a02:2a40:7e76:200:257:2932:4849:da9b])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65ddd0sm158811166b.71.2026.12.21.00.35.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 00:35:54 -0800 (PST)
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Date: Mon, 21 Dec 2026 09:35:43 +0100
Subject: [PATCH 1/4] clk: samsung: exynos7: Do not define number of clocks
 in bindings
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261221-clk-samsung-nr-clks-v1-1-daab0fa130a0@oss.qualcomm.com>
References: <20261221-clk-samsung-nr-clks-v1-0-daab0fa130a0@oss.qualcomm.com>
In-Reply-To: <20261221-clk-samsung-nr-clks-v1-0-daab0fa130a0@oss.qualcomm.com>
To: Krzysztof Kozlowski <krzk@kernel.org>,
        Sylwester Nawrocki <s.nawrocki@samsung.com>,
        Chanwoo Choi <cw00.choi@samsung.com>,
        Peter Griffin <peter.griffin@linaro.org>,
        Alim Akhtar <alim.akhtar@samsung.com>, Stephen Boyd <sboyd@kernel.org>,
        Brian Masney <bmasney+clk@redhat.com>,
        Jerome Brunet <jbrunet+clk@baylibre.com>,
        Rob Herring <robh@kernel.org>, Conor Dooley <conor+dt@kernel.org>,
        Sam Protsenko <joe.skb7@gmail.com>
Cc: linux-samsung-soc@vger.kernel.org, linux-clk@vger.kernel.org,
        linux-arm-kernel@lists.infradead.org, devicetree@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: b4 0.17-dev
X-Developer-Signature: v=1; a=openpgp-sha256; l=5715;
 i=krzysztof.kozlowski@oss.qualcomm.com; h=from:subject:message-id;
 bh=GC+6E/cwR4TMsq4xMVc5+vX13r5eh13gHXFx1jrWblw=;
 b=owEBbQKS/ZANAwAKAcE3ZuaGi4PXAcsmYgBrKOTlD6pN50kVf0YFb/+8sExyjPMdXutxouh+c
 dnP6+3tujSJAjMEAAEKAB0WIQTd0mIoPREbIztuuKjBN2bmhouD1wUCayjk5QAKCRDBN2bmhouD
 1+nhD/9fGUIwXjiQcm3oxnWSLq/UVLgZi+F2oAWZU63xYvcIxwefIZNgiAvxSrWKs7KaTsaiKSV
 MrduFMJTrEXDt7bSHBsfuNpbvZti9Zzbl0E1KWk+RbiKtzJDfrxRUmuAcWPo/SGXRL61uqVvWV1
 LZtT+dafVuRRMxojZcbqhcg6tvttX2ZvpIdApRQEsRimiPfj5NkYPEJxbXhzFLqj2jYlCgxCSbX
 9iKIDoabahwu2KhDqLmNltxc9+eEPWfwhcf1QqjAJIwjnTgSwqlKYWrQq6WEh7f2P7ZYGvwfK0D
 en8Od0m/CQnoEABN56dIUKCO1qjyYTRk/rfEE5yWF4KTh3Wm/5WH21OtjbVlfWvWsL+Oe//Tbwv
 r6N7+sAwtads4Zgtj14UbMIkijmJgCqFNIqfZkJkHRiSbnlbf0kYBx+nAB2u/cXUA/bj7ba1o00
 hiOdZ7CJLtooCgRKSOO/ock4D17WmFgy5xvVRQJmjwex3ApcQZcBwiGeBUPBI50dVXMQYuLInp6
 eMKa/h1uPJPaZAa9s+Ew5tt1qd8TXhRDO3HhW0WKoSjYP7LWD5qxvdBaWugJa2RUFaOMEnxNINv
 6RpY2K9lvDj/67FkFSsaGgGKbO2jvtnZsk2dr6JTgd/lwIRBjug3HotWorjbM1dFFX25WjqPvvv
 Nx8AJQ91Q00kv7w==
X-Developer-Key: i=krzysztof.kozlowski@oss.qualcomm.com; a=openpgp;
 fpr=9BD07E0E0C51F8D59677B7541B93437D3B41629B
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIxMDAyNCBTYWx0ZWRfX1CuqwwgH8D3W
 j7dNx9StAkkU4YARgHaxuYzvf0/xKDSIJUy8urA1wTUYa+93wVr5F9hMtXL/OeJv4Ja8XGuBKtA
 +vmTpYCrBTeb7dRRQnq/Qugxs2IZD30=
X-Proofpoint-GUID: 6mxmLa73Lo7k1AqUwAErp8opNtEwqM48
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIxMDAyNCBTYWx0ZWRfX180UlxEEiW0x
 BitY1w5tWafB46WCcSkKty07EyJDBF1V/nFeSE9PocEVzEmBXCqdoTUI3SVNpDwNc6lwhFggzoh
 3Cc56k/infAvlwCLK4Xb5kRsgaAaCwYRoqZgW3WNVZcYQvQyV99onpqmgl/wlsKIWpHrZxlJ283
 n6V6bL46dhnPrktJHXqMMjqvWwZRgh5tTyW/28rcEN4cyTlKpBXH35cRI6zGQVxsw7OVFWfWHRf
 iFFQvRTDer/nVfA08XSLWrhcmeWymFOzwM8muOnQbkZcQAdwM2Zdm0+0A4yjoQDGHYhbV5/kJ7o
 EFx64/c2ZYIXjIlVTqE2WQyIfBvsAcY9L9KOhi42/moSVq7BlEwOoQUEBwMaJZpRwH7IHKm57jk
 F4L1zLejOx6kVIhFliDCZkrlTRYofzuxD9sWjHKxfBo05DRtXMjbGhNo1vdUQGfsJUigLthRLsK
 +slGnPMdIz6Dk2pooFQ==
X-Authority-Analysis: v=2.4 cv=ULJIjyfy c=1 sm=1 tr=0 ts=6b28e4ed cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=YMgV9FUhrdKAYTUUvYB2:22 a=EUspDBNiAAAA:8
 a=j1yX0cFe86g4VHQfEvsA:9 a=QEXdDO2ut3YA:10 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-ORIG-GUID: 6mxmLa73Lo7k1AqUwAErp8opNtEwqM48
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-21_03,2026-12-18_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 impostorscore=0 spamscore=0 bulkscore=0 suspectscore=0
 malwarescore=0 priorityscore=1501 phishscore=0 adultscore=0 clxscore=1015
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612210024

Number of clocks supported by Linux drivers might vary - sometimes we
add new clocks, not exposed previously.  Therefore these numbers of
clocks should not be in the bindings, as that prevents changing them.

Define number of clocks per each clock controller inside the driver
directly.

Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 drivers/clk/samsung/clk-exynos7.c | 35 ++++++++++++++++++++++++-----------
 1 file changed, 24 insertions(+), 11 deletions(-)

diff --git a/drivers/clk/samsung/clk-exynos7.c b/drivers/clk/samsung/clk-exynos7.c
index fe0fa5bdbd4b..99e309574979 100644
--- a/drivers/clk/samsung/clk-exynos7.c
+++ b/drivers/clk/samsung/clk-exynos7.c
@@ -31,6 +31,19 @@
 #define ENABLE_ACLK_TOPC1	0x0804
 #define ENABLE_SCLK_TOPC1	0x0A04
 
+/* NOTE: Must be equal to the last clock ID increased by one */
+#define CLKS_NR_TOPC			(ACLK_PERIS_66 + 1)
+#define CLKS_NR_TOP0			(CLK_ACLK_PERIC1_66 + 1)
+#define CLKS_NR_TOP1			(DOUT_SCLK_PHY_FSYS1_26M + 1)
+#define CLKS_NR_CCORE			(PCLK_RTC + 1)
+#define CLKS_NR_PERIC0			(PCLK_ADCIF + 1)
+#define CLKS_NR_PERIC1			(SCLK_SPDIF + 1)
+#define CLKS_NR_PERIS			(SCLK_TMU + 1)
+#define CLKS_NR_FSYS0			(ACLK_PDMA1 + 1)
+#define CLKS_NR_FSYS1			(MOUT_FSYS1_PHYCLK_SEL1 + 1)
+#define CLKS_NR_MSCL			(PCLK_PMU_MSCL + 1)
+#define CLKS_NR_AUD			(ACLK_ADMA + 1)
+
 static const struct samsung_fixed_factor_clock topc_fixed_factor_clks[] __initconst = {
 	FFACTOR(0, "ffac_topc_bus0_pll_div2", "mout_topc_bus0_pll", 1, 2, 0),
 	FFACTOR(0, "ffac_topc_bus0_pll_div4",
@@ -193,7 +206,7 @@ static const struct samsung_cmu_info topc_cmu_info __initconst = {
 	.nr_gate_clks		= ARRAY_SIZE(topc_gate_clks),
 	.fixed_factor_clks	= topc_fixed_factor_clks,
 	.nr_fixed_factor_clks	= ARRAY_SIZE(topc_fixed_factor_clks),
-	.nr_clk_ids		= TOPC_NR_CLK,
+	.nr_clk_ids		= CLKS_NR_TOPC,
 	.clk_regs		= topc_clk_regs,
 	.nr_clk_regs		= ARRAY_SIZE(topc_clk_regs),
 };
@@ -385,7 +398,7 @@ static const struct samsung_cmu_info top0_cmu_info __initconst = {
 	.nr_gate_clks		= ARRAY_SIZE(top0_gate_clks),
 	.fixed_factor_clks	= top0_fixed_factor_clks,
 	.nr_fixed_factor_clks	= ARRAY_SIZE(top0_fixed_factor_clks),
-	.nr_clk_ids		= TOP0_NR_CLK,
+	.nr_clk_ids		= CLKS_NR_TOP0,
 	.clk_regs		= top0_clk_regs,
 	.nr_clk_regs		= ARRAY_SIZE(top0_clk_regs),
 };
@@ -567,7 +580,7 @@ static const struct samsung_cmu_info top1_cmu_info __initconst = {
 	.nr_gate_clks		= ARRAY_SIZE(top1_gate_clks),
 	.fixed_factor_clks	= top1_fixed_factor_clks,
 	.nr_fixed_factor_clks	= ARRAY_SIZE(top1_fixed_factor_clks),
-	.nr_clk_ids		= TOP1_NR_CLK,
+	.nr_clk_ids		= CLKS_NR_TOP1,
 	.clk_regs		= top1_clk_regs,
 	.nr_clk_regs		= ARRAY_SIZE(top1_clk_regs),
 };
@@ -612,7 +625,7 @@ static const struct samsung_cmu_info ccore_cmu_info __initconst = {
 	.nr_mux_clks		= ARRAY_SIZE(ccore_mux_clks),
 	.gate_clks		= ccore_gate_clks,
 	.nr_gate_clks		= ARRAY_SIZE(ccore_gate_clks),
-	.nr_clk_ids		= CCORE_NR_CLK,
+	.nr_clk_ids		= CLKS_NR_CCORE,
 	.clk_regs		= ccore_clk_regs,
 	.nr_clk_regs		= ARRAY_SIZE(ccore_clk_regs),
 };
@@ -679,7 +692,7 @@ static const struct samsung_cmu_info peric0_cmu_info __initconst = {
 	.nr_mux_clks		= ARRAY_SIZE(peric0_mux_clks),
 	.gate_clks		= peric0_gate_clks,
 	.nr_gate_clks		= ARRAY_SIZE(peric0_gate_clks),
-	.nr_clk_ids		= PERIC0_NR_CLK,
+	.nr_clk_ids		= CLKS_NR_PERIC0,
 	.clk_regs		= peric0_clk_regs,
 	.nr_clk_regs		= ARRAY_SIZE(peric0_clk_regs),
 };
@@ -803,7 +816,7 @@ static const struct samsung_cmu_info peric1_cmu_info __initconst = {
 	.nr_mux_clks		= ARRAY_SIZE(peric1_mux_clks),
 	.gate_clks		= peric1_gate_clks,
 	.nr_gate_clks		= ARRAY_SIZE(peric1_gate_clks),
-	.nr_clk_ids		= PERIC1_NR_CLK,
+	.nr_clk_ids		= CLKS_NR_PERIC1,
 	.clk_regs		= peric1_clk_regs,
 	.nr_clk_regs		= ARRAY_SIZE(peric1_clk_regs),
 };
@@ -858,7 +871,7 @@ static const struct samsung_cmu_info peris_cmu_info __initconst = {
 	.nr_mux_clks		= ARRAY_SIZE(peris_mux_clks),
 	.gate_clks		= peris_gate_clks,
 	.nr_gate_clks		= ARRAY_SIZE(peris_gate_clks),
-	.nr_clk_ids		= PERIS_NR_CLK,
+	.nr_clk_ids		= CLKS_NR_PERIS,
 	.clk_regs		= peris_clk_regs,
 	.nr_clk_regs		= ARRAY_SIZE(peris_clk_regs),
 };
@@ -968,7 +981,7 @@ static const struct samsung_cmu_info fsys0_cmu_info __initconst = {
 	.nr_mux_clks		= ARRAY_SIZE(fsys0_mux_clks),
 	.gate_clks		= fsys0_gate_clks,
 	.nr_gate_clks		= ARRAY_SIZE(fsys0_gate_clks),
-	.nr_clk_ids		= FSYS0_NR_CLK,
+	.nr_clk_ids		= CLKS_NR_FSYS0,
 	.clk_regs		= fsys0_clk_regs,
 	.nr_clk_regs		= ARRAY_SIZE(fsys0_clk_regs),
 };
@@ -1099,7 +1112,7 @@ static const struct samsung_cmu_info fsys1_cmu_info __initconst = {
 	.nr_div_clks		= ARRAY_SIZE(fsys1_div_clks),
 	.gate_clks		= fsys1_gate_clks,
 	.nr_gate_clks		= ARRAY_SIZE(fsys1_gate_clks),
-	.nr_clk_ids		= FSYS1_NR_CLK,
+	.nr_clk_ids		= CLKS_NR_FSYS1,
 	.clk_regs		= fsys1_clk_regs,
 	.nr_clk_regs		= ARRAY_SIZE(fsys1_clk_regs),
 };
@@ -1212,7 +1225,7 @@ static const struct samsung_cmu_info mscl_cmu_info __initconst = {
 	.nr_div_clks		= ARRAY_SIZE(mscl_div_clks),
 	.gate_clks		= mscl_gate_clks,
 	.nr_gate_clks		= ARRAY_SIZE(mscl_gate_clks),
-	.nr_clk_ids		= MSCL_NR_CLK,
+	.nr_clk_ids		= CLKS_NR_MSCL,
 	.clk_regs		= mscl_clk_regs,
 	.nr_clk_regs		= ARRAY_SIZE(mscl_clk_regs),
 };
@@ -1301,7 +1314,7 @@ static const struct samsung_cmu_info aud_cmu_info __initconst = {
 	.nr_div_clks		= ARRAY_SIZE(aud_div_clks),
 	.gate_clks		= aud_gate_clks,
 	.nr_gate_clks		= ARRAY_SIZE(aud_gate_clks),
-	.nr_clk_ids		= AUD_NR_CLK,
+	.nr_clk_ids		= CLKS_NR_AUD,
 	.clk_regs		= aud_clk_regs,
 	.nr_clk_regs		= ARRAY_SIZE(aud_clk_regs),
 };

-- 
2.53.0


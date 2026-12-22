Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797952711;
	b=uAHfuxvy7sreulGwHih49OiK54N6PY/XtXTY/q9PApCIT2VzBHELJM+xr2GMDEoMkeIG
	 9rdVviY1oHTsc33yGZiZTl9elHDvhViZFXap6R2LMOpCOgUB9qR/HTpTjuBaxe8iQYDgr
	 VXIHdL446T4+NjZmTi4D5gHUzH1sDSwaasRvgdlmd0245yRp54yUWFwYTDD6u7IZQ40F2
	 6UsIY98ZxJimjW7fthFHoe3lbPf43DxBG8WhLNLvhFPwIXuNIRSlHfSFLx3BIcYq6RWCP
	 h4TeTd91IfNromwslylqmnFv4zitIo30YpW33D4PSeBzVP/26wWWE+mwO4G3DfK4qaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797952711;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=7JAS+t/zgpRyYi6wu29uT+lACpZ2gFrQqu3REXgajIU=;
	b=Uh7+gbUBZsuuNQMknzwBW4NyLknKgeBXLWWajhU4l3SVoU+qnSXz4mcl9YIfpX1hg3nu
	 g8zDmCicJ7RJUbRj8/uhh8T2KQobhztFlWK0VDr/lqsZo4CjBEE3atL31bTHaUZ0bKGAP
	 b4XYr76XjKmablUAQao4khOLz5UAntwPrKUCfpz50lNrp6SeNgwqqeF9IlCM1SkM6IGJq
	 /SR4inuuxekE0N1iUXfZak77ovgTMAeZXhdK9JpJ7gFgFEXzQC1tiO/iYuwwYcZOsXHF3
	 opwHKRENUeDCZvfhT9QV8dpPYw07+ZxtT3CT1gDaECkFDa6Y4Ny+rN0KvxR8eSlNaug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Zwq+iPPO;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="gkKjZPC/";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2FCF606A336
	for <linux-samsung-soc@vger.kernel.org>; Tue, 22 Dec 2026 15:18:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E2FCF606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=Zwq+iPPO;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=gkKjZPC/
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMELixZ4014993
	for <linux-samsung-soc@vger.kernel.org>; Tue, 22 Dec 2026 15:18:30 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	7JAS+t/zgpRyYi6wu29uT+lACpZ2gFrQqu3REXgajIU=; b=Zwq+iPPOt5EPK717
	8AIo/iFch6RFH0Ne3HFiKXm/+pWnna8oVC+UE+Qtk72S45iSIgJd71jL51G2+LKP
	Zhn/e4AcTM5rUKhfRAsBCI49U23U1Cw0FQ3iHRDANOhw9mCr333fBsRrI/J+0nrg
	AJjFmUZ8Q+rNszHf+CG/4Jcnwffi+OPpCsPvgz9ENF9eEMOyAGclOhjq5FXnyNsV
	QD5iWQsju1VHjEvjhLdkM7KMQYe3c5/xy4qKSPH4KFnOFKznjmsuQvsdhQ6Wut8q
	T+pihVeVSwiLoyEplJ+54v1tNqZIrLaN60xxE9gClWEYnArDJ0a31DUCUyGPApSQ
	RXYWbQ==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqpww10st-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-samsung-soc@vger.kernel.org>; Tue, 22 Dec 2026 15:18:29 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-9541f7a9888so125994985a.1
        for <linux-samsung-soc@vger.kernel.org>; Tue, 22 Dec 2026 07:18:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797952709; x=1798557509; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7JAS+t/zgpRyYi6wu29uT+lACpZ2gFrQqu3REXgajIU=;
        b=gkKjZPC/MM5vy0kEuC0fBSD7funndP2+FUltPAr5G/ofarvFkDbzD9IDOvOxRaF/G2
         RHjTIca1UIfBmLKgLJh64xTHNpOSx3EyTcE19DyFrPcBp9lCnxs3anLRMAJskPVLZJek
         JgUEU8jZQhAvI0yvihuGVXD5Lvlo2r+4pK4mVG/3aoKt9eONgDYnfVOipvhtM05aLvax
         GGU/F2LpyskGOU4+c9O4jJL52FJeeHjHqrP0UaxiNIgytQuRTkRvW0dJCNV4INow1uVQ
         GohBzcLNCnDvXeZkDsryyhXiFh/UHGNL52q+WrOOURwzwy9OhVB42IfkPYg5nNiArf6b
         K9xg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797952709; x=1798557509;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7JAS+t/zgpRyYi6wu29uT+lACpZ2gFrQqu3REXgajIU=;
        b=q/X2lWjDuDL07vD0Xsc8tekOlaxmQFuHlOLBMhaxok4esMd2iUtKA3y9nSbbXkenAY
         FLZ2t+lisyN8YUE1kekxHIP6TSPqkC/9ZEpTl8bXQtUjMaXBo3Crduzk6hmYFy0HPmZk
         HCPO1mrBzCll5h7HX7ecaxir2V11d5AB76RIig8JP5gPaZO6cjrUnauIFGm06ZIwuSb/
         UgQwYcDMhfIWa+w8fxvdMVOsSolcMcr2IEqj046Anzs7zUVyckZ1CKGFBGfR8FQCtT9v
         izPvNezk0S6fj4bUZcf+o1t7Y8PZ5xehDnWruJWyRaV/oAWBt96aSXj8aM6smVou3s3m
         /LmQ==
X-Gm-Message-State: AB4q+uF1KcBNp0Ef4oN3npL+cM0YDFo8thXrnghlMf3DQAV7J0zZCiA2
	MU813R7RFT64+q6wJjhVj3ciKG2ci4vuJFakw8EcCvXcHlJO9tlAyczRq2me6i3WXt68yCnVBVh
	gqjyrETDuza5u/q7I0bE2Dn0ka8jDs0zrjhYmnORBcKNbokTj2aSQ1Ull9UgrMNlH+9ywPlWyUQ
	==
X-Gm-Gg: AZFdTZdGsyvQHZkN88SSyo5TBBvTt62Qn59qTAGup/n8eO7sZw27dWp8rlyLV+Yr98H
	XRNq/W5styLend1KweaPpHvm9rF8gdRBgcKhVVsWpjWMksTjNa01s7uKLe/N8ELUpjs+hikI8aa
	YAgo7s3rqXCnOnZnU9YxsZzBZkPiUc9xGiDkf7gaPqYQdAf0x2HCNc7da3lx0cNGxGHUpW+xeBb
	DFr9qxrVOlJ5Y16OwwFiFBV3nwLroxSwdgXBipyy7CyPoBKF++cavEdiZtSsL3plW0jzDT1nHEP
	4aGC+6Z8a/aNtSPfbbOnJ7oXvfCA9/tqau178OJDZlRaSOOGoqkmOhxBYPtzdm0KEbdZESZCGLf
	MA10x0lGt9KkUD1XUo4+urT3vU+Zf+kBBo7uzqOA5jSkTfI4+MQ5UxDuMp00wyszpbsn4/S3wsD
	B/AkoWTQ==
X-Received: by 2002:a05:620a:2941:b0:94c:1c17:d6a8 with SMTP id af79cd13be357-9562d937fd5mr401622085a.37.1797952708902;
        Tue, 22 Dec 2026 07:18:28 -0800 (PST)
X-Received: by 2002:a05:620a:2941:b0:94c:1c17:d6a8 with SMTP id af79cd13be357-9562d937fd5mr401613285a.37.1797952708252;
        Tue, 22 Dec 2026 07:18:28 -0800 (PST)
Received: from localhost ([2a02:2a40:7e76:200:69a0:6ab2:3809:175f])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d05609ad59sm1788472a12.16.2026.12.22.07.18.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:18:25 -0800 (PST)
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 16:18:13 +0100
Subject: [PATCH v2 1/5] clk: samsung: exynos7: Do not define number of
 clocks in bindings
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
Message-Id: <20261222-clk-samsung-nr-clks-v2-1-331151a43e79@oss.qualcomm.com>
References: <20261222-clk-samsung-nr-clks-v2-0-331151a43e79@oss.qualcomm.com>
In-Reply-To: <20261222-clk-samsung-nr-clks-v2-0-331151a43e79@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=5767;
 i=krzysztof.kozlowski@oss.qualcomm.com; h=from:subject:message-id;
 bh=adRepIEwGWpD45ZMLxJ6m2hT9UfKxbqdVWLRMnDKe94=;
 b=owEBbQKS/ZANAwAKAcE3ZuaGi4PXAcsmYgBrKpS8s25n/GQH9CDOM569wUMurAXQC6QJcCoZQ
 yaDZAX99j2JAjMEAAEKAB0WIQTd0mIoPREbIztuuKjBN2bmhouD1wUCayqUvAAKCRDBN2bmhouD
 19QpEACFAs9GbwhyPMKuY3u6b+QYD1eZL/wLPWSEVwBoNqdGUAyDSw6X+2UJQqVabK/YDsdtbRq
 wVoXogOt3Em0xnpfzO+ym2BIgXbYdW1enQUJDdxHfp+P7fk2XZ2ETn3oxubdgs77vqD42E4Hbpd
 g3pZ7+PM39RK/pcRxoXR6QcTdY0TeGKcepO2Zr8UHHRj+/QguYWp/OTokyO125GYZ0q4DUkTf7x
 U7rkvHj5/VkDWWWJzjdlgiCtvZA/L8MKu++9EAJCo3NLoFHjYdsIzniNbuXHDHlUupJrmJJ1evk
 dauF/y3YBDKvkiiW6Uo/O093I6LbwKqQR77Fw+8/DUgo9I5i6spVYUirMMFpDE1IRGKPji6CBmN
 owcYNQxqhcMD+qE0kf8Uf43DSM3SEmPB3D+lFF0fo/S+NZ+C48GAZYj/NLdtfBW82PfrUBjB3TZ
 UKJgtVXN9JYppz8hgssIyXgshW4JkWTkMmnn+Uv1lz7FwutmRRwzzmeDQJxUJTbxGRLuiE2prSz
 /nI2lOhIlrY4yAUksdTMjPgdOJhQdT8OuL5Z6rbhtnmuY7B1phBj5omZm0LsxDafn72P2il0ZvU
 EBopcnNjh9FvV/tGHJU8BR7AFmZNlm7ZdG24WP72bXRGkOyFu553rBvBWfCVnClWbhbBhxAht04
 PIT1V0YrH+shyEQ==
X-Developer-Key: i=krzysztof.kozlowski@oss.qualcomm.com; a=openpgp;
 fpr=9BD07E0E0C51F8D59677B7541B93437D3B41629B
X-Authority-Analysis: v=2.4 cv=PZxqFShd c=1 sm=1 tr=0 ts=6b2a94c5 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=hD80L64hAAAA:8
 a=EUspDBNiAAAA:8 a=j1yX0cFe86g4VHQfEvsA:9 a=QEXdDO2ut3YA:10
 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-GUID: h0j8u9cQcvpQsej8kbBthMkuJeTB0-no
X-Proofpoint-ORIG-GUID: h0j8u9cQcvpQsej8kbBthMkuJeTB0-no
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA0NCBTYWx0ZWRfX81/g7zuQ5Z4B
 Uwm9nUI2ZLl4TCe6ntkE3BjsumHNS0q/UHFbM3NL1itiBii0DgEPzTYF7IZ4LhMOEMc58G04Gkj
 zsC7waFXZjk/2JzIO/uTianffU/x1Bw=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA0NCBTYWx0ZWRfX9NNlY/dCgMaC
 J5no/DA6gA0DCiC0vfoVlnmAxi+h3+Qbb3kbTzbieVuofHoaoe/Bjdh0jnOORXqhEH1lOs7qOSk
 1yO+dlUXwE5EIKDLetImjRnl/7lciYNQm3J+eVMund1Z0bx4xHeqqODHvcoeUKy/aoDxQUyZ9bO
 Y/mejxUmtuHeTYJGwDw/RdRFxNbIVkIq61BGN+z+V4/ktSWxkO9HUC7qxJY9jJx1upbHRuFFItA
 ujlP53MOmJ9XWg8Itw8ZpElTvG3hZ31HSVLeFE8UrAAPullOkPARi0ZPCBPoOKDEdPxcjcDzcXX
 ETdhZsHjvx1NLlSkKcvcJhukAC3Ub1ZPyh2nbVBpTgV5IlnReFM8yzyCFiGKQ7mSq+HlCMWlbZG
 0te1iMY2E6N1HhTtg2foYELXjnHZ2owueqfLiW4Y/wuYlXBEC01IAljFG3XfyY30FggVGRperUU
 is5it84HBWh/+yYBRpA==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 suspectscore=0 priorityscore=1501 adultscore=0 clxscore=1015 malwarescore=0
 bulkscore=0 impostorscore=0 spamscore=0 lowpriorityscore=0 phishscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220044

Number of clocks supported by Linux drivers might vary - sometimes we
add new clocks, not exposed previously.  Therefore these numbers of
clocks should not be in the bindings, as that prevents changing them.

Define number of clocks per each clock controller inside the driver
directly.

Reviewed-by: Alim Akhtar <alim.akhtar@samsung.com>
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


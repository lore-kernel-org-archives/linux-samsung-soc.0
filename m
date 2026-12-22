Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797952710;
	b=JISVSGyb1eaGT12vq+Fu7bWlqaFt4K7tmPxm6HP5WO13Y3I8b6bh36wAYIBMicBZ3VI+
	 cee4EtTQ2+jhkccyBZhxMGPpkEHPIxAVVa38zpX9tcCHDI13CHaAS/ct1t5GweVNCqXAD
	 fzK2/jUGFKqCdQX2z75zRl9Qx8RFFXjFWemHc2vdVEJEv29wHFRp/YJLejJKKkRAb1l1p
	 +LAURtGfSV+XfEpreKOBKiTejjeAOuc7OSFiHMggxx5UZXwPqizkB3AYmsqkxLYFntWrj
	 MYUGcdeJbuCmbVttzrxMchphVdALJnp8o2N+qVvxZsDI9fXlMqfVYwV7XxJB43VxCGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797952710;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=SVHc8tuTvCSlXshRtL4G5bK4mjXJO2Dk3Z3KKj2dkPg=;
	b=KcjWxcOb52zd0KzRrvf7xGL1arkXcNoIZnS1jIsD4ZVZivDXD2QYtDzmhr0NZqt9wEnD
	 kia0zqxcxSA1ZVGEdV/p+Ln2fXb1cq4qkB17g1dGQdxgpwcuB9j/QCAq6frototQc+/hY
	 TGQle9YNn4X77HuXQ3gVHqpICMjDtVgzZUTT4zJaPAh15IU9PIW/27kiIkc49Z942j6+Z
	 ZzGbxlJ/FHVcCofp0/NryxUSuwF1dsHWI/VgzAp8Q2Q1wHnPzAF+mSrWgUKo6McA7gmKI
	 Rr2u3l8BiERJTqDM83aYsOQclTjY0IVrm+3Mc4BBHNrpaXvC3jMsIWJ1p50hfhmPzig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pJCn5FIn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b="MLF7KP7/";
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D98F9606A334
	for <linux-samsung-soc@vger.kernel.org>; Tue, 22 Dec 2026 15:18:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D98F9606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=pJCn5FIn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=MLF7KP7/
Received: from pps.filterd (m0279873.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMELZcA4014740
	for <linux-samsung-soc@vger.kernel.org>; Tue, 22 Dec 2026 15:18:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	SVHc8tuTvCSlXshRtL4G5bK4mjXJO2Dk3Z3KKj2dkPg=; b=pJCn5FInyXPk04Hw
	h8ACfgzmzEh/VgDJjxstzQ5dF11MklgxxJWRf9QbIgE4drhpZunFBxTHYfcY8rAp
	mOh8V8U07n8E16A7DTs5bB6KRoCcEG2aEPTTXgKeFiD8++he7a9Bb3pNGHayUhNN
	PyZ6+dcViM5Vpo3oDSKvqRUVjHVtDZIiNjTboXspO8fY/cZTINF3hJCAY7X1l0TB
	i1iih/Qp6FER/WsyOkpRH+OpMKFYwuP76luNfyNULzpU4RLuTUGKhXYbDZFPWNzb
	llYYN2NZbZPwAE249x2VuLDSUbRW+qdCfQx/B27P7Nd7oFC+OfbTYMX85iTgCjtw
	Y8Jt6Q==
Received: from mail-ua1-f71.google.com (mail-ua1-f71.google.com [209.85.222.71])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqpww10sk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-samsung-soc@vger.kernel.org>; Tue, 22 Dec 2026 15:18:28 +0000 (GMT)
Received: by mail-ua1-f71.google.com with SMTP id a1e0cc1a2514c-9a3705f0a17so31509241.3
        for <linux-samsung-soc@vger.kernel.org>; Tue, 22 Dec 2026 07:18:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797952708; x=1798557508; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=SVHc8tuTvCSlXshRtL4G5bK4mjXJO2Dk3Z3KKj2dkPg=;
        b=MLF7KP7/Nn0v/6hi8u6fT7VGg8KDHhS5wjzTxrziEoQPbZT6r00WhzOwco4H8F2Lg9
         jEzEa2e+SlC2hB35lNPA4vMavjqSPx9gIbyJS5bq3Vlk969RpDsUzX56uhpxNpij5O9g
         jRkHL8rkT6CdSHgtmJXW88LIHXFNtyEngGXLFaULhdTQNJHzQkvKHjo2frrvKHMiHDmd
         AJszAfhsq+f3ttUV0h74Lu2vqUDHh5M/t3AyH7UbMITNao4txib52gjzwpld7S434RiQ
         QvP5to0Rl/bjtz2IYnuZWoiWhzHe1KfV7qrgYipkutN4+zIRt/mteOb4+f/CjaEO68lw
         6J2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797952708; x=1798557508;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=SVHc8tuTvCSlXshRtL4G5bK4mjXJO2Dk3Z3KKj2dkPg=;
        b=MPNdKfGy9lG/fUFgs5STWx09kuWByMclhov5GmNpviXe415snnpEzAtwQX5OqXbAhl
         n6k0fhNnuSZlQDEg0BY2VOhyAabLnPVakyNO4GhOZ9YN+AvynAjMV+aW+hKeouMuMxN4
         VBAa78xS+s21v14CSW9IIdvCZXKN+mKxaeLWtIkubBNsTgIqBb+3VALmioEoM2d3XqfD
         PdNgJ3mPJZLUeVeF1HdbqOCXXtAa/WEGDH/tqdRMnegwIuxwiZCy5MYnvZqE0xHLVZ+H
         c+ShrPXNhr2+LC81f249mJaxTbglppDZV1O6FkJbWZYD6eseOgnJ7DDX8XfGoigcqgGG
         o0zA==
X-Gm-Message-State: AB4q+uH76omi1uihYEB2rmgbuPdrGVJ6GwNrh6408gczHSGL75no+FPj
	2sTgsK4fjB5A8qx7Z1Tf4/6roTsmQaLEKq7oKeDQcKcHBezgbWgGHv0uef0UgpWTCMqg5b7cDR2
	cuh81zmrWc92BLhBJw0PJR68H5r1t0Cdjq02E24D8qMkRIJ5bgAhTXCG8BrHI0GlmoISCAlkUiQ
	==
X-Gm-Gg: AZFdTZeeHXyU9bdOxl/fnBA5O64IeDUwixPIaGMFEjAPO2/m1TqM+Vx7T1nStY49ZjX
	5HkoSNsGw5bBBU8rbgjR6u0pTKTspFZJguN6jEDOUYQhJkaOAmXJLOl0UdrR0WLwqttRB7QlmhS
	y+LK6V/AIQQZOObCF5f6EvqDGMUvNIBIYUzq1wjSxJ335/WCZn47Lw4mtTRjzerqyM9qN0GT/0q
	sO0LwV6sTfs4jn3lfqS03G52u2I2UTZsSRcn1QvETX+daNRY32JVEAPVKdz07I18q56w6VpT716
	USShn08aBn0f2xK+Aza1EF9QxJQl4KJruv6HIWRfY3qIeicq2pT9YOOEvdvAA87j47kL6yDduvm
	71/yScdu4lqtrKlDNtyPuq2QiDrsl/xxCadYF2Bb+8aVJaD9V2cY7+yEr/I2M6OBWARvgeN2b5E
	IiUKAmHw==
X-Received: by 2002:a05:6122:330e:b0:5f1:d787:ca40 with SMTP id 71dfb90a1353d-5f1f4bc4e0fmr852581e0c.19.1797952708303;
        Tue, 22 Dec 2026 07:18:28 -0800 (PST)
X-Received: by 2002:a05:6122:330e:b0:5f1:d787:ca40 with SMTP id 71dfb90a1353d-5f1f4bc4e0fmr852567e0c.19.1797952707834;
        Tue, 22 Dec 2026 07:18:27 -0800 (PST)
Received: from localhost ([2a02:2a40:7e76:200:69a0:6ab2:3809:175f])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a44039dsm260618166b.10.2026.12.22.07.18.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:18:25 -0800 (PST)
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 16:18:16 +0100
Subject: [PATCH v2 4/5] dt-bindings: clock: samsung,exynos7870-cmu: Remove
 define with number of clocks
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
Message-Id: <20261222-clk-samsung-nr-clks-v2-4-331151a43e79@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2375;
 i=krzysztof.kozlowski@oss.qualcomm.com; h=from:subject:message-id;
 bh=3U2+09sJzSCOK38ptJnSULSExNvqXZbYb/Ha1zauY5s=;
 b=kA0DAAoBwTdm5oaLg9cByyZiAGsqlL7I5BeFJdm4Ffq07y87Eezj21+iQg+A6nF6NgFASRYk7
 IkCMwQAAQoAHRYhBN3SYig9ERsjO264qME3ZuaGi4PXBQJrKpS+AAoJEME3ZuaGi4PXOEYP/3/T
 MfwoaH3RBvuQ+y/jAQIZqRlrQxI/8oAbW7t1sB5wW00IQvnT1AORg3xQ9DDyIrd7OkxE3DOVC7B
 J0D4TzAmjSrTQ8YbtsQo+q+GyC7fsxoS1N6E8v++EqtG5qfK1xHlz/09b1nTLHvwyTz4qaWUDXD
 W/4ulExvoIPiecQhMOx9mWdldVQROt1/3xM2UYDLAmEGFWZC4VwG5Ba2K9XVT2Sh3C2xPJqTh+f
 7iCjGZoDbw5IMucUopsjBI53YPKrzlww2pN50TWOc34xJQWhhsUM2N3RC0dyZm4MUW2uPfBAUh5
 cgw2F14WW9/vX/wN3rbfLKkw44VcNS4HtVcVMKAXhrcL1toE7MNL29qU5laWq6iueHAjMMtAwV3
 7soJIAMfXq4sbFc3u0PTLlcT+I+j9ec7b2lQIigmRY+SXX7Z3leBkXfnuZ/YU7QjqPuW3DQgVqY
 CJQmB/Kqr0x0mYWR7P19LdqZ2Q0e4UM0HZaeViRZcO0/alEBMk+R9LkemJhVNjwVKlz35U+PYpK
 1r+/5WVveCs1ndyJFHpWwNQMFI0puUh2qPV12iMaSowjAYCW7DdYqoAi156eLfg4082GQtnieC5
 mYxtA3zol9p6wXKgAIYDgcDytBYQtdvCtmHPo1nAO+CvCbh19IADMQAzfeAPN+3AgeW+g5JgQmF
 tbxdL
X-Developer-Key: i=krzysztof.kozlowski@oss.qualcomm.com; a=openpgp;
 fpr=9BD07E0E0C51F8D59677B7541B93437D3B41629B
X-Authority-Analysis: v=2.4 cv=PZxqFShd c=1 sm=1 tr=0 ts=6b2a94c4 cx=c_pps
 a=KB4UBwrhAZV1kjiGHFQexw==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=rJkE3RaqiGZ5pbrm-msn:22 a=EUspDBNiAAAA:8
 a=40ZadQG_5TSpUFOob3gA:9 a=QEXdDO2ut3YA:10 a=o1xkdb1NAhiiM49bd1HK:22
X-Proofpoint-GUID: _38WooUHfps6doPbdwIL43G0NI05d17J
X-Proofpoint-ORIG-GUID: _38WooUHfps6doPbdwIL43G0NI05d17J
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA0NCBTYWx0ZWRfX3Q3dxgiX9eIU
 fAftbEsC2T/mT6/lpzita1tg8l1DJgH48GKAgGFYjy7mNFCjvsdvtxWm8zPf+EfOhRG4qxiuUV+
 SKIVt3b75Y7y8L61Hcl6a9Mwl4pgwgo=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA0NCBTYWx0ZWRfXznOXz1+sx3lC
 BRWbV2cTPeIqZcEvSmXVfOazQwJ76m4twgl1M6x6lEonkSg3Mqjpq2fsQwS0P5BqvwdJv9w+78i
 LRG8buPfN1J21ISquE1XPczluhbKKJnC7xqY6KxcbVrdawmkYVkrcmdNQX1Dw0ITESeUT57kLoN
 Apz/KEUkZRshrSDzDrxE4oyms1D9nOapHqkYRHR2BMKU9I3754L6CJ7gqkkHs0y7lFOMlEXLxfQ
 Mw9Wo2RB1yaRkIVafDZdFciqMB7jT2am2vv8ck4ongg0+XRTGS3lJlzb9i7Omigu23rIoLQQaE9
 YAZGEcbi8acbFsRuRAtMxnfED/7eGQP9o3COmONHoSUSXg7fI4ARUQp/A200m9hy785nZGxuET1
 sLEfjvmh4ROaDMrq8RtZqzKdGVxCcFpXJeos+4W5ZgC4pDvJAU61MFud+BJPabcHCzf4AAMKp5t
 aWSKZdTEeZv8bMg93bw==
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
Remove it entirely from the bindings, once Linux drivers stopped using
them.

Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 include/dt-bindings/clock/samsung,exynos7870-cmu.h | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/include/dt-bindings/clock/samsung,exynos7870-cmu.h b/include/dt-bindings/clock/samsung,exynos7870-cmu.h
index 57d04bbe342d..950db40aae5f 100644
--- a/include/dt-bindings/clock/samsung,exynos7870-cmu.h
+++ b/include/dt-bindings/clock/samsung,exynos7870-cmu.h
@@ -138,7 +138,6 @@
 #define CLK_MOUT_MIF_CMU_PERI_UART0			126
 #define CLK_MOUT_MIF_CMU_PERI_UART1			127
 #define CLK_MOUT_MIF_CMU_PERI_UART2			128
-#define MIF_NR_CLK					129
 
 /* CMU_DISPAUD */
 #define CLK_DOUT_DISPAUD_APB					1
@@ -183,7 +182,6 @@
 #define CLK_MOUT_DISPAUD_DECON_VCLK				40
 #define CLK_MOUT_DISPAUD_DECON_VCLK_USER			41
 #define CLK_MOUT_DISPAUD_MI2S					42
-#define DISPAUD_NR_CLK						43
 
 /* CMU_FSYS */
 #define CLK_FOUT_FSYS_USB_PLL				1
@@ -203,7 +201,6 @@
 #define CLK_GOUT_FSYS_USB20DRD_ACLK_HSDRD		15
 #define CLK_GOUT_FSYS_USB20DRD_HCLK_USB20_CTRL		16
 #define CLK_GOUT_FSYS_USB20DRD_HSDRD_REF_CLK		17
-#define FSYS_NR_CLK					18
 
 /* CMU_G3D */
 #define CLK_DOUT_G3D_APB		1
@@ -223,7 +220,6 @@
 #define CLK_GOUT_G3D_SYSREG_PCLK	15
 #define CLK_MOUT_G3D			16
 #define CLK_MOUT_G3D_SWITCH_USER	17
-#define G3D_NR_CLK			18
 
 /* CMU_ISP */
 #define CLK_DOUT_ISP_APB				1
@@ -254,7 +250,6 @@
 #define CLK_MOUT_ISP_USER				26
 #define CLK_MOUT_ISP_VRA				27
 #define CLK_MOUT_ISP_VRA_USER				28
-#define ISP_NR_CLK					29
 
 /* CMU_MFCMSCL */
 #define CLK_DOUT_MFCMSCL_APB		1
@@ -269,7 +264,6 @@
 #define CLK_GOUT_MFCMSCL_MUX_MSCL_USER	10
 #define CLK_MOUT_MFCMSCL_MFC_USER	11
 #define CLK_MOUT_MFCMSCL_MSCL_USER	12
-#define MFCMSCL_NR_CLK			13
 
 /* CMU_PERI */
 #define CLK_GOUT_PERI_BUSP1_PERIC0_HCLK		1
@@ -319,6 +313,5 @@
 #define CLK_GOUT_PERI_UART2_PCLK		45
 #define CLK_GOUT_PERI_WDT_CPUCL0_PCLK		46
 #define CLK_GOUT_PERI_WDT_CPUCL1_PCLK		47
-#define PERI_NR_CLK				48
 
 #endif /* _DT_BINDINGS_CLOCK_EXYNOS7870_H */

-- 
2.53.0


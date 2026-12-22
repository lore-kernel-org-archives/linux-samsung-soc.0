Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797952710;
	b=5J9rhhwCKftIFbO9jN4Xqxskh3Luia1JYDHNcVk0cTqn7WgGSmT9ctBgNZQiZFbU8voP
	 AODLLShy9TH/OyKc7H+CCskhQMgc+A4cBFNwzmGOr+99b7jAwMF+EJ1n4bA1Rj3BbM3ib
	 EPS/RVz43hYHAhnro1wjpB537c3IaPwUE6GMmqrayCNHC+icpy5sEwwOGgQMbaOjld1IY
	 z2dckk+lxMI3tQBEPk0RrAjXMwUCAKJFozHImgsTk99f/ZvF0aG+d0y8D5TsMUvP2H4uK
	 B48JfnyyozP4lCLAiye/c0nWQ/KRtKgYJuNYUHYLD62uNuLrrQkLNaqQxzr1Nl0QQiA==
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
	bh=u8sTIqKZ5alwD86tHAqKp0RgyPFbcYPjSAmTUA0lrVI=;
	b=qrqhZ2K9W9UyJOIvHivseNNNj/OvOXkh6/Tpr7WhBY4MAsHDxXMh93z/3UGzjlPHOkMN
	 84/QB4yJi5WQESqEZ1AGx7iK23X4v8EepyOw+30NvTXu6oJJa6Gs1VHJvoEvy8X5D/rk3
	 0+W7vfnVNmw1oA0HDxpOCQzFrseLOy2Bq0/03YEAk+0f+POmRKLDcCTkfiellT/yZi+eV
	 FLMUUc8hhN/QnG5Q9pwgR/XEQ3uA8y8KzNrWMxmIyjj3izobl/srYLHHqvgT/VEPGbQj3
	 /jHq+LWyAkq2l5kZ8TO9UFEgp3+CTMzf8XSoaHA4BaZeLzd4BlAuBxpy2o+Q5BnMaIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=liaqVziB;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bn2M3Ht2;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FC51606A339
	for <linux-samsung-soc@vger.kernel.org>; Tue, 22 Dec 2026 15:18:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FC51606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=liaqVziB;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=bn2M3Ht2
Received: from pps.filterd (m0279869.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMF6quf2820338
	for <linux-samsung-soc@vger.kernel.org>; Tue, 22 Dec 2026 15:18:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	u8sTIqKZ5alwD86tHAqKp0RgyPFbcYPjSAmTUA0lrVI=; b=liaqVziBap0jx4jo
	owkBotQ3N/TlnjjjcHsGqOz52VzA34XDeLTNjOgmW7Hcpu7/GB2Uun69PQIy9fnP
	IRmr56mC/dG4cRM3crNUxnTOqXz9a2aPfBAhM+Soos+mzT7RXVvr3LStuboLSWRa
	jHBaI23dHjT5meQHA8DqP4BTPGyJbaXJqHiGW5X+wtDyn/m3jgOuk+45DkdYcH04
	/UC8KPojxTNOG7iMxhlkBj2jgszSnyZv0ZE/fmk+Kxteus+O8UVezaJeidt95G5W
	OYxMM3m4JRoiSPiJwzC1tmYgVVZgz00iIkphOnwADg/DASQwlcmt6MeDzyjQSSBU
	9G/acg==
Received: from mail-qk1-f199.google.com (mail-qk1-f199.google.com [209.85.222.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqujj01gv-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-samsung-soc@vger.kernel.org>; Tue, 22 Dec 2026 15:18:28 +0000 (GMT)
Received: by mail-qk1-f199.google.com with SMTP id af79cd13be357-95452706a02so190437185a.2
        for <linux-samsung-soc@vger.kernel.org>; Tue, 22 Dec 2026 07:18:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797952707; x=1798557507; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=u8sTIqKZ5alwD86tHAqKp0RgyPFbcYPjSAmTUA0lrVI=;
        b=bn2M3Ht2g90RH46GGX6POjU71Y3Iqwei213m1YpffEGFVv7dO/9MkoWORFB+EN2R/O
         bHwb29hvaQv5OmoC6J1jk9cjKwJinpiSQfzfvnvQc0UgkFWAKrFPvUkoaNiCx22i9bBY
         s7yOyYDIFSq6jJixo6g7+o871AuFhpBb+EZCjmNopo4b1M98qzt1g3KQFu2VKo3+Zrva
         UPbmxoKffIlY8ZQodOhsjhYbIdaOvmgPPX8itf6YkPPqGL+Q9KELUVn9rfNOOeQdWNR4
         IfNgFlJW4oOBl5BKNj3HCT3cKMez3I5lc5Kgu/isRrp8C46teD/rixuAHqV0q5Eg9CcQ
         b2MQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797952707; x=1798557507;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=u8sTIqKZ5alwD86tHAqKp0RgyPFbcYPjSAmTUA0lrVI=;
        b=uMoR5VSaXqOX2aXNsTyJqisOMd3x3ebaatMdPhqxYPzqCXPXw+nYV8xNI2bNPeE85m
         Hh3lcD484EXib74v7obhkXsFTKHf5w3xpKJoOnkRQlwEH4YRUnAPXe881Y9j0DDCkMsD
         7eiag521J1hrRKweJF9jnz+xHIATgftis+Gf34BndPMCQB/g3oqtsQOU2zVcpqF4Ets5
         jSS0xY50lVfIfOFnz7rwj8ertVVOxOwTPgNxR1VHO8aDJHLXOgPkUywKzYOmwnt32gNY
         SyXNvDzsN0nhMmdvZzroMYhONyaDTKaM6XOcF22T/czEOSEI1ve0NvAamA6WIJPoPnuO
         6hFQ==
X-Gm-Message-State: AB4q+uEuJaFdf+PRMCVjjSLhBRVFIXptx2uvahDqQW5DzWjYNaVoyZSl
	xG3C8mlAqwSu2uWtbv1XhAukYIhjexWFpZn7TDhLiaXFVaf4/CaD7G0od2/+8h/m/yJnpM5QNzJ
	94GnpBF/QIHHfjdocFazocThmozqTLlKcGDHPqJ3wALhxl/SWoz5iPCNlRuSYsA6LwityakfU5Q
	==
X-Gm-Gg: AZFdTZfA2G8nrMykTtCiDUYTPIkOOPhkh6Fubp0/DkOfxMNDWb77keTr6IqjMJBMJwj
	RYehRpvQid6zUiVXMsY8FtjxEFafQIa8XehnBAnpvwaAS+lF56YNeqRrjCTXLIY7JK2vV9+a0Zj
	AJGABhio97WH7/uT+HmIQmpX0uLqLNmuG6RYOHSwufLCBETfyYdNjcv1QLM3f3iOoEAJLrRmTzQ
	8/iZ7vw7t3dAx/fCPEFf3l0uztlteIBACg94ObxxGitA62PVYWmme8NDZDlmZsYPmM1BlsRrQiZ
	tFpVqZfXSZXL+HJkhwppApgC1XIIISV7NQacXwdV/RtlrxQt+nUgaukYM+g8r14RQY2XKA40WVK
	700badWkhaTk1HKC4tBVvgsqW+nVSK9ghzjfts+On2V1bXalMMUSjv0dgQvlYIKk3uh3oBgEhAA
	UxsX2jzg==
X-Received: by 2002:a05:620a:461e:b0:953:2649:e4ad with SMTP id af79cd13be357-9562c9bdd5amr397276485a.53.1797952707409;
        Tue, 22 Dec 2026 07:18:27 -0800 (PST)
X-Received: by 2002:a05:620a:461e:b0:953:2649:e4ad with SMTP id af79cd13be357-9562c9bdd5amr397266585a.53.1797952706922;
        Tue, 22 Dec 2026 07:18:26 -0800 (PST)
Received: from localhost ([2a02:2a40:7e76:200:69a0:6ab2:3809:175f])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6326besm257969066b.50.2026.12.22.07.18.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:18:25 -0800 (PST)
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 16:18:15 +0100
Subject: [PATCH v2 3/5] dt-bindings: clock: samsung,exynos7-clk: Remove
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
Message-Id: <20261222-clk-samsung-nr-clks-v2-3-331151a43e79@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=2581;
 i=krzysztof.kozlowski@oss.qualcomm.com; h=from:subject:message-id;
 bh=eXs1AXe8fMg1QBIcwPBAUS1UyMuTTN3zo0QYYPOv85M=;
 b=owEBbQKS/ZANAwAKAcE3ZuaGi4PXAcsmYgBrKpS9OBLPYQN6wjgH7tBvft5ML1dTQ49ryF0d9
 Z4mRK4q3ZyJAjMEAAEKAB0WIQTd0mIoPREbIztuuKjBN2bmhouD1wUCayqUvQAKCRDBN2bmhouD
 1zgzD/wJq7P1XRGv+o2WdBSKn9kug/iG3B8xy9BSYQKDJVMQKu0hZkX3XCtJSOw4aFQX0KnUnKW
 LhFu6JSScgCUyfKE2s2Vu7MsImmp1mapsCINN8PThB2JQA+3L4j5GXae33YGlEP7KPCU/fiaMHg
 q5Q0FplIL9nQEwzRi5Co8wBCQ4gdbzLqr/VwEMBWxsUvB2UucKpYLv6Ggv9vqgdGSK9g0Se6of/
 IMWQ9wFplqA/QIn9cB+19awonJyLzuMBN9dKfz+aP5czpx3uGNe/E6YbkOX0AZheJjd7AophDql
 kT3A+/ADEiJGKSU8b9sPh+ep4R0l2/q1tqjuVoqFKUa5EwlSe85USIsNFm9COcMBX3fvVpuKczm
 ABZ7JQXGuboPKLWz8d6fS0QfvoNyNUjqZO/80uSczMDmhAYbcJd9VOx6M1yymLnauFL+Pp0zF9M
 /J1r19xfpf3+nlgoaQC+ZmdQO8RGBQH8uoojkQbT7mTSFPf7WMlgjWjYCrOu/I8M3wIfyRRILjp
 vOrhWduTKvw/3hCFOpBOqRbgsu+ybe6ggO5MS7xa5UGCGf6hUbNf8k2/KMsjXTC8dyrENEqaQyW
 xnAU3Apk4EInRuSPOl4c543nm3n83raDbEi8WaZmeDUniBliTcNt9HUSZdazC18fzyXrbrcjSLL
 8tk9m4KYjfYUXLQ==
X-Developer-Key: i=krzysztof.kozlowski@oss.qualcomm.com; a=openpgp;
 fpr=9BD07E0E0C51F8D59677B7541B93437D3B41629B
X-Authority-Analysis: v=2.4 cv=O5OsLx9W c=1 sm=1 tr=0 ts=6b2a94c4 cx=c_pps
 a=HLyN3IcIa5EE8TELMZ618Q==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=_glEPmIy2e8OvE2BGh3C:22 a=EUspDBNiAAAA:8
 a=40ZadQG_5TSpUFOob3gA:9 a=QEXdDO2ut3YA:10 a=bTQJ7kPSJx9SKPbeHEYW:22
X-Proofpoint-GUID: woXaU1sshw7B6lHDCVX9A63EZh7OV7_Q
X-Proofpoint-ORIG-GUID: woXaU1sshw7B6lHDCVX9A63EZh7OV7_Q
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA0NCBTYWx0ZWRfX9aLpCjTqxsFi
 kBcxJ2kjs3D3yMoTT7hJeAFVHUEtbj8AduaeRtL+rNi9RSsTiYXgRiZW/M2Pbh7G9uJfp1EgKIi
 ddE+8Wl2yiiCEc8R/X5VTwqvJAXnxQ0=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA0NCBTYWx0ZWRfX1hpv7xmi5Cka
 JtCcBLs2wlNwnY3HkWAtGumrdy+1eXqPRV//BcdkGO2sE2AjPJwW8J0canv2N/kgOSJa4l8m7h2
 HRy06r3IGzvbQPeT4leOaWoGqqu3ElcKqloiiG9PLk4NfaK/iJNQLhDrwf/FOSBc/J9/XMxJaSV
 zoF84rbwWVkbw7q57Bj35d8tu/l2fuTkSNKryaSpW+KhGDS7/H8GVvNHuFdMu2unYLokW3ulbgF
 sviR5Ut8jbfluIanQbXimj0Xh9GS95MT9ioY/rZuBZ/CatF2yCjIhkT9H+8GZIi9kmE3fyVnJ95
 pajZrm1aL4XZOTUPXlvY4cpR0peZKmAEb6oIjjaZTQx9Gktq/3h8rJbCMYrQEjwOeGDE+IRp6N8
 tLeCh/mlkxdnWoWVnSEhmpSMI0H8MZBRbqUBeOud+8TC5NHcpiOR4Xv7P5BIjQZIiRyFM6/ycQu
 b762zNj+l3Ns5vkEbRw==
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 clxscore=1015 adultscore=0 phishscore=0 lowpriorityscore=0 bulkscore=0
 suspectscore=0 spamscore=0 malwarescore=0 priorityscore=1501 impostorscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612220044

Number of clocks supported by Linux drivers might vary - sometimes we
add new clocks, not exposed previously.  Therefore these numbers of
clocks should not be in the bindings, as that prevents changing them.
Remove it entirely from the bindings, once Linux drivers stopped using
them.

Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 include/dt-bindings/clock/exynos7-clk.h | 12 +-----------
 1 file changed, 1 insertion(+), 11 deletions(-)

diff --git a/include/dt-bindings/clock/exynos7-clk.h b/include/dt-bindings/clock/exynos7-clk.h
index fce33c7050c8..fd1324753e35 100644
--- a/include/dt-bindings/clock/exynos7-clk.h
+++ b/include/dt-bindings/clock/exynos7-clk.h
@@ -29,7 +29,6 @@
 #define SCLK_CC_PLL_A			19
 #define ACLK_CCORE_133			20
 #define ACLK_PERIS_66			21
-#define TOPC_NR_CLK			22
 
 /* TOP0 */
 #define DOUT_ACLK_PERIC1		1
@@ -48,7 +47,6 @@
 #define CLK_SCLK_I2S1			14
 #define CLK_ACLK_PERIC0_66		15
 #define CLK_ACLK_PERIC1_66		16
-#define TOP0_NR_CLK			17
 
 /* TOP1 */
 #define DOUT_ACLK_FSYS1_200		1
@@ -68,11 +66,9 @@
 #define CLK_SCLK_UFSUNIPRO20		15
 #define DOUT_SCLK_PHY_FSYS1		16
 #define DOUT_SCLK_PHY_FSYS1_26M		17
-#define TOP1_NR_CLK			18
 
 /* CCORE */
 #define PCLK_RTC			1
-#define CCORE_NR_CLK			2
 
 /* PERIC0 */
 #define PCLK_UART0			1
@@ -87,7 +83,6 @@
 #define PCLK_PWM			10
 #define SCLK_PWM			11
 #define PCLK_ADCIF			12
-#define PERIC0_NR_CLK			13
 
 /* PERIC1 */
 #define PCLK_UART1			1
@@ -117,7 +112,6 @@
 #define SCLK_I2S1			25
 #define SCLK_PCM1			26
 #define SCLK_SPDIF			27
-#define PERIC1_NR_CLK			28
 
 /* PERIS */
 #define PCLK_CHIPID			1
@@ -125,7 +119,6 @@
 #define PCLK_WDT			3
 #define PCLK_TMU			4
 #define SCLK_TMU			5
-#define PERIS_NR_CLK			6
 
 /* FSYS0 */
 #define ACLK_MMC2			1
@@ -138,7 +131,6 @@
 #define OSCCLK_PHY_CLKOUT_USB30_PHY		8
 #define ACLK_PDMA0			9
 #define ACLK_PDMA1			10
-#define FSYS0_NR_CLK			11
 
 /* FSYS1 */
 #define ACLK_MMC1			1
@@ -156,7 +148,6 @@
 #define DOUT_PCLK_FSYS1			13
 #define PCLK_GPIO_FSYS1			14
 #define MOUT_FSYS1_PHYCLK_SEL1		15
-#define FSYS1_NR_CLK			16
 
 /* MSCL */
 #define USERMUX_ACLK_MSCL_532		1
@@ -192,7 +183,6 @@
 #define PCLK_PPMU_MSCL_1		30
 #define PCLK_AXI2ACEL_BRIDGE		31
 #define PCLK_PMU_MSCL			32
-#define MSCL_NR_CLK			33
 
 /* AUD */
 #define SCLK_I2S			1
@@ -200,5 +190,5 @@
 #define PCLK_I2S			3
 #define PCLK_PCM			4
 #define ACLK_ADMA			5
-#define AUD_NR_CLK			6
+
 #endif /* _DT_BINDINGS_CLOCK_EXYNOS7_H */

-- 
2.53.0


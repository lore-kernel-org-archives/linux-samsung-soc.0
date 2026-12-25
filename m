Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798189596;
	b=0Fa1hO/pcG5eQL8CAjOWOFGByrszNoDRpnqgtYjrATj/UOlsAn1VevYwdhvXlbb5Zv+0
	 1fEXki62GsTkVMq3ft5PfEXuhLTeoTBjXIspK9ePakD4Sfr3qWNl503WRxSSbQbWkWqjw
	 I1fXwUHtVb18QOK/3AAs9pyQzULnRFDqRuMFqF9GhyPX0RPCbb8YtfX7qCv+MJ9g7Kurl
	 kkvYS1wYuZ8sjaPXNQKOLUACtasoXoS37CcfaL7GWPwkBYoB8fjNPJfi8tKX+n/HP0u/V
	 HJ+ymRH0QYlfYYaW1armm7OVE4RoQ/LdAFylxT7eQ/c3c5vtfwn9/aFlS3Y6y1pCtTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798189596;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:From:To:Cc:
	 Subject:Date:Message-ID:X-Mailer:MIME-Version:X-Developer-Signature:
	 X-Developer-Key:Content-Transfer-Encoding:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-ORIG-GUID:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version:
	 X-Proofpoint-Spam-Details;
	bh=CRsQGrOIW08Ux4pbLwuMcbT7Hd8+VD1j9vmi/SmGzco=;
	b=QTdMFCE8++YybMahztWOmVE/9UNBMfGVIwASHBhYBRJLgpeFZpZNNbYihizue+tgpKab
	 TPP9pXrLWY0P02aF7u9wgVdG1pgVlWqURUqRvPC/GTXPMeAqKMZudVWZUINd8pTyRwi0x
	 2QMJP7mzCvlKF+GMk8G7c+ALVST2i1ETjajNnBZKSzZzKmGmyK/UIScxvRUNLf03XDu5r
	 JZwbW1PQ/XQZ4Bghx4WfWJImfHp9SuLtOc84tmf4UJ4+FRYKhmiFQAols79Nq7ouuW5pR
	 DUWRX1ws6ZzTPr8Sr96ac2jUj3qVEYS09ZGmRtFCaFXLh1bOPnoDGQTitp5QgQXxvLQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nI0lNKWZ;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RsY3PvYb;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B64E3606A31A
	for <linux-samsung-soc@vger.kernel.org>; Fri, 25 Dec 2026 09:06:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B64E3606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=nI0lNKWZ;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=RsY3PvYb
Received: from pps.filterd (m0279872.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BP86GQ41514210
	for <linux-samsung-soc@vger.kernel.org>; Fri, 25 Dec 2026 09:06:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:date:from:message-id:mime-version
	:subject:to; s=qcppdkim1; bh=CRsQGrOIW08Ux4pbLwuMcbT7Hd8+VD1j9vm
	i/SmGzco=; b=nI0lNKWZ/aXh/zk24NivFXiTLuQ4SuoyL3eL6mWx1ZWhECKJvjC
	Ke1oABz0ipdVk9eaeO7cic3Dbjqyo1HC9R9sPY8wIwCIROdnFC5KReERydbnR59r
	QMdlP+o2whjhHQohhtG+zCnVsmD9yACSQ77FDe3Xv6j/fO3fUT7BnqMcrZO9zpti
	NbeuNsoZ/PBVKiqObh5GA3dp3sc1vmBePC3DnB3uKVd5svkn7lCLpwoZk6Rw4cfa
	BuI4lYnDRvDkUMXKywmSxnPhrPk7qAyTvtIWEkAJBl3VwOwxIwDxmckUhYycDv5b
	0cq5HcrTGocLlz6T/GBqsD/wdE4pIPafhZQ==
Received: from mail-qk1-f198.google.com (mail-qk1-f198.google.com [209.85.222.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jsk3v0c4t-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-samsung-soc@vger.kernel.org>; Fri, 25 Dec 2026 09:06:34 +0000 (GMT)
Received: by mail-qk1-f198.google.com with SMTP id af79cd13be357-9547fb7cacbso711275985a.0
        for <linux-samsung-soc@vger.kernel.org>; Fri, 25 Dec 2026 01:06:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1798189594; x=1798794394; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=CRsQGrOIW08Ux4pbLwuMcbT7Hd8+VD1j9vmi/SmGzco=;
        b=RsY3PvYbE37UjxQPQ4pENAj8YCyLLfWyacW6Ktw2YoLBFu1IcRn66OgBlLDrZX+STy
         +5ccuLqlxaJBGkk+bHWnwnaKfmFkoD5X4ohhaiDUyfQxu7uPZ8FVQ4frFnPNDRZoo9OS
         /Rdlixa+vIIG38+IybwywaLUHc+juuFz3QDYEegWE+JWsBasqD9F9Pb/T2J9PUDg3r0s
         3rSGgUlw0Fgo+Hy/5cUQCC9n+XAi8/uguJ25My1Kzh3PwU0qZ8nZDEWAQl3VefLS7hWT
         otehymDokNx8ZblDJGqienlRnL0GfxhjMUa0/Lp/1kyJWuD2ARhIhl9rHYARb8aqUPuQ
         j0EA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798189594; x=1798794394;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=CRsQGrOIW08Ux4pbLwuMcbT7Hd8+VD1j9vmi/SmGzco=;
        b=tMAHtGfiLxLyZ2hBjfPRX6AwAtpYWnAhLJaBRASH8/BDEJqQUqfqMhRV6K204VuF/K
         /NcJ+cPgGPr9vSoMHj4GY5QKQHuZ4P0A9I28tH11sBoBSnf+x5fhpjPSb0G13KHwbVRo
         WhIuxL1QoLS1SeromtTucElC6v12kVcQyF52eHnNUjK8kxVy3AOPJEUz2wZroKyisPR9
         eZOd3w/pY8Z1zqXeej0w1AUz262otZjNiZ3ByGy387Q+Eabo5fYvx985n3KxBSicLlLy
         Lp+5WEn6tkpovvcbrb55qhJCqSU31VBNqMwCkXKztTKNkIjKYka/52hTEsYdXPAb8r+c
         Gfpg==
X-Forwarded-Encrypted: i=1; AL+hErGVOX5MulJuFImscDSdXLVrLgVDR8/nmiiZAzjz+5qgIeZWbvcXNNlw0TKLQI8Wz438n7lsZEhgk5GQ29em9IszhA==@vger.kernel.org
X-Gm-Message-State: AB4q+uGLlwQOBcuO6vExeOn9Hr3PNIDI4hqCrUNs0WWSZP0S8C03G9wm
	WBHHTX3qYrKrELOR0fb1rjqKbAVp1O3bljVCNVAUUuidEEVtGMviPPvlHsXIfV6xIvkd9QODqs/
	mQ3CzbKsd/h1Rg42lT0yhEgY/KI3DsXZ+ekAliOE7zFxXGbL8SXxt7r+wrFC7znXsm3Vs+ZsEIg
	==
X-Gm-Gg: AZFdTZfZp1vh9C4OlwQCPQJJ6KxlluJI9OgwoWOCgxfycPjvCRB+iLLkdJAyN1Pe1CA
	Foo4DwBLJzr8mmMfPmloqAoYy1AVrfVAyY0NA5ui2+BBj/L6Ao4FvoYJjZcPQ+uNdnBfBu/NwHU
	CEK0bTf0RgoK9n3BWUA1T4cpicl2sl8+vr/xB0n1t70wqOMW9DFmorFQFKMuVckOyQmiozvvQ+r
	R3wpZZPP8WkRudUbfkjbMgqKK4xtXfwF93IpzkLUHv/XOFCp8LJCnlXItKWsquR6uG+GvKCBx4d
	4RBylvy0bSi6YuiKAgwJZTHHSt8hG3PT0dWvdHPZYPiW9lGB7k8vTHFo2I0y5UB0ynMdzFvS7vh
	M3Z/GEpdzzct97VdlhpWyrYZ8J6RW1I/spo/PnCrryYY22Q1bNXe5lwM6lKQurkvxfZgzqVnrOn
	IbR6nHZIoOJoqiAIUbvA75SuTnD8ibBHzOJkM=
X-Received: by 2002:a05:620a:258f:b0:949:94ff:9967 with SMTP id af79cd13be357-9562c000a09mr1902378585a.82.1798189593983;
        Fri, 25 Dec 2026 01:06:33 -0800 (PST)
X-Received: by 2002:a05:620a:258f:b0:949:94ff:9967 with SMTP id af79cd13be357-9562c000a09mr1902373885a.82.1798189593470;
        Fri, 25 Dec 2026 01:06:33 -0800 (PST)
Received: from quoll.NAT.warszawa.vectranet.pl ([2a02:2a40:7e76:200:8f25:f83e:5cd0:769a])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f3312sm526815866b.42.2026.12.25.01.06.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 01:06:31 -0800 (PST)
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
To: Krzysztof Kozlowski <krzk@kernel.org>,
        Peter Griffin <peter.griffin@linaro.org>,
        Alim Akhtar <alim.akhtar@samsung.com>, Rob Herring <robh@kernel.org>,
        Conor Dooley <conor+dt@kernel.org>,
        linux-arm-kernel@lists.infradead.org,
        linux-samsung-soc@vger.kernel.org, devicetree@vger.kernel.org
Cc: linux-kernel@vger.kernel.org,
        Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH] dt-bindings: arm: samsung: Document preferred naming convention for compatibles
Date: Fri, 25 Dec 2026 10:06:25 +0100
Message-ID: <20261225090624.37619-2-krzysztof.kozlowski@oss.qualcomm.com>
X-Mailer: git-send-email 2.53.0
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1857; i=krzysztof.kozlowski@oss.qualcomm.com;
 h=from:subject; bh=fIK9OSXdJH03+X8tHcRDnBbP46Zh0QoHyJu6ytG0j6U=;
 b=owEBbQKS/ZANAwAKAcE3ZuaGi4PXAcsmYgBrLjIQzSkJ9D+GGEl3MW6cuXlf1T9Od7q3rGN9r
 fHstvbF882JAjMEAAEKAB0WIQTd0mIoPREbIztuuKjBN2bmhouD1wUCay4yEAAKCRDBN2bmhouD
 172RD/97r+L7harejH+gzy+NBZ6SP8+EzjZ9cOir7JoSNUfIf7KpH8VMwoKI8X6HhNnIl6GAOjp
 YI1PPz8on7xPLB7xDMHVv6AnErFlxjVxZns1uxd7xah36TCCy2p4suF6PfTnQlrNlIxOSwF6WiK
 CFrpE7S4ncGcQ4p6Qq60/HDBlIFTHeI2CC7r3m1GhlMw1aKsxS7v4yf7hxme+MoM1hCCztvhAnp
 CpqC3FJBMeY3bEwmmVVR3W1+TLqoVUpZM7H/IwnZbhWpi2Fbjh1bnKmSo+cTyqFCRUBkZZT7MB+
 7KZ3mRwCgW1fWgfoO2wfpalOF31m+bhjxfhvHF31EoXe6nXT1kKLibcpdnV4h2SW79lSAfPMez8
 TYPYci9JAb51k3EbRL/TDNsgqnYzkuXmnve9ZHKWBzHuCIyjhBsnCnFGOE8CpY+tsiZXxCpQYUY
 a9FWJA7iEZbmV6Xnw0iIZHMo/qo2Lk1SgmWE4Q5GhcPhSIgzKCbLewWUoowJ1Uv+zrqZQchh3WO
 sunyT/4gaHqzRlKUP0HbhIDBwpj7yYT0TekgYc0VbHpDY8fOa+jbGrCGaGX9YRaGuSR16/SNnAz
 Oa+hmzbIi/iY0fovsIR8rxX1FXp1bpyUAs6pz9jVMRCoTq3ZtGnp4as/Xi4WRN4X8oVm9FcO2qY uV161HwaNAGT47A==
X-Developer-Key: i=krzysztof.kozlowski@oss.qualcomm.com; a=openpgp; fpr=9BD07E0E0C51F8D59677B7541B93437D3B41629B
Content-Transfer-Encoding: 8bit
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjI1MDAzNiBTYWx0ZWRfX4KUMvK/doW4c
 ZKcr1jaZR+JLjKijE8mMMgiEAzcRdEhk5/QsD1UsElVLoCNdi8qIM8hSJ9sXSwqlPda0ElZmFtl
 gBaknWyh0gp8IKDRTFdX4mUO0oJyVN4=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjI1MDAzNiBTYWx0ZWRfXzaTBV699ZxFP
 PJB3MVd5bmCL2OUGtIh6eGHjOoPrTeUnwmrSX2TMii3TOWYR9/olz5y9ZNDvgG4JaquqK2XtuFF
 hOk8WFWi54YbeTGn2qPUqHQ1n9VDXV4fPUWlM4Kvf26a5sLTMU/rpBZT4P4GwqBspW3S2B5wIwI
 82QAj+KcLLdytQNlHA2VdSjZYJvAH2P2Y4iRqwNbR2Jq/1hmr0BKMaKj3bl7iUci7BS46xxBDI2
 HEBDuWxrGiuXkqZQwEm23ph7kh1CmjluwAK32h/WvthhZbY6FVyeU8DVTLWwGyIPRDt8VmZ2kUO
 +nrVPnSUWHAG+52lKPytzaZQK/knQoEQwlSXmLCHWkw66rQl+FojvT9UpHY1LLzJSD33lOMBxVH
 h8a4wqC5VSOCtSOjW1ykp+2kC5cxdEyfVb/K2hyl3LQgOhzy+oT1qp2t/JGTnMP8bo0vcsgbpwO
 kFps+gBs6cG9HymKvnQ==
X-Proofpoint-ORIG-GUID: Si4hLW7tT3GA_7OQ2AVBGwWtg_5To3GI
X-Authority-Analysis: v=2.4 cv=Ho3jiETS c=1 sm=1 tr=0 ts=6b2e321a cx=c_pps
 a=qKBjSQ1v91RyAK45QCPf5w==:117 a=xqWC_Br6kY4A:10 a=pUM-KoujPXoA:10
 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22
 a=yx91gb_oNiZeI1HMLzn7:22 a=VwQbUJbxAAAA:8 a=pGLkceISAAAA:8 a=EUspDBNiAAAA:8
 a=eXzIMewI1v87hcfJOacA:9 a=NFOGd7dJGGMPyQGDc5-O:22
X-Proofpoint-GUID: Si4hLW7tT3GA_7OQ2AVBGwWtg_5To3GI
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-25_03,2026-12-23_01,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 phishscore=0 priorityscore=1501 bulkscore=0 suspectscore=0 adultscore=0
 impostorscore=0 lowpriorityscore=0 clxscore=1015 spamscore=0 malwarescore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612250036

Samsung changed naming of Exynos chips around 2020 and SoCs released after
that have marketing name which does not match product ID register in
ChipID.  A few chipsets were accepted with such marketing name for the
compatible (e.g. Exynos850 reporting S5E3830), however preference for
new devices being upstreamed is to use compatible derived from the
product ID.

Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>

---

We had different opinions and different choices recently. See also
discussion at:
https://lore.kernel.org/all/CADrjBPp+fyNoPdix6=Wp4cDCRFq2Mui8NS6WENejcHn+H1M-jA@mail.gmail.com/

Latest accepted SoC was by product ID name Exynos8855 (marketing:
Exynos1580), so shall we continue this?

Currently upstreamed is:
https://lore.kernel.org/all/179818892435.33409.7695376578219695679.b4-reply@b4/
---
 .../devicetree/bindings/arm/samsung/samsung-boards.yaml    | 7 +++++++
 1 file changed, 7 insertions(+)

diff --git a/Documentation/devicetree/bindings/arm/samsung/samsung-boards.yaml b/Documentation/devicetree/bindings/arm/samsung/samsung-boards.yaml
index 40ccfa7fa0ba..0273e6156f0e 100644
--- a/Documentation/devicetree/bindings/arm/samsung/samsung-boards.yaml
+++ b/Documentation/devicetree/bindings/arm/samsung/samsung-boards.yaml
@@ -9,6 +9,13 @@ title: Samsung Exynos and S5P SoC based boards
 maintainers:
   - Krzysztof Kozlowski <krzk@kernel.org>
 
+description:
+  Samsung changed naming of Exynos chips around 2020 and SoCs released after
+  that have marketing name which does not match product ID register in ChipID.
+  A few chipsets were accepted with such marketing name for the compatible,
+  however preference for new devices being upstreamed is to use compatible
+  derived from the product ID.
+
 properties:
   $nodename:
     const: '/'
-- 
2.53.0


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.168.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797952715;
	b=aQsJS9Et7PdmRuXL3ZvK6TxdTPuPg6Fmq12Rb6Tsh13MmxIN5QY5oWmf1gTwxSNn6SEI
	 946NnrGmadykXVujDzoEl4qvTKB4uOttH9uZk27BomX1RR/2ydIf3Sq5aaM1fW08+oZFP
	 wcRYjUOed3V7VbZBWcCpGA0E1CFS77C01KR53h8vVRWGBB5VJVonMvbVs7VC/YjTGIymi
	 Gjo0ZJe4zJjWgGOglyK4WHywHdQagxZfcl0KqRQuTNHaYCULbLI/oTubD9A1Ab+vY5oFH
	 iIOkbteARPyqMj+jxiDA2cldxdDJs2r8gAXwirEHxLgpUsjLmF6Cs/79VQ6pgUhFeJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797952715;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:Message-Id:References:
	 In-Reply-To:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-ORIG-GUID:X-Authority-Analysis:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=FmTrV4xEzweE+Si/rkRoXiuXCbVNTKqMr/7euQHvtW8=;
	b=UDrpivht70wPHrMD3Ye/Xjf+3ItUXbbm0HqFSrJag3Vf1Rps/j29PVIwKQ0UWx3i9N9a
	 yMDzAi48nznoEtOO4cps7X9iGCN8x0sCzb/BQHzgDog4uuD64tD9WvcBWlWv9ahfs6UyY
	 yApBckdm6hsZynVLZwB69JwBFms+dLmNrb36cPY8paD/UnBV271QJERzbVZhAxyLUaTpS
	 AEEHqwN7ilI+oTwsPWRvNu5IeOHni3+uM2TexJAhZYw87K+F947o+eyKr9XS3ZkvwtnC7
	 bd8gdPx5H86pKMzTYuaZiiNFRQ2dfV1MYwTharcEVliR4WOcHwSfKOBd6vS2BW7x8UQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oiBeSTqn;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Uc648VLG;
	arc=none smtp.remote-ip=205.220.168.131
Received: from mx0a-0031df01.pphosted.com (mx0a-0031df01.pphosted.com [205.220.168.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33CD3606A33A
	for <linux-samsung-soc@vger.kernel.org>; Tue, 22 Dec 2026 15:18:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33CD3606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=oiBeSTqn;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=Uc648VLG
Received: from pps.filterd (m0279865.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMELMEs2350546
	for <linux-samsung-soc@vger.kernel.org>; Tue, 22 Dec 2026 15:18:34 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	FmTrV4xEzweE+Si/rkRoXiuXCbVNTKqMr/7euQHvtW8=; b=oiBeSTqnCxrtYfx1
	CDodHeCLBaUR1zM8APgx5n1TDeWdKcxISAjcI5VOpJLYmRf6zkDcfxietbjkBpAU
	yiRTcecm54H8b7bF3H+91kCUkk7qAGvDNj34VEXqhCbx6IXYhA+3IwQFlN70sjSG
	Fhl0IPjhMx/NsI5YjRsJVZZ08o9uLco/BozmhU72xmINfAPl/lPND0ECqSxepyPK
	/MYCiBzH4raQ5lY5VMHeCGM4it49aXyaoRIKHCjtteacRUw1wMKVWRNcrxcNZ8v0
	zOnQM9Flh2mqcv9eZtnc9/WcOsNnm5cPIrXsFiOJxM2IeUjC5mpyERmcXuF9L6rh
	eiEXnQ==
Received: from mail-vk1-f198.google.com (mail-vk1-f198.google.com [209.85.221.198])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqbtnkafp-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-samsung-soc@vger.kernel.org>; Tue, 22 Dec 2026 15:18:34 +0000 (GMT)
Received: by mail-vk1-f198.google.com with SMTP id 71dfb90a1353d-5f1ce9a52b6so695083e0c.1
        for <linux-samsung-soc@vger.kernel.org>; Tue, 22 Dec 2026 07:18:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797952713; x=1798557513; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=FmTrV4xEzweE+Si/rkRoXiuXCbVNTKqMr/7euQHvtW8=;
        b=Uc648VLGkJJ3Q/rRwgeiW7HZ163wfA928HRj/vlk1PgoJKS+jcUtMI1C7oxhm+wUex
         ZfKfmtvW/JdYwNjQSsFi1+eiiF0BwumOaW+LcvVp0nltZt+tJKhkq3sfvHE4HWfqG8TN
         Vk4KzGKZn66cHsHbV5FJX9go8OTvPGx85ln1arpqwDJ2RjQF67joz4D/wBb6lkmdEeNs
         HMGAh33kxnM+BKpTEDMj+2d0LB04KINopxHkMV0/9p3LfEYGBOn4cghs5Qwox8EBPjxi
         slnuiskXLHjlJahIHNTLn3AMMKR/XoJ2A0HXVBlYgUYG8SSBxRnUvRyYspIOIcecoSaQ
         Am/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797952713; x=1798557513;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FmTrV4xEzweE+Si/rkRoXiuXCbVNTKqMr/7euQHvtW8=;
        b=gFc7rkUDuUQb+QRj+txtx8kYQWhxNRSbughDwp+vLliJB4k2JomsqWIUzMQ5ecbYvV
         BRHI6NYHtBkJXbDCEXoA/iLGuVF98wPvUM510pcDtC/iRumJQd4kthlhmFklXyu8MVz4
         LMWdnlvfSnXaJh4sXhXbArOXEHsrZb1CHbuy+laZzOHRxkCH+ty61Lhwl5dRZ4dYMuca
         Nvuxt9TBcIB/dSfpGoMCNFaSQUivF4V9DZ6Ed2MzQXA6eV4/YJ7JflvBTWJoymyctCSu
         4BsriXGgXRWMleQenjalgDsHqBQSiqjrykibbMWGq95Wjt1knz2T6Sjh2Nqhs26yaRpZ
         QR2w==
X-Gm-Message-State: AB4q+uFY6xDZAyy9hw1m9iEZyZq420RTES0CA0kdfpofwGzPEtzqveO9
	uE7IIzhfsyrQH8jhbCXHcl2Ooox7abxHjBqfowWFjFhAQX8B5K7vPISo1Hn+f+Ds+c2k9RVVnAi
	J9Qh4tWjUxUEyFQat20L9XZDxM99xkHrPWJjFZ6v5vsG50q14362om5pfHQAi2TjRDiUDYYZgKQ
	==
X-Gm-Gg: AZFdTZcI7jXVInrZ2YazecsL3/qgR/zMns4r4M8CRULa+2D2iyOSXW3HOHw8Q34Uiwp
	kutoJX02rlnHLrbbI0NAcz/4oEjIaoCytzoXhgN5cFCzEbiZH29c/Hod/MpevupWn/vKDmRddUC
	lt7sIgqYZksXDUoBVFO4p7hwYRhMtkWil7EWIIs2qqZZZ8gzF1bmpyYqWwYrPc+lVbqU+4JpPd9
	q+Xx3VxNCXpw49xvtIqkdWquxEW17Wl+7Y6iPHY6XEQ5Ynoq173WTJzVP0ZiOTpzYRrA2ITmmYi
	3JuNYXVUYq/DT5LM1Gd5n4enJfZTE9MASeuIe5W0K4YS0YtXxa/JbPI0gpHJ/rXdDb6vNHbF67n
	gLZq1YEDIZjG+FICs3Kxb3X8Sd6g4Ei+2J1oG/rHbrim+g6hrKwRvdO4IKlwABlv0tI/PE5rUuw
	CLVodFaA==
X-Received: by 2002:a05:6122:d95:b0:5f0:4e69:57ef with SMTP id 71dfb90a1353d-5f1f4bc434cmr841917e0c.8.1797952713330;
        Tue, 22 Dec 2026 07:18:33 -0800 (PST)
X-Received: by 2002:a05:6122:d95:b0:5f0:4e69:57ef with SMTP id 71dfb90a1353d-5f1f4bc434cmr841879e0c.8.1797952712847;
        Tue, 22 Dec 2026 07:18:32 -0800 (PST)
Received: from localhost ([2a02:2a40:7e76:200:69a0:6ab2:3809:175f])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5cb184sm251412566b.29.2026.12.22.07.18.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:18:25 -0800 (PST)
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Date: Tue, 22 Dec 2026 16:18:17 +0100
Subject: [PATCH v2 5/5] dt-bindings: clock: exynos850: Remove unused
 DPU_NR_CLK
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
Message-Id: <20261222-clk-samsung-nr-clks-v2-5-331151a43e79@oss.qualcomm.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=939;
 i=krzysztof.kozlowski@oss.qualcomm.com; h=from:subject:message-id;
 bh=ZbH/cpqYdLFdGFKn79eADaXb2zei03YkCC0/y/vHQss=;
 b=owEBbQKS/ZANAwAKAcE3ZuaGi4PXAcsmYgBrKpS/9QFoZQYprO+0TTD7a774BlKalOzRVXq5w
 SyDIk0WKMiJAjMEAAEKAB0WIQTd0mIoPREbIztuuKjBN2bmhouD1wUCayqUvwAKCRDBN2bmhouD
 1wKCEACIH5vKAMeUCVSmCgxFcQilPImSaY52gur5wYm0LfR+plfTc+FpRP+pLFFV4QbVgKoliby
 LbudaOKwucy8yJB/0BCD7MDLrl2wuCy6bUzSYaHlJ4mkb9RR1uMtAgfL7NFxYFuaddM2D7MAgyL
 DKqxJWJa5CRxRmC/t3dD3wtRWqoa3nabOzapBCJpu4g95JY/Frnpvie2B5m8w0peN8d6vh1ZT9N
 a2KBpCOZVHcyCNnGUYIhMmI9OoFvG98ntBmLFG2/eEnhUQjjteq4B8coNKY4gmgLv9ahEtleZPY
 hWQM3jfTGPJpvtj+ucljj7tiToJHWNkotKNojcZwmDhqSpOskrQITizBX2PZ1+kawD4XCPI51Z9
 sJwx+5gOZoGzrjpBNLNFvgfbGY0pgg2ll5+YkMnBrVivXQSqrzrAZ5QBwtCw2XOvdCdhhYlz8g8
 yx/HNs5aZOGt37ehs4kb8onmKXVUy7HPx8JTZwYvIxHwi/toLk3n7Qf2HKghKUS0koPUywgLvHC
 ACT7wV4iW4368CB4igBkFyWxfltVE9hnWSAjpeeSjrhv+3ydGkHvNgKpIyExGpRqrhY7DQo2m+c
 aVp/i24K7RfXPtP4kzRtSd94+Uw7WL5hiSXpbwSA8sn3TtcdIQBcknWMktyWoQD+YkygnFkKwmk
 PAlxbjHUO47gHEw==
X-Developer-Key: i=krzysztof.kozlowski@oss.qualcomm.com; a=openpgp;
 fpr=9BD07E0E0C51F8D59677B7541B93437D3B41629B
X-Proofpoint-ORIG-GUID: iA1WMjyvWyEY_hVONQPxfMC1rVWg51uG
X-Authority-Analysis: v=2.4 cv=UNxIjyfy c=1 sm=1 tr=0 ts=6b2a94ca cx=c_pps
 a=1Os3MKEOqt8YzSjcPV0cFA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=Um2Pa8k9VHT-vaBCBUpS:22 a=hD80L64hAAAA:8
 a=EUspDBNiAAAA:8 a=lkzR6bQTH2s1-7fzx6QA:9 a=QEXdDO2ut3YA:10
 a=hhpmQAJR8DioWGSBphRh:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA0NCBTYWx0ZWRfX1/wBtjg1Fkvc
 mKOHDet04RUw9zn8k2Z4xnPJJYwqMexdWxUm8KesvROFct7ykuIermYM/pU7P8rsLHTrcbeQ4ap
 NlBHOCKqX9saS6y1YwYWfvwbQDIkk5k=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA0NCBTYWx0ZWRfX/acZ28qFZmO4
 nL6bX7fwLjBw8zwGyq+r4QZw+KmUADS+FQQ9xSPvVOrByb7V4sM+qS9U/Co2gu+BlKvIoWnZLpA
 aarzT++C59leoPmUphcR7yrot4tVGu6rhbjaO2w5VXmek2/Q7hH0NXQxZk/RYXdBC7jtOpHrpIp
 yJo44PCK1Y+b0o0yZKueeN7plhEfNzwln0nB9RMTeaAqTk9vslzorSRQKzlqWbfvUa4XgxJSQOg
 b4EotwlvPbaNnNYixNLTWtBKE/+G2ayXGMc23/8zH48btc6b2iYLaIKypa6XWbFxPwZiDi6P02W
 snXL38r7mnHP+5KdQDyObWkxB3oLs+Cq4CaDwL1shoo3toFdA3epY0EMjFJcLKzyD0h+78vQIYB
 ZAoAYExD+kFuvawlyJ7KTk3epUxAzA7uz2LPSOu1R+zpS29RJuUDwdE5I+fc/MNHErYWaNCmTko
 ohNdMDwRRUMjRj9Z5ZQ==
X-Proofpoint-GUID: iA1WMjyvWyEY_hVONQPxfMC1rVWg51uG
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 lowpriorityscore=0 adultscore=0 priorityscore=1501 suspectscore=0
 impostorscore=0 bulkscore=0 spamscore=0 malwarescore=0 clxscore=1015
 phishscore=0 classifier=typeunknown authscore=0 authtc= authcc=
 route=outbound adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220044

Number of clocks of Exynos850 clock controller was moved from the
bindings to driver code in commit 56d62cd46dee ("clk: samsung:
exynos850: do not define number of clocks in bindings"), but one define
DPU_NR_CLK was left alone.  It is not used anywhere and not needed at
all.

Reviewed-by: Alim Akhtar <alim.akhtar@samsung.com>
Signed-off-by: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
---
 include/dt-bindings/clock/exynos850.h | 1 -
 1 file changed, 1 deletion(-)

diff --git a/include/dt-bindings/clock/exynos850.h b/include/dt-bindings/clock/exynos850.h
index 95285589615a..22b054e7307d 100644
--- a/include/dt-bindings/clock/exynos850.h
+++ b/include/dt-bindings/clock/exynos850.h
@@ -390,6 +390,5 @@
 #define CLK_GOUT_DPU_PPMU_PCLK		8
 #define CLK_GOUT_DPU_SMMU_CLK		9
 #define CLK_GOUT_DPU_SYSREG_PCLK	10
-#define DPU_NR_CLK			11
 
 #endif /* _DT_BINDINGS_CLOCK_EXYNOS_850_H */

-- 
2.53.0


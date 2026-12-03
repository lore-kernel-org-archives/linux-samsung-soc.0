Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=203.254.224.34
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796310762;
	b=BIacm9oYYaaPxN1MpemVF3/a96PzE/1cnECJoMuIrP8ZeFsghBoYFMJnsfgFQJKmsw7j
	 0oFf7Sqr0Xvf0rybgGM4qumCMaIggKs8wwjd9GYc4c311o9UaKH2tdmRsl7B/vBcskQpc
	 MpOHQOAUi2ggoZCPjjc2b6qmi6iwZfhZThijrNmSrhE1DOdhNjoYkPt/27PN+/XJbQSdJ
	 v+M8dniplYxEvA3TAtVU8hA3bm2YFtZFtnX60tMfS4UMmKdmaqNq/EV0YJWVpo4PgSbpf
	 zbhGT2XmzG98ditLXt0fGDZ4MvEp56x5wnxQUVzAaJPEaAGL0mlvdocvB21RwbCpq8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796310762;
	h=DMARC-Filter:Received:DKIM-Filter:DKIM-Signature:Received:Received:
	 Received:Received:From:To:Cc:Subject:Date:Message-Id:X-Mailer:
	 In-Reply-To:MIME-Version:Content-Transfer-Encoding:X-CMS-MailID:
	 X-Msg-Generator:Content-Type:X-Sendblock-Type:CMS-TYPE:X-CPGSPASS:
	 cpgsPolicy:X-CFilter-Loop:X-CMS-RootMailID:References;
	bh=38EFXnLAwrqqnveGFF3hYFfJkLLpfxdKSJcAQOzUTIE=;
	b=JKcmN+gsTlKekBRZuLjyqTeAJv/pfIPSzZaGSqKXMAGrm0YlDu7SzejkEBlG1chv9kxG
	 TM9meEEqbBRayS5cLnKztfGiBh7mQAcMFOxO/xKTbbkk8vcDVSCioq+0p7Esnpmqa3ghl
	 yLazBmg47kEKvr9/ZVBA8j7JrJ8aBNB71KNqt5KBEXRfUCUvkSqrb4myVxf7wj7wqhTbH
	 cI1OMK+B99ROxQiyJ+vgRE3oPiws3dVQYrVtg/RrAIWJDn5830obntM5ZHfjUuB/BWpoX
	 2oDdsxB7lLO91jFfXRKcQYTDrSsP+PlPPdT0d2jZBuiO4DuCdXo20JDm3tqVL3GOXJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=samsung.com;
	spf=pass smtp.mailfrom=samsung.com;
	dkim=pass header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=OmWrIGXh;
	arc=none smtp.remote-ip=203.254.224.34
Received: from mailout4.samsung.com (mailout4.samsung.com [203.254.224.34])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 502D8606A33C
	for <linux-samsung-soc@vger.kernel.org>; Thu,  3 Dec 2026 15:12:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 502D8606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=samsung.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=samsung.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=samsung.com header.i=@samsung.com header.a=rsa-sha256 header.s=mail20170921 header.b=OmWrIGXh
Received: from epcas5p4.samsung.com (unknown [182.195.41.42])
	by mailout4.samsung.com (KnoxPortal) with ESMTP id 20261203151239epoutp049425a7af5a6d6e0227110870c769518d~txx5hmXWD3242832428epoutp04Y
	for <linux-samsung-soc@vger.kernel.org>; Thu,  3 Dec 2026 15:12:39 +0000 (GMT)
DKIM-Filter: OpenDKIM Filter v2.11.0 mailout4.samsung.com 20261203151239epoutp049425a7af5a6d6e0227110870c769518d~txx5hmXWD3242832428epoutp04Y
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=samsung.com;
	s=mail20170921; t=1796310759;
	bh=38EFXnLAwrqqnveGFF3hYFfJkLLpfxdKSJcAQOzUTIE=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=OmWrIGXhp3w/febPrI8uCU+sjlSWi2bXcAYL3QVh29twG+VlCJ/MtAj5s2JuI+8l+
	 kVSc7d7QxK76GkLqVSjZW4/kytEVKg7PoeWF79xYALs9/nQAESOMA1qAL9hrIt5tqS
	 cUGHvNOUjH2bzDzN3e7TI3OplagxcinXeyEAk5iw=
Received: from epsnrtp03.localdomain (unknown [182.195.42.155]) by
	epcas5p1.samsung.com (KnoxPortal) with ESMTPS id
	20261203151238epcas5p14d9f46ff098451430fb12c3679ef8b0e~txx4dVY682111321113epcas5p1o;
	Thu,  3 Dec 2026 15:12:38 +0000 (GMT)
Received: from epcas5p3.samsung.com (unknown [182.195.38.93]) by
	epsnrtp03.localdomain (Postfix) with ESMTP id 4jgJ5d49fhz3hhT3; Thu,  3 Dec
	2026 15:12:37 +0000 (GMT)
Received: from epsmtip1.samsung.com (unknown [182.195.34.30]) by
	epcas5p4.samsung.com (KnoxPortal) with ESMTPA id
	20261203145344epcas5p4fb7c062128062bc1c74ac2db5f095878~txhYsfk9D0839008390epcas5p4F;
	Thu,  3 Dec 2026 14:53:44 +0000 (GMT)
Received: from bose.samsungds.net (unknown [107.108.83.9]) by
	epsmtip1.samsung.com (KnoxPortal) with ESMTPA id
	20261203145342epsmtip1597966a83d74dcf1457d8d688c4fefd9~txhWSbPMj3228032280epsmtip17;
	Thu,  3 Dec 2026 14:53:42 +0000 (GMT)
From: Raghav Sharma <raghav.s@samsung.com>
To: krzk@kernel.org, s.nawrocki@samsung.com, cw00.choi@samsung.com,
	peter.griffin@linaro.org, alim.akhtar@samsung.com, sboyd@kernel.org,
	bmasney+clk@redhat.com, jbrunet+clk@baylibre.com, robh@kernel.org,
	conor+dt@kernel.org, raghav.s@samsung.com
Cc: linux-samsung-soc@vger.kernel.org, linux-clk@vger.kernel.org,
	devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org,
	linux-kernel@vger.kernel.org, is.gandhi@samsung.com, ts.amit@samsung.com,
	pokala.reddy@samsung.com
Subject: [PATCH v4 12/14] arm64: dts: exynos8855: add cmu_peris clock DT
 nodes
Date: Thu,  3 Dec 2026 20:40:44 +0530
Message-Id: <20261203151046.1562399-13-raghav.s@samsung.com>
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
X-CMS-MailID: 20261203145344epcas5p4fb7c062128062bc1c74ac2db5f095878
X-Msg-Generator: CA
Content-Type: text/plain; charset="utf-8"
X-Sendblock-Type: REQ_APPROVE
CMS-TYPE: 105P
X-CPGSPASS: Y
cpgsPolicy: CPGSC10-543,Y
X-CFilter-Loop: Reflected
X-CMS-RootMailID: 20261203145344epcas5p4fb7c062128062bc1c74ac2db5f095878
References: <20261203151046.1562399-1-raghav.s@samsung.com>
	<CGME20261203145344epcas5p4fb7c062128062bc1c74ac2db5f095878@epcas5p4.samsung.com>

Add required dt node for cmu_peris block. Also add sysreg_peris node.
sysreg_peris contains DRCG SFRs bits which are used in clock driver.

Reviewed-by: Peter Griffin <peter.griffin@linaro.org>
Signed-off-by: Alim Akhtar <alim.akhtar@samsung.com>
Signed-off-by: Raghav Sharma <raghav.s@samsung.com>
---
 arch/arm64/boot/dts/exynos/exynos8855.dtsi | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/arch/arm64/boot/dts/exynos/exynos8855.dtsi b/arch/arm64/boot/dts/exynos/exynos8855.dtsi
index a8c3ae72a2fb..c2617cd5d51c 100644
--- a/arch/arm64/boot/dts/exynos/exynos8855.dtsi
+++ b/arch/arm64/boot/dts/exynos/exynos8855.dtsi
@@ -146,6 +146,27 @@ soc: soc@0 {
 		#size-cells = <1>;
 		ranges = <0x0 0x0 0x0 0x20000000>;
 
+		sysreg_peris: syscon@10020000 {
+			compatible = "samsung,exynos8855-peris-sysreg",
+				      "syscon";
+			reg = <0x10020000 0x10000>;
+			clocks = <&cmu_peris CLK_GOUT_PERIS_SYSREG_PERIS_PCLK>;
+		};
+
+		cmu_peris: clock-controller@10030000 {
+			compatible = "samsung,exynos8855-cmu-peris";
+			reg = <0x10030000 0x10000>;
+			#clock-cells = <1>;
+
+			clocks = <&oscclk>,
+				 <&cmu_top CLKCMU_DOUT_PERIS_GIC>,
+				 <&cmu_top CLKCMU_DOUT_PERIS_NOC>;
+			clock-names = "oscclk",
+				      "gic",
+				      "bus";
+			samsung,sysreg = <&sysreg_peris>;
+		};
+
 		gic: interrupt-controller@10200000 {
 			compatible = "arm,gic-v3";
 			#interrupt-cells = <3>;
-- 
2.34.1


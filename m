Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797952710;
	b=zFb7SWFZMeXuU/a7/bMEBlXFMaQbeMzLO5vo6z8KtW5FxfBZcbABsEgp7jOxzB6VPxFn
	 0l7tAoSnwWlf4jCZ15oGzZ1sJPWKZtAwvkRcl54lUgkDoBMpl6RqfSR9cVFm3jhiWGoRf
	 65on44nrOv3jPaDy1R4en/5BNoolGOD1lBHbQyELZc7Td8FRy1K8jo8z0y0bAqxXnlmbt
	 JJbRB/kRTBVm9UBdszQ04s2LHabEgHC0kMXt7PpKpdioQTS/54JSj1J+FivrzDxnUSI2A
	 8TjYIjDAlu8s6AZKyDtrJXay/LULARGzGxgIt5NzQn8wOGqCq7NLE0+iVE1mAFLn9yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797952710;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Gm-Message-State:X-Gm-Gg:
	 X-Received:X-Received:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Proofpoint-GUID:X-Proofpoint-ORIG-GUID:X-Proofpoint-Spam-Info:
	 X-Proofpoint-Spam-Details-Enc:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=tlbx0QDICTEEDFn5R5OlFxJhk694kaFxFZZ/4GbO1h0=;
	b=SPvHVPQFwfefSDfr4oir1pf/BeHgqGKr/ZTGiJYpreLUU0MrPdRF3CqE1xZCKTeW/OQF
	 uJvau1QYFv8l8rZqfAedA8ZknDCrqfltzS5vGvKu9h0PJJcJIkRMg3idNoCqr06npPNxN
	 yQybsnN9HHkZnCl/g/zUN1NDEAwSf6G1LeyPruCO7iKLZSzDRoL/fcw+N7Fzam3CP+VvL
	 G48DM1W1WSHqmq1bzmxs5Br/OhehuJ8oz9EfQbUxSXPAzI4yRkx4GkSTkrq+4kZl86oAr
	 S+SLcMCNsR7Amxlw89rMYbdpobb0BWrupA3P8OFkh+bcmnEwNuoQT4B0oCFMeeTEhLg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fAhrUgKA;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=irTMknDT;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FCE6606A33A
	for <linux-samsung-soc@vger.kernel.org>; Tue, 22 Dec 2026 15:18:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FCE6606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=fAhrUgKA;
	dkim=pass (2048-bit key) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=irTMknDT
Received: from pps.filterd (m0279871.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6BMF6Ue43584712
	for <linux-samsung-soc@vger.kernel.org>; Tue, 22 Dec 2026 15:18:28 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:message-id
	:mime-version:subject:to; s=qcppdkim1; bh=tlbx0QDICTEEDFn5R5OlFx
	Jhk694kaFxFZZ/4GbO1h0=; b=fAhrUgKAUJjuMwEEZw0nkP8/1oBIdzGVY3WBhO
	tyHRpP+eW5ljx7yNQhWzTP1L5ZhPI/q0de0vnFexxtIb8P0Owjs2UapuuEPfHGBr
	e0rclGz86KJz5Vfendrlecxp2uKQdKU7rhu458SvvLt0YTIwXhCgFRzAaGZUMV1z
	f4iqnrncfAJ6REDwZLQHyHUbCiJ/IppeTAt5suBNkjtXIhuO8vS48NI3WzBi2MBM
	97QSM6mwjhb+Nwm2vSkVbXwI84fmj1Sq9c7vyrLUWeTC0gOPwf1nhWgoLs4zNphd
	QkLpxxmk1Qa3te35Wh4eXi+Fq2MBYdrl5FLtMPpmkq226vbg==
Received: from mail-qk1-f200.google.com (mail-qk1-f200.google.com [209.85.222.200])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jqujb01j2-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <linux-samsung-soc@vger.kernel.org>; Tue, 22 Dec 2026 15:18:27 +0000 (GMT)
Received: by mail-qk1-f200.google.com with SMTP id af79cd13be357-95446817e16so172425085a.0
        for <linux-samsung-soc@vger.kernel.org>; Tue, 22 Dec 2026 07:18:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1797952707; x=1798557507; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=tlbx0QDICTEEDFn5R5OlFxJhk694kaFxFZZ/4GbO1h0=;
        b=irTMknDT0BNzzDk2TadLp8/CYOwaKdWLZZiVMVXMJxtbt3yLkBFV4NjkhPbrNRqfF4
         SdczMBw9UmeqJE1oMV2F8gKTnPrtBjcyhZio1BglfclRJ5IRvnca9yAHqmTIyWVYrd/y
         z9gbYKuEmaaBf321t2gIQVquwggiUMPWe0/2Jo9Kx+xcpRDY6xVyEhz5ZGW4V+5frwKY
         lGZ71/HI/Ka7JpNVi3wgVRsivgVLhijPBLLohNgOdp36A8g0vXJN7j1w874Eu6t/od77
         3ACSNxKrBsAJeU1sU/HwzOoIwj13psrNB6LwPYqDbKZCVLoNvMnys/f8C8ORLR+Lqix9
         NGJw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797952707; x=1798557507;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tlbx0QDICTEEDFn5R5OlFxJhk694kaFxFZZ/4GbO1h0=;
        b=m+/cVjUh/FFM/1X7k5sen5UP6LlLLwJDpMUDKYBsgAaqYZThWpCkeaftYcDR7w43gy
         sc7z7f7LugHgpQA7HGYoWt0AVTRRpFBjH11IeOkNyEf0KKEVDUFrNpANgRLCdCV6qcxx
         9VAYrHKJRDt5EMYj4XUymwA1VoQbdp2U/i+ItDiIwnSYtGwqVevG9L0iTQ9x5HAivps8
         ayeSjoiaEH4BI9hSIx2MW0XAkNv5sBpAZJ5vIm7wj0obNEojBIZmx3ofAGJbC9pEHJWg
         mbC/TYuKro9ehqDkLDFkMxOmONmK17aMF3tEffr8N5Rqn8rMPDKbtzI3YCqAdYWTd5wB
         Y8sQ==
X-Gm-Message-State: AB4q+uHi+92nyBo8j5HyJQVpqI+/itQCxijd+t0gyfC4xO0Zx2O3/b+9
	A2QrPCVHlOEnhY4OFsYtrPh9D4AU/U5qT05sV3xfhGi9m7B9Wjo8mDe3U1pRs2FN7+FF2L83vbO
	9j4hr+LPx6e/5T+o9ZGoHsUjnyU037THNWQ9lyvYrgJaxkuXXP4ZJu2CkIB5sgY3Egn+Tug/KV4
	9CYRbIXA==
X-Gm-Gg: AZFdTZdbd3erHJ26BEm0rIqMTUj9fK1rqoD0mOqIwxK4k1fjMUbayKEh1NOgaBkOfMz
	zebs+RMhetYAIQTyh46y0JmUBb49ki/wzuzILlGv9AdMPsWjTc55oooABe+ArKpCo+qZ5cYM4I6
	LirfLiAvcqgHthSE2oceX84da7oVlTV2WmtUZIHTMtcDeNSwB2VeaiTBzqefKGffNZLQ5oN1Spu
	7R+k2nuaz6nzgfRDs5yR2BntqdItsrKpTbTS8hmL9V4ZwkhYjOPPf69ZegkplK0I0FJaF08tooH
	zvYyWeaN3PfvhWksuUtQ338LXdG42Qa6w6MfGsMNnXdzpWXhBF1GSpC9fqK5QCTUVqumRq4oBqU
	safkbugfvr/VbVb9ba22n1HrTMeX/YrDEyxJxDX7/0npBddVWLuLCxDlxSjcVz3yr+geYZEy5eR
	rKa7lBrg==
X-Received: by 2002:a05:620a:4512:b0:949:a13a:34eb with SMTP id af79cd13be357-9562b3666bbmr397086985a.29.1797952707042;
        Tue, 22 Dec 2026 07:18:27 -0800 (PST)
X-Received: by 2002:a05:620a:4512:b0:949:a13a:34eb with SMTP id af79cd13be357-9562b3666bbmr397080385a.29.1797952706583;
        Tue, 22 Dec 2026 07:18:26 -0800 (PST)
Received: from localhost ([2a02:2a40:7e76:200:69a0:6ab2:3809:175f])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a5f293esm252327266b.33.2026.12.22.07.18.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 07:18:25 -0800 (PST)
From: Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>
Subject: [PATCH v2 0/5] clk: samsung: Number of clocks cleanup
Date: Tue, 22 Dec 2026 16:18:12 +0100
Message-Id: <20261222-clk-samsung-nr-clks-v2-0-331151a43e79@oss.qualcomm.com>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32NwQ6CMBBEf4X07JK2Rg+e/A/DYdsuUIVWu0A0h
 H+3xbuXSV4yM28VTMkTi0u1ikSLZx9DBn2ohO0xdATeZRZa6rPSWoEdHsA48hw6CKkgAxqySrm
 TbtGJvHwmav17f701P+bZ3MlO5ao0es9TTJ9du6jS+29YFEhwiEa2qI4S5TUy168ZBxvHsc4hm
 m3bvrUPqZ7PAAAA
X-Change-ID: 20261221-clk-samsung-nr-clks-abec11d52fad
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=1417;
 i=krzysztof.kozlowski@oss.qualcomm.com; h=from:subject:message-id;
 bh=A3STqU++0ccyPdd1AWCqHIu2kP1b5kJ9tw3Xuc5LGUE=;
 b=owEBbQKS/ZANAwAKAcE3ZuaGi4PXAcsmYgBrKpS5+4D4aRcccpDaBtDkRBvmxnzc7eQRCxEzs
 2qXKKMzWzaJAjMEAAEKAB0WIQTd0mIoPREbIztuuKjBN2bmhouD1wUCayqUuQAKCRDBN2bmhouD
 1/VlD/9ojJ4zvqPa1WOtAgEfx1s16X304PEe2uzLpPBGhBAIduYUM2EjKT6M2VOrTdUsSqDSYRF
 Fr9qXFjmaMh106U7J4hNZHNDPpvm7e/0/3sGdDQV29KzbesTFQFOyC1gt/Cvkczz5JJC+CRl3YI
 fLvu0sr0ktB8vxsT4oI21j6NOA/+srsyDyFSbg00TatK4BaY4hw+cmCj9O4OMHwcchGOM56Sjht
 JvCjP9Wl3ZD2xhAKO0z3jmREnUhJwWiP6E61Os3gqSwuOHCh3b5vcYE+kv6OLWJlanEklpdF8DK
 5XbXnOgYY85FlfaJE6g+JLB/EGVLwdTjKO9KLjAbVSUAWOXGKzl6TbAI4T8Vq8z/NHHK6RNx76V
 rHxc2oPygcZjhF/IAkBZmwdlduzTlbCDZoyTuOj1aY/oY6omIlN+G4JC+VcRGUdz1uxqWIMDCOa
 248x+8nThEDRJmoOKP7skEqk5aOyE556jIqntwao9DvLYcqltBL3H+bK/lrKYugGkUks8tJbHAM
 NScdpBwjcQORWnpQd9pYJ38AJJ66M7BlHOqw6+vCiZw1aGxoOamb8DGj2tJUIXkIlCD2iLgLPPu
 PJJrkw37SILP60cBAewJUVi+A9R+zwWfz7bk7ULhfRvZphTMoxS0UFV8C+f8BKeLX4Uz2i8ytjS
 8ay7Y7XV3RncBEQ==
X-Developer-Key: i=krzysztof.kozlowski@oss.qualcomm.com; a=openpgp;
 fpr=9BD07E0E0C51F8D59677B7541B93437D3B41629B
X-Proofpoint-GUID: xw62Ti9eH_aamfqcJU7ulc6Jm5k278LR
X-Proofpoint-ORIG-GUID: xw62Ti9eH_aamfqcJU7ulc6Jm5k278LR
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjIyMDA0NCBTYWx0ZWRfXyFal1blkxChh
 kxv/KzjkY3Lca7gIfMR/Re0cfgv5ilgdJfgBCoABzpdntPCc1110UNY4/LTUDI2q/7s4UAuCdTk
 htLxpwKdj0infP0qELrLkNUvlLkgzLI=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjIyMDA0NCBTYWx0ZWRfX6lwWnZnf+vwE
 +FsHWqRUyySbOE4gRh8KXeELW7PAFJdKBlf12VEVJp0OQvXGEUQacpipN8e2FMsKXMoYoJrSPcw
 X51S37ry6mRIBPDI4BoDtUPxp0vBb2lLLfLgyEBlcLEtrtF3H/eQ8mkbxGv3wNzzZ8g78ZIUexb
 QkRb5f2UcpINxocq7GIXJr7Nj0Ho/mRKa0pHaRQt3nRMi4uL6k55ZJibugT4Mjh8fBRMNEGGQeM
 Zt1iFBASch9Tc2jh/bcP6edTQqtCX3b8MDXx8/2Qq5yVlGd99lbgjhS5oN+8dThjVqIqhVPnkI3
 CJc9skEGTWtvAeBX0Sq/cNA9YQPU7ybfWbF6McErEBICvY4QLljBUfLFUnWFj1Wq+SN8gMJ9GH/
 GoHxVGSPAq9oPL6K2pVScCD7/gYDtk5meeQtpaz+MQlxkdQDZpsubXvLrw8dQmjFlq8ys16d+4I
 JplbsFpf6rX4rPzhVDw==
X-Authority-Analysis: v=2.4 cv=KKrPn1Fo c=1 sm=1 tr=0 ts=6b2a94c4 cx=c_pps
 a=hnmNkyzTK/kJ09Xio7VxxA==:117 a=xqWC_Br6kY4A:10 a=IkcTkHD0fZMA:10
 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10 a=VkNPw1HP01LnGYTKEx00:22
 a=u7WPNUs3qKkmUXheDGA7:22 a=3WHJM1ZQz_JShphwDgj5:22 a=bC-a23v3AAAA:8
 a=EUspDBNiAAAA:8 a=VwQbUJbxAAAA:8 a=29QTWz7hvof5zbArKk8A:9 a=QEXdDO2ut3YA:10
 a=PEH46H7Ffwr30OY-TuGO:22 a=FO4_E8m0qiDe52t0p3_H:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-22_04,2026-12-22_02,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 priorityscore=1501 clxscore=1015 malwarescore=0 suspectscore=0
 impostorscore=0 adultscore=0 spamscore=0 lowpriorityscore=0 phishscore=0
 bulkscore=0 classifier=typeunknown authscore=0 authtc= authcc= route=outbound
 adjust=0 reason=mlx scancount=1 engine=8.22.0-2612040000
 definitions=main-2612220044

Changes in v2:
- Split bindings clock nr removal patch into two
- Tags
- Link to v1: https://patch.msgid.link/20261221-clk-samsung-nr-clks-v1-0-daab0fa130a0@oss.qualcomm.com

I removed from the bindings all defines for number of clocks, but
apparently not everywhere. Few left-overs.

Best regards,
Krzysztof

---
Krzysztof Kozlowski (5):
      clk: samsung: exynos7: Do not define number of clocks in bindings
      clk: samsung: exynos7870: Do not define number of clocks in bindings
      dt-bindings: clock: samsung,exynos7-clk: Remove define with number of clocks
      dt-bindings: clock: samsung,exynos7870-cmu: Remove define with number of clocks
      dt-bindings: clock: exynos850: Remove unused DPU_NR_CLK

 drivers/clk/samsung/clk-exynos7.c                  | 35 +++++++++++++++-------
 drivers/clk/samsung/clk-exynos7870.c               | 23 +++++++++-----
 include/dt-bindings/clock/exynos7-clk.h            | 12 +-------
 include/dt-bindings/clock/exynos850.h              |  1 -
 include/dt-bindings/clock/samsung,exynos7870-cmu.h |  7 -----
 5 files changed, 41 insertions(+), 37 deletions(-)
---
base-commit: 1c7085b7b1c1af7a491a7c8275f02acb853e4045
base-tree: git://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
change-id: 20261221-clk-samsung-nr-clks-abec11d52fad

Best regards,
--  
Krzysztof Kozlowski <krzysztof.kozlowski@oss.qualcomm.com>


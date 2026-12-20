Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797757539;
	b=2JZEC05CVMoyLwBXWVnojctZ461/cm+sPa6ZWTVCJdlI/TQswkUTKb5ZOFhfp66Ufq+K
	 SLN9aUju4FAPY79ecuQ0IeVzanfGTYHN0ud/qRKLEI6j+/YPy+I3IAm5Qq93adkNCNfVs
	 PuOzL9h8iegWmr3Zaw4sOowJTzeYsVEGypGXsWeeqQYWTRs+kznQW89uytS2WGfhGiSYI
	 V1g+PwYcP3ONCMfufySQ/R9gC4oou6Lv61Lt1uJEUy6X5BwsGHBBlt5iX0u1I15XFVrww
	 zzrFDIh0yuAZaC9qpyIA1QrFECSdgABirst7o7Q3jITi/OSEpWRNH+0s/se623BuSTA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797757539;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=MdKfydRvNqDHRYEbvmyANgErQFppnT6lGxuo7W6SbAA=;
	b=DavAzRahXTT74U5YGZisEge4PODrlYFCIRgNkGnThACMR864NCcd3XQ2eHgTxRvhkh3O
	 EKedP32nyQ6jQCUWhDih9QaA+QSH1WllEMfFBTuLpyTyMNg7OfGhI3dOX/wzvNdL34/gk
	 cTMKx7Vw1MFRT2dGAeit1NqozQjWCG/H9qQRAHdkgI2Lb52pDsrkBpGGhIjY+tyTfW8Fp
	 2TtOikGvNtP8Z+qVtBCCn9UJyQu1Zbuhea3XJgf7D+998flXCF1D1Zhua4w8uy6O9FypG
	 xHGDdcY85m7Yle3tVPlQ273xPibmPukhe/jlGxsN8GvWS8/Na2O1Y7CskQbZohUStbg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lU976JOU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4D973606A31A;
	Sun, 20 Dec 2026 09:05:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lU976JOU
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797757539;
	b=kOPAG8TnaXLUur2lCEqcuiAkqOMHZYQK6qmSFwvJ58m1aIIB1RypCaQs23zL2KKiA6ev
	 bgEoM7wFW1IGIYhJMIIxDVn7pfOeYk0+sVxt76l5gQPM6L3YLJPbL7KBpkjHHNzT4cav5
	 is5i/Tj4nSKCLU/GuwFn2b4SEwa7/aXXhPkb/9yRzCJHHspXqAafYpQaSRkxRXSZrnZfr
	 IBpSlhg+0Yf5Mdq3KHLit5GzMIHVvYAu6/I4MnzY/gPTmcz096lOPAChBk9H7ihAA+6Lb
	 YkKktUn2O5VJLlMotSQpOn+44xKkZhKMS9SvMzcxe0jxkoItPr66UScBFuI5Eqf1OFQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797757539;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=MdKfydRvNqDHRYEbvmyANgErQFppnT6lGxuo7W6SbAA=;
	b=owD7YqM/ONZNWmfv+fl5XmSV3rVlFXmNM/DzwXVrEJkIocLJL0asP/XY+c7tlxjT8oOt
	 Bx1DfRVdjrhajCNC58AJ/5ZoUH/DfJ0BH1GCzI8lDKOBARPau6xggiPW4ed+Gq/FpmyuG
	 pSJElYZkpn0og/TKoUgyvVxcvAWqbHIs4M1a9ioka7XVg+ciD5qtdSaPWPHhCGsM1rUf8
	 p2vRVc1BETYqwrvj8ma5Q84SPOCX1TkQlDXSkRaG0xkCbmC2aleiVg7X8ZukkHyDsVO/W
	 3nyaY4E3cOPx11MvCcHUdExXDhSM9szaSnQVQcT/5d6Kaf0QmOS+O7Hs6Bv79yTJY/A==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 85B9D1F000E8;
	Sun, 20 Dec 2026 09:05:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797757539;
	bh=MdKfydRvNqDHRYEbvmyANgErQFppnT6lGxuo7W6SbAA=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=lU976JOUXbTfzOO7X6JLv+aBBSo8NqxVHHklTzp0CTsSCODujaJFuy62Es912Y7LD
	 sbJZwtoujv2/PnEk22Ktz4TcHe1FhGtA76HyzdwkLNbrTgMj+DqJtC+cCP1UIq1Tws
	 9LUXnbO1EPqdL3g6T1D+Epey/V5AeT7crlZLXozF3IGbtd4jF7f5TanDt0BJpA5xY0
	 3E9HQLjKZI260uY1NqQp4vLSEkAtVcH74ncezvFnQXrKr6yZynDwx0ALiQL9T9+YD1
	 vNK5OhzkV9aaVIG8iWu1DcsLzqEorg3irhDUXWTjFt3EBXyafZ+rnJ2HZdreihYkx6
	 OFYPJRK+j7nkA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 128D055C0B;
	Sun, 20 Dec 2026 09:05:35 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Sun, 20 Dec 2026 09:05:34 +0000
Subject: [PATCH 1/4] dt-bindings: clock: exynos7: Add FSYS0 USB host and
 HSIC IDs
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
Message-Id: <20261220-phy-samsung-usb2-exynos7420-hsic-v1-1-42e5517ef001@gmail.com>
References: <20261220-phy-samsung-usb2-exynos7420-hsic-v1-0-42e5517ef001@gmail.com>
In-Reply-To: <20261220-phy-samsung-usb2-exynos7420-hsic-v1-0-42e5517ef001@gmail.com>
To: robh@kernel.org, jbrunet+clk@baylibre.com, krzk+dt@kernel.org, 
 vkoul@kernel.org, sboyd@kernel.org, s.nawrocki@samsung.com, 
 cw00.choi@samsung.com, conor+dt@kernel.org, bmasney+clk@redhat.com, 
 peter.griffin@linaro.org
Cc: neil.armstrong@linaro.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, m.szyprowski@samsung.com, 
 alim.akhtar@samsung.com, linux-clk@vger.kernel.org, mani@kernel.org, 
 linux-phy@lists.infradead.org, linux-arm-kernel@lists.infradead.org, 
 linux-samsung-soc@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797757533; l=1203;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=CjlfSPiu6+60WrEvQxksy31AztFYMaE5XJ2oRYsc2wM=;
 b=v5y8SQYBFASZVDqxM7rZqkA2YLclIhDCqh1w2CLO2+t2o7JAzfYGLAvK5Uo4itzD7kh+ilf7X
 q4OYLUk4ymCALZ5/YX4/sOEcSFHjYeYkDY91JYcp0+fFIuGqyBMFkZa
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
Reply-To: jiangtianyou189@gmail.com
Content-Transfer-Encoding: 7bit

From: Jiang Tianyou <jiangtianyou189@gmail.com>

Append the HSIC PLL, USB host and bridge gates, both PHY user clocks and
the 48 MHz, 480 MHz and reference outputs. Keep the existing USB3 and
MMC clock indices stable.

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
 include/dt-bindings/clock/exynos7-clk.h | 13 ++++++++++++-
 1 file changed, 12 insertions(+), 1 deletion(-)

diff --git a/include/dt-bindings/clock/exynos7-clk.h b/include/dt-bindings/clock/exynos7-clk.h
index fce33c7..79fddc2 100644
--- a/include/dt-bindings/clock/exynos7-clk.h
+++ b/include/dt-bindings/clock/exynos7-clk.h
@@ -138,7 +138,18 @@
 #define OSCCLK_PHY_CLKOUT_USB30_PHY		8
 #define ACLK_PDMA0			9
 #define ACLK_PDMA1			10
-#define FSYS0_NR_CLK			11
+/* USB 2.0 host and HSIC */
+#define FOUT_HSIC_PLL			11
+#define ACLK_AHB_USBHS			12
+#define ACLK_AHB2AXI_USBHS		13
+#define ACLK_AXIUS_USBHS_FSYS0X		14
+#define ACLK_USBHOST20			15
+#define PHYCLK_USBHOST20_FREECLK_HSIC1_USER	16
+#define PHYCLK_USBHOST20_PHYCLOCK_HSIC1_USER	17
+#define SCLK_USBHOST20_48M		18
+#define SCLK_USBHOST20_HSIC_480M	19
+#define OSCCLK_PHY_CLKOUT_USB20_HSIC_PHY	20
+#define FSYS0_NR_CLK			21
 
 /* FSYS1 */
 #define ACLK_MMC1			1

-- 
2.56.1



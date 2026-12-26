Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798285794;
	b=Ah5SgrDOdvfqzQaTOBDIvuuGIGl7ktkHTKYvnPAdEFvMb3yraozcsXvq/N5LEA8BLhwD
	 c9D8C27dSyJwQXQYcvkT2K4Ep9Hp9xFMFSAaU9S8shQz3VOIo2SZwbjYu53iJzyFCp6fb
	 4101mKcL1W6l6nUeB6QuPPiM2Vty1B9fCDPofon/IWAdO85Gi9duA8hloZembjJthOy/L
	 YWMjcVaHhIMcOxpYsDJmmd+AOWMTdJGqeBWE6nqm+pVZ9BJafnGOh2eUNfvXbEcssa8sl
	 Je4oHo1H5eQEGDkfM/1UHhtbkRaUeiaNx7StgdMKJjv75KmhUu8SdwdtrfyqDjjE4kg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798285794;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=w5oogHSky7n8CMFc+YKaqjIm4asuesaCnPxQEE6m7Bs=;
	b=5OqMZg4SVnqh9tOaoh+5IVxutTPMdIXBBfcj0scsbOJseGts+5OTQtxip2SffPwInzOR
	 pZ+iQYB75ASgZ8WFcyIbs+GZGB0otN0Ia0htlNC3IlKS2kWM2sHBqVtK0v5mqX7uiM2Es
	 ZKCPKSxNiHnQPCgtqqRr59OMWQZ47AD+N+NAPmjpM5tfV47EaIV0WLSgIQd24sh9W667O
	 XvOw8J4f2akrYE5idb6oPSq2oRmIBiGwx1lWl/Keb5HIhiSwtXn7KDIFROo/1mpGGWZb4
	 bbGrGAOuFn1Q0AKpkfXXYavXrE2L81SUCklM7C4kpnorCcRIT0SZ+lWJ0kcyOXOgrCQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hS2DhI46;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2317A606A321;
	Sat, 26 Dec 2026 11:49:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hS2DhI46
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798285794;
	b=nv5IBH1xeTRcs2IaP/DEZPr/34EaiDvjnh/8QLl/utEIrzbw0UdcXC4hoPkXsOEy1HSr
	 krEPGKMuTiJPIWa0UJYJrgNgf5bmSfx4ia+Ys641SIaYmpfYo65QO+UBtl7FWUGRLIbVj
	 TlBJME1l9D3LUSGH/56pfX2J/jigw7+qJ9mz6mXTaC47qc++4W0vPAD6cleRsRGurakHW
	 usbiCmmXZx3+VOFrMWZDZ79xIrqaIT9I3hr3IRyJC5R5VRZyCEEcQ8d0Ovu8RQFy8eZS6
	 jgCcGZNjhmrTQj/rsQSLq1SmsVqUoy/gBKp1xa4o4k0J7LpICEQD/WvqiiJR3zv3QAg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798285794;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=w5oogHSky7n8CMFc+YKaqjIm4asuesaCnPxQEE6m7Bs=;
	b=TJ72iwCrleym6PBWEaj1ImDl+bwi28pH6XwoulskU8976HmTrgrLFR2uvIP5nzVv8HQE
	 o1FuOdFH3jAwe/h2w4g5zgT3WqhIlm0Um4CD6Or8kNtwcn3GFtAYP0AoJVPPQzUsB9w4Y
	 Bf01+HXiIV/8nNwJgzimC6esnr1oNU5hVHHd9R19sKUTBaev185o62nNezMcSlzBA49xC
	 IGVNMakljSFHNvrI4+zk/hE2g6ieSIoD0g6KWflb9NwaEuCKNjvpoAlkxJqVTYZdRkP9z
	 lJRTGliYEY1gvFoQzj8eI7yIfNxwAeLxXweL+OhlEO/zVmdStJmBTg10x1LIUXPhTBg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 2CD661F008B4;
	Sat, 26 Dec 2026 11:49:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798285793;
	bh=w5oogHSky7n8CMFc+YKaqjIm4asuesaCnPxQEE6m7Bs=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=hS2DhI46+e6dN0Pi7Clxxks3NsEucHd0jNUCSuMSZNIBxmK4NFoxntOMa7Zod6d35
	 Z0RxuY/VAPUhNz7AzGmzY0Hr1Cbt66rm1/duzc9iLfsp0520fG5W2DuL4fHcIfySf+
	 F6W33ZVPQ103n/VN/mREaFOQwtGon4k6N9LKwq3S2A2i1DJj5VBWLpAlbWqAz4+6wA
	 OlK7M6Wqxt08/3/F12ZRvB3NAVqsfsn46bYTzyA1HB1UtLvBTKKzv3wgCkLDqwNxj7
	 PuafP5DC9Z+oJebNbS/dPwZRrRMQPCnsbYl9htO75J3CxGVotMz1kC3f3FDJ8Jumqv
	 tgknex62MeGLA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id ACA4E57C90;
	Sat, 26 Dec 2026 11:49:52 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Sat, 26 Dec 2026 11:49:52 +0000
Subject: [PATCH v2 1/2] dt-bindings: mfd: samsung,exynos5433-lpass:
 Describe Exynos7420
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
Message-Id: <20261226-mfd-exynos-lpass-exynos7420-v2-1-88eb74fe39b1@gmail.com>
References: <20261226-mfd-exynos-lpass-exynos7420-v2-0-88eb74fe39b1@gmail.com>
In-Reply-To: <20261226-mfd-exynos-lpass-exynos7420-v2-0-88eb74fe39b1@gmail.com>
To: peter.griffin@linaro.org, s.nawrocki@samsung.com, conor+dt@kernel.org, 
 robh@kernel.org, lee@kernel.org, krzk+dt@kernel.org
Cc: devicetree@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 alim.akhtar@samsung.com, linux-samsung-soc@vger.kernel.org, 
 linux-kernel@vger.kernel.org, mfd@lists.linux.dev
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798285791; l=4815;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=YrV661nVPryTSwma1n5n9SsDWG5Mesd89TCyjs1zJiM=;
 b=Q/38HGuTsn+hnJXzIV+GLdGgbOEEJXyFgizkQ91YPh/uernucNNW23YOTscqAQ67zaB6BpuWi
 vnmISE/VF9aAFg+kiVYgOSJ0Rq++I6TyHYU5kpdyTFPmrCW/5d5uLFl
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
Reply-To: jiangtianyou189@gmail.com
Content-Transfer-Encoding: 7bit

From: Jiang Tianyou <jiangtianyou189@gmail.com>

Add samsung,exynos7420-lpass alongside samsung,exynos5433-lpass.
Exynos7420 (hardware VERSION register 0x00370100 observed on silicon;
Samsung's universal7420 driver maps the compatible to LPASS_VER_370210
without reading a version register) retains both the LPASS TOP
(0x11400000) and LPASS-s (0x11500000) register ranges, matching
exynos7420.dtsi and sound/soc/samsung/lpass.c.

Keep the existing Exynos5433 sfr0_ctrl clock and example untouched.
Unlike Exynos5433's CLK_PCLK_SFR0_CTRL, Exynos7420 CMU_AUD does not
register a pclk_sfr0 gate (drivers/clk/samsung/clk-exynos7420.c:80,
3320-3332 declares the enum entry without a gate). For Exynos7420,
describe the sramc clock and the reset-only dmac clock (briefly
enabled around the DMA software reset pulse so ADMA can clock-gate
independently afterward) and provide a full example with power-domains
and child nodes. The example uses literal clock IDs corresponding to
ACLK_ADMA (5), ACLK_SRAMC (8), PCLK_I2S (3), SCLK_I2S (1),
PCLK_UART (6) and SCLK_UART (7) from the Exynos7 clock series so it
validates standalone.

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
 .../bindings/mfd/samsung,exynos5433-lpass.yaml     | 93 +++++++++++++++++++++-
 1 file changed, 89 insertions(+), 4 deletions(-)

diff --git a/Documentation/devicetree/bindings/mfd/samsung,exynos5433-lpass.yaml b/Documentation/devicetree/bindings/mfd/samsung,exynos5433-lpass.yaml
index f154103..6aa6a76 100644
--- a/Documentation/devicetree/bindings/mfd/samsung,exynos5433-lpass.yaml
+++ b/Documentation/devicetree/bindings/mfd/samsung,exynos5433-lpass.yaml
@@ -14,3 +14,5 @@ properties:
   compatible:
-    const: samsung,exynos5433-lpass
+    enum:
+      - samsung,exynos5433-lpass
+      - samsung,exynos7420-lpass
 
@@ -20,7 +22,8 @@ properties:
   clocks:
-    maxItems: 1
+    minItems: 1
+    maxItems: 2
 
   clock-names:
-    items:
-      - const: sfr0_ctrl
+    minItems: 1
+    maxItems: 2
 
@@ -57,2 +60,31 @@ required:
 
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: samsung,exynos5433-lpass
+    then:
+      properties:
+        clocks:
+          maxItems: 1
+        clock-names:
+          items:
+            - const: sfr0_ctrl
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: samsung,exynos7420-lpass
+    then:
+      properties:
+        clocks:
+          items:
+            - description: Audio DMA controller bus clock (used around DMA reset)
+            - description: Audio SRAM controller bus clock
+        clock-names:
+          items:
+            - const: dmac
+            - const: sramc
+
 additionalProperties: false
@@ -117 +149,54 @@ examples:
     };
+
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+
+    audio-subsystem@11400000 {
+        compatible = "samsung,exynos7420-lpass";
+        reg = <0x11400000 0x100>, <0x11500000 0x100>;
+        ranges;
+        /* ACLK_ADMA (5), ACLK_SRAMC (8) from exynos7-clk.h */
+        clocks = <&clock_aud 5>,
+                 <&clock_aud 8>;
+        clock-names = "dmac", "sramc";
+        power-domains = <&pd_aud>;
+        #address-cells = <1>;
+        #size-cells = <1>;
+
+        adma: dma-controller@11420000 {
+            compatible = "arm,pl330", "arm,primecell";
+            reg = <0x11420000 0x1000>;
+            interrupts = <GIC_SPI 69 IRQ_TYPE_LEVEL_HIGH>;
+            clocks = <&clock_aud 5>; /* ACLK_ADMA */
+            clock-names = "apb_pclk";
+            power-domains = <&pd_aud>;
+            #dma-cells = <1>;
+        };
+
+        i2s@11440000 {
+            compatible = "samsung,exynos7-i2s";
+            reg = <0x11440000 0x100>;
+            interrupts = <GIC_SPI 70 IRQ_TYPE_LEVEL_HIGH>;
+            dmas = <&adma 0>, <&adma 2>;
+            dma-names = "tx", "rx";
+            /* PCLK_I2S (3), SCLK_I2S (1) from exynos7-clk.h */
+            clocks = <&clock_aud 3>,
+                     <&clock_aud 3>,
+                     <&clock_aud 1>;
+            clock-names = "iis", "i2s_opclk0", "i2s_opclk1";
+            power-domains = <&pd_aud>;
+            #clock-cells = <1>;
+            #sound-dai-cells = <1>;
+        };
+
+        serial@11460000 {
+            compatible = "samsung,exynos7-uart", "samsung,exynos4210-uart";
+            reg = <0x11460000 0x100>;
+            interrupts = <GIC_SPI 91 IRQ_TYPE_LEVEL_HIGH>;
+            /* PCLK_UART (6), SCLK_UART (7) from exynos7-clk.h */
+            clocks = <&clock_aud 6>,
+                     <&clock_aud 7>;
+            clock-names = "uart", "clk_uart_baud0";
+            power-domains = <&pd_aud>;
+        };
+    };

-- 
2.98.0



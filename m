Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797778482;
	b=BSzdClFb1mBOC7LkIf/GJIRcpc/KettxeQwd2ZAdtP88VzEVzgqsdo9uud2WALFO1gWL
	 4xX18QMviTHC9Hg4LtNQ/ZHvNlcweL8umAny7G8xnbvivN5XKT2FqnioKlL1rTKYFPCbx
	 BxzMI6x96l+sEGab1M+gp/DXVE01KWOOUBH0Lu/YTtPP5p+L9jO8X1Uf0WaUpU9kol0Q8
	 gOGm7YspVPu9KJEskmGnreU53SZb5zHVULUXIgJ3IpQtdXOTAgea8DJJva4v73WcrTcJK
	 oNyCiG6wDCOJSlwDEFO+S1Ti2DHrWn/tBirto175YokV/UjY3L+MoBsmH/5eZlQP6Yw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797778482;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XqwdrrntBuec+BKXc6tnZ0AHNlJurmbd3K/d7vy5qZI=;
	b=EwNiNdvX2rdbrzH2qNCTXUu8+MGtDlgL8I7ycwtMRbIGFM9zdbmPa8Z89WDRvL4/xH/r
	 wGnbu1KEfievuB8kKJsffaiQK2iukrQ7cK1gwAREp4a0q3F5VWEALGdbZ9LDywxY6l9v3
	 A12KRaTBtQwa/XHiG4kr9DXad2Wxizzxdi94pte+cuj+XKOksXSmX3g1lLb6lH0vxa6a3
	 GzSMZcCT16PTPmkRvxijnSNtoXEoIejsg1CLPdU9kR0JotNX2EAkvglx8iKyF44ZvXBO3
	 tzWmEInpvIep8aPM8grFE3q/XUwokMRrstiXYf/Cg1LxvEsiMxtwvvheRluPTm9iSsg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hdQLfZR+;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B80C160A2611;
	Sun, 20 Dec 2026 14:54:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hdQLfZR+
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797778482;
	b=OUBfx3/dYrCMzf9Y9XAmdimhKfPTLGGDAKcsh+hYzcdy/Vz9s8mZ96/8uQR3KGA1SJ1Y
	 B9e6x1/zQQRaUfHcxxV+35relqQpjv7ci8eq9dMw0TbPs0TfkuFyk/3JxHqMBukLSZps0
	 ODVzaHgPvoxLEbV8S8UtFkbu/wlzT+7/rZWbxyTPLX3XbL2D7/A9f67V4ntBUSNek5SAq
	 TBZjAmoJ1aZfpwdtYSdtDIjnrBMGYrQpwANf2qYn3g4bKygUbiqJ2ReI22Gygs+w8gZK6
	 nCky+7Wmrg1+Gigh6EFZcmFqhSvFl429VCKk1yK3toEbHkZnC/XhMWOb1Ukh30uCO/A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797778482;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=XqwdrrntBuec+BKXc6tnZ0AHNlJurmbd3K/d7vy5qZI=;
	b=Jjy/4KoT/nvUhTfotfRF7lq1JM2h0IgbBgmH2RKwk3ocRlsqvJXnj0nEnj8oNp6NGkje
	 yLfxEPmbZFTXJZDbIZ8tRDUifYdOp/HqPSUO2WWkAvd+RfArjwEPCwDTcBxJ2kPQo6a6/
	 QC7NllJ8ZyFlJ8tlU+cGNdWw2xZw+tGl4btKmU3U6qFyK+gdsOw15dZQG/iyRjDaQtrNQ
	 y8t8WC4GJn36o+F8Ji9RXLUfI7qaj9A8VcYlkrLPoirzsah73rc0PvHdKBsxJBKSHWMxy
	 nI2/5kEvB+mXN+chB+PGHHjet/OnFaoY2/ZBlxqqZGJph/fv7RS2DeQ4vk9bwMkt09w==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 829B91F00AE8;
	Sun, 20 Dec 2026 14:54:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797778482;
	bh=XqwdrrntBuec+BKXc6tnZ0AHNlJurmbd3K/d7vy5qZI=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=hdQLfZR+PeNrALwiPwl88rscSKDl528VfPo3WuUCFJXubc13G7gI9ARybZnHdyya1
	 ZUrz6sDyKDEefkG8NFDDNZAy/6yW+qE57f8lJdoh6uNx3iVhbtE9KkIU7TnYve4LuG
	 w/SisjSyySHVdX1IES4NJvCTySS4HJG7wnNxyebnkLVP8oJ7+9XVBk57/ZEUw796hA
	 IDcKAlQQxgPDq4lT7GrGbYmIWMVZt9/c+fMbjjr0ibJN5bsTX7Dg4tlZECcInIf7hf
	 PHSJg6/58b25gz18qr+Td4szPqwKj4JcV4ixrWPC24Wi2nnKm6k4JhxaNRC9S5Ju0Y
	 IWdMXI3yYJU5Q==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 134DF55D24;
	Sun, 20 Dec 2026 14:54:41 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Sun, 20 Dec 2026 14:54:41 +0000
Subject: [PATCH v2 3/4] dt-bindings: phy: samsung,usb2-phy: Describe
 Exynos7420 HSIC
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
Message-Id: <20261220-phy-samsung-usb2-exynos7420-hsic-v2-3-54976033741d@gmail.com>
References: <20261220-phy-samsung-usb2-exynos7420-hsic-v2-0-54976033741d@gmail.com>
In-Reply-To: <20261220-phy-samsung-usb2-exynos7420-hsic-v2-0-54976033741d@gmail.com>
To: jbrunet+clk@baylibre.com, robh@kernel.org, peter.griffin@linaro.org, 
 bmasney+clk@redhat.com, sboyd@kernel.org, s.nawrocki@samsung.com, 
 vkoul@kernel.org, conor+dt@kernel.org, krzk+dt@kernel.org, 
 cw00.choi@samsung.com
Cc: linux-samsung-soc@vger.kernel.org, linux-kernel@vger.kernel.org, 
 linux-arm-kernel@lists.infradead.org, linux-phy@lists.infradead.org, 
 linux-clk@vger.kernel.org, m.szyprowski@samsung.com, 
 devicetree@vger.kernel.org, alim.akhtar@samsung.com, mani@kernel.org, 
 neil.armstrong@linaro.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797778479; l=3603;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=cNqpr+c/68SlfDQ8Iuvc2SmXJSoaBdst0m+StvXQD7g=;
 b=FZ2rss4Upr/VT6SG5BwRIxViL0pYIIa85HSZ+FISzMrYt5ZmO8MxZuOmf0WoqdOuByFI2c5H6
 kp1zEuioFSoC9UQCuOB1Y4DynfBQQlCHezfCf39DTSyQu7OOhgKhlQZ
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
Reply-To: jiangtianyou189@gmail.com
Content-Transfer-Encoding: 7bit

From: Jiang Tianyou <jiangtianyou189@gmail.com>

Exynos7420 exposes a single host HSIC PHY at index zero. Describe the
reference and bus clocks, three bridge clocks and four functional
clocks. Isolation uses a PMU bit and there is no mode switch. Keep the
two-clock interface on older SoCs.

The Samsung Exynos7420 device tree lists these bus clocks on both the
host and PHY. Keep the bridge and 48 MHz host clocks available for the
whole PHY power sequence, which also programs the host interface.

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
 .../devicetree/bindings/phy/samsung,usb2-phy.yaml  | 52 +++++++++++++++++++++-
 1 file changed, 50 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/phy/samsung,usb2-phy.yaml b/Documentation/devicetree/bindings/phy/samsung,usb2-phy.yaml
index 7db7605..7889c32 100644
--- a/Documentation/devicetree/bindings/phy/samsung,usb2-phy.yaml
+++ b/Documentation/devicetree/bindings/phy/samsung,usb2-phy.yaml
@@ -20,6 +20,7 @@ description: |
     2 - HSIC0 ("hsic0"),
     3 - HSIC1 ("hsic1"),
   Exynos3250 has only USB device phy available as phy 0.
+  Exynos7420 has only the HSIC PHY available as phy 0.
 
   Exynos4210 and Exynos4212 use mode switching and require that mode switch
   register is supplied.
@@ -32,17 +33,34 @@ properties:
       - samsung,exynos4x12-usb2-phy
       - samsung,exynos5250-usb2-phy
       - samsung,exynos5420-usb2-phy
+      - samsung,exynos7420-usb2-phy
       - samsung,s5pv210-usb2-phy
 
   clocks:
+    minItems: 2
     items:
-      - description: PHY module gate clock.
-      - description: Reference rate clock of PHY module.
+      - description: PHY module gate clock
+      - description: PHY reference clock (12 MHz on Exynos7420)
+      - description: USB high speed AHB bus clock
+      - description: USB high speed AHB to AXI bridge clock
+      - description: USB high speed AXI upsizer clock
+      - description: HSIC PLL output gate at 480 MHz
+      - description: USB host clock at 48 MHz
+      - description: HSIC free-running clock at 60 MHz
+      - description: HSIC PHY clock at 60 MHz
 
   clock-names:
+    minItems: 2
     items:
       - const: phy
       - const: ref
+      - const: ahb
+      - const: ahb2axi
+      - const: axius
+      - const: hsic
+      - const: usbhost
+      - const: free
+      - const: hsic_phy
 
   "#phy-cells":
     const: 1
@@ -73,6 +91,24 @@ required:
   - samsung,pmureg-phandle
 
 allOf:
+  - if:
+      properties:
+        compatible:
+          const: samsung,exynos7420-usb2-phy
+    then:
+      properties:
+        clocks:
+          minItems: 9
+        clock-names:
+          minItems: 9
+        samsung,sysreg-phandle: false
+    else:
+      properties:
+        clocks:
+          maxItems: 2
+        clock-names:
+          maxItems: 2
+
   - if:
       properties:
         compatible:
@@ -100,3 +136,15 @@ examples:
         samsung,sysreg-phandle = <&sysreg_system_controller>;
         samsung,pmureg-phandle = <&pmu_system_controller>;
     };
+
+  - |
+    phy@15530000 {
+        compatible = "samsung,exynos7420-usb2-phy";
+        reg = <0x15530000 0x100>;
+        #phy-cells = <1>;
+        clocks = <&host_aclk>, <&hsic_ref>, <&ahb>, <&ahb2axi>, <&axius>,
+                 <&hsic_480m>, <&host_48m>, <&freeclk>, <&phyclk>;
+        clock-names = "phy", "ref", "ahb", "ahb2axi", "axius",
+                      "hsic", "usbhost", "free", "hsic_phy";
+        samsung,pmureg-phandle = <&pmu_system_controller>;
+    };

-- 
2.56.1



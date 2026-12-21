Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797813313;
	b=dw4RykEmthOKNXBI+rVT42Bu4doUkd+ngZ9w74fIjuON2gUk9xuInE5lTvoTcddsbSX/
	 La6Ui8fEa3mau+C0sYCx4aNuwzlbfhsob3L4J44MgILdmp45saErfQNVps9yaWD45sduD
	 AtrWcrMX2SxeAB46iJKAgZtIlP1Fz44VxBUHg+5kEMEmYln+VGIQbTKKPLPEtQ6uf6Ap5
	 Ui/RKypHSx1eUf0aKpgzMfUVdXBlatuQpyaOJKK4UH8b2kBC+m9MnIl9bAd44sAGrO4i+
	 cuvBeloXrjo9xoLg4EigcbY9nt+IvqwrsyyS8oLH+Y/TYQHtJCpAupGZgBYdm9wZRgA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797813313;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Q5kAKg1dGdIN/9ZbrazemQfZvim+teURvW6noxJcxPM=;
	b=qG0OvZjuUbAAlUCPLl5EAKjdPjmY8+Wqx9TIJZOPjtK9fJP9BPA5bsvgKyBHrND8PUdh
	 M9HFVZfjBfhK29LSbe9tVeuy1deONnOjhWjTUmjcY0fNEXngRhnTYzo/QSyHntQCmZrD2
	 atFXmdR/KV8XpqsHxPkgSIHVSFvM73qPOTR3YZ3rTIpEHOIMjXZ4bW2jNrhrsWkXcbs4N
	 lIY8u4EQu7oeqv6KNhcwIyY45RpfFbJnp3XDgRvwPBCg3NQ1t/TtCCMRDeBc4S6d1W+qj
	 n77eX7REkJVtlb3lh7BAWQ7r1RfbDHeeTzRyB1o1ony5ng7qPKUXuRA6CigkKkrRoEA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HpN+BiH5;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD1D360A2626;
	Mon, 21 Dec 2026 00:35:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=HpN+BiH5
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797813313;
	b=rViSBVihmvSbXA2hIxYqIXk8fUwKER1az8ADYpDE4fzWJby89GXvNAskyHRiF7KZ/Mj0
	 CGeihUTSjCqVBcDuGbHpR0KqEVWLnY9vxL3sx7EZjKHkclfExrUHAU+EzBENT+iqFx92J
	 cnM5K4rTInJ1JFMeNHodAO0yds4QYo77AMkNZ9e4SVM/YFry1bLAsXy60Kk1tHRHSxZKc
	 sbO3AO8cgLkYz5kwTX/FsFJDczY8e9moWID0uGE+XOLObFyP34LXD4YNDqcIgXeqiqbAe
	 cGpShwPq1TEOVgHki/XzL48WMusF8ao3BTv6J3EISP4V3IVTQNDy7G0BTYYH7GsswkQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797813313;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Q5kAKg1dGdIN/9ZbrazemQfZvim+teURvW6noxJcxPM=;
	b=o0o3AqJHpUvPYpQv8eN+Rsvy07vlHfKFhOxlkzCHnhmNzkfcTotKXotbyBXQlNbZmGwM
	 VqeJFCaH2XLNPZ4SZe8fqZDvbsMDGm9srnOYv/dwNETi2OtfyvOh1nIDGkEpsSy8I0I+U
	 txmFgo3DvPvq8DsRg4mCLdpceoKL1hWUBXxfpOSJJCEfCcz1ebUxQ6mxgoQXPa4pt+1E7
	 uxlwgQvk7uWw1c069h0pklFHxLfoUU4vU2hI1JEejOdGUiSuxmLDuENn3/iBnWCi51YHM
	 wzsSon/cInDsnLcjjNHW7jRHjCFaer3oHXRN+2mXYe+qs6y9cdoQYnxxkvgcPxxT7KQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E36F81F00AE8;
	Mon, 21 Dec 2026 00:35:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797813313;
	bh=Q5kAKg1dGdIN/9ZbrazemQfZvim+teURvW6noxJcxPM=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=HpN+BiH5zsWC2T4WO5jtGr9tFnqTA1j/0bEApn74j5XFEDt5td4ZubSzN+AM2wm7q
	 G6gezZ6f1bxq5k4h+FcrU88fQ8gw9HOs7h8deXhdgAeqP5UkVo1+1a1wZc4XvCZJyj
	 X9PSzi3thTCRyc7eYo1lS8pciU21qOCY/mZ1rEFCleIEjF+R/GwmjPpks0gbGO8HGB
	 RQjSiiKqWYkbO95NvSMn1T3ByapvO1qeGush25FNt6LAmTpKBFh/MvIusZu5Lk18mS
	 rCMO8pk734P8iFIAsTfzCSk82fRdT7HPb/f7EdBRJ6bwzcP+CxkjJdqnN1f0zfrx+n
	 PdWsU4PWVG0Fg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 7374F55E80;
	Mon, 21 Dec 2026 00:35:12 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Mon, 21 Dec 2026 00:35:11 +0000
Subject: [PATCH v3 1/2] dt-bindings: phy: samsung,usb2-phy: Describe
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
Message-Id: <20261221-phy-samsung-usb2-exynos7420-hsic-v3-1-e13d378aa7ba@gmail.com>
References: <20261221-phy-samsung-usb2-exynos7420-hsic-v3-0-e13d378aa7ba@gmail.com>
In-Reply-To: <20261221-phy-samsung-usb2-exynos7420-hsic-v3-0-e13d378aa7ba@gmail.com>
To: robh@kernel.org, s.nawrocki@samsung.com, peter.griffin@linaro.org, 
 conor+dt@kernel.org, krzk+dt@kernel.org, vkoul@kernel.org
Cc: devicetree@vger.kernel.org, neil.armstrong@linaro.org, 
 linux-arm-kernel@lists.infradead.org, linux-phy@lists.infradead.org, 
 m.szyprowski@samsung.com, linux-kernel@vger.kernel.org, 
 alim.akhtar@samsung.com, mani@kernel.org, linux-samsung-soc@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797813310; l=3668;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=3mtEgCfweWCQbwd8ljD25cguhtNibTgGKsvTlLOBjTM=;
 b=2DcSC8j9hlc1j2+TIgZHW00tRISs30RW0rDFM+xaOTCdQzFV9OCpCzplrIK1fzNnHgm5fVZUo
 jQYHWm31dwlA1G4rI5hZUVYpw81jM+PGZO7AQqSLM6nusx/yJTdJbYk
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
two-clock interface on older SoCs. The internal HSIC link has no VBUS.

The Samsung Exynos7420 device tree lists these bus clocks on both the
host and PHY. Keep the bridge and 48 MHz host clocks available for the
whole PHY power sequence, which also programs the host interface.

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
 .../devicetree/bindings/phy/samsung,usb2-phy.yaml  | 53 +++++++++++++++++++++-
 1 file changed, 51 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/phy/samsung,usb2-phy.yaml b/Documentation/devicetree/bindings/phy/samsung,usb2-phy.yaml
index 7db7605..0caf417 100644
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
@@ -73,6 +91,25 @@ required:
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
+        vbus-supply: false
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
@@ -100,3 +137,15 @@ examples:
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



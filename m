Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798285806;
	b=bSwnZZk8s0reUc9oe7EIGv/elWl/vj8yF9eQbFv3k3/nKq+1uSQ49lng+gtrLmVevdKU
	 u31UIp+XeuGNxZ3lzz0EVET08gE6RA/sMAK5oxEBFb8/fPMu0G2WOYQHLZpyJ8/PwiT+3
	 zxYu9GU15jNx3Oh0X7N6FBhbRLZbuWRa5AHkoNd/rlkmaXrsSJ0Te3Yx/bOsd1745ANl8
	 s1PX4DcQq02drU3VmJqpuUMVP7CNJBGXq98nA1wMORYQOI5VnEAUk2BwOdHdhJLsV74Ih
	 XqAnUXQ3c6o2RwHObZKeqDBUXBWbDWlTvXEjXy+a/3NXF+gmz4j5nyEMRqXflU3zevg==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798285806;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=dGzg69mK+qvQBsx3agLCUdPsNoYICN0oQDPYY0sQ1Ww=;
	b=YjjuEfG9CHtl6CDf0NbTGtwLzNHOgrNcDvQNxS2VVI45CgFYbSr+eg/R646Z6w+6qCxW
	 Vrdrc4Hg1voA2iOPLwOKAiMMnrONPtOzIJgKZR68IMTOo7BY9h7MO9ZXmnbtOZqXet1pY
	 Lvm+PxutM+UC5mRx1lr/k3BMUVzzmutrlb4HrnNBAwR+r4lKs09st73xkRhKcCiFYHSKT
	 Rr8x80iWE7f0tmZ7qlyyZBhKD9hUVan6HVzzj5uGR5FFSesUHJrdG0oyzjigWmsQSxxVS
	 RifyNUCOv22go8MP0AjA6tSe9j88jR8cqKfwIZt9LhICrY2LlDa55xBrjRmTc7V9qTA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nu2yRhND;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88A8E606A69D;
	Sat, 26 Dec 2026 11:50:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Nu2yRhND
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1798285806;
	b=FOkUXO4ICG2BHX6cb7XvzVQJCADMjJvoafHvP9nyKsD6PgLkehcoromRfSK/3ks8XJ7L
	 dhhvQmw6itS0MphA8owVJ9q1TmLdptGG0Zb/p/I6TPzWCmEG94DddyC8nFIc7VcE1UoGx
	 u4EVJwGVWEjjopjoYKSFVOZPj9lphcOn/scvxyH/6sxbgqOuz0J9SZGz8kOCE4rPI/L+C
	 qPsm42stBLzpft044GYKam4QiWtHhryh6ur2L6qoDtFAeYLGoDg7vlSUIQFJskF0WbT8V
	 NWMvonn39bsgJKmgad8Er9oaf5a3OjirBfrsh9HbBCMLEwg6IAUvmUVjQRhUYve34kw==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1798285806;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=dGzg69mK+qvQBsx3agLCUdPsNoYICN0oQDPYY0sQ1Ww=;
	b=S0xavm2No+LRLxPXnx25yVF78BrndtsFV2w302kErYRWB41aDGUP6MJUH4BqAlIw0K8Y
	 PJ+x7qmW0GzA63bR6fmPKvfr385ml3624s6TJdc3tr4NpCuF/5Kc+zOVGx6WRgj/m1Vba
	 WY/W6CeaEMn+qsqsbKSTpQ8aFByhWQiXftoYPXicaP3LF8REQ0pe1CnIc5M+fvk1f4KLE
	 V6/04Dj+qT31sAgmhXS/AO2yOGe/1J4dtOD7qhpZDWgMLKkj4iN+hyd/q9rVMWkhDUEK4
	 D9r1JcwVyWm0tABUkmEbF0i7zc/FsznpvK1/f0TGeBtFtFmZaaq3iwUCEq6751XczYQ==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 197C41F008B4;
	Sat, 26 Dec 2026 11:50:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798285806;
	bh=dGzg69mK+qvQBsx3agLCUdPsNoYICN0oQDPYY0sQ1Ww=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=Nu2yRhNDPs/CXZv3RLkOQgfEb+VtPrJFUJULQJKT5hxPANOoNyBBY010nY58DRMO9
	 1aEUJY0YfarmQltr92U/htftoGNQEWw7TnRi1s0WNYnyxY9v2q1hZKkQCewA6NAdIt
	 dHKigRC/IOUgJ3GDkb9xonni6osfBz+nogQD9rAEkA8gezkRunVKJK52mPd647FmvJ
	 X0KmYtwH/WWlGVripZBOFJrfmMvelqtASiPS9bVLBQy1Nys1Zp0Ap407O/dCOA3Idk
	 w8pLQzG3YhEKxVYvw2ieLoXPSVMwt1I3WVnH/2GCwherv3F/E7v0kqgut8L4A8m9Ay
	 VZM3M6U8ueJtQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 994CC57C98;
	Sat, 26 Dec 2026 11:50:04 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Sat, 26 Dec 2026 11:50:03 +0000
Subject: [PATCH v5 1/5] dt-bindings: phy: samsung,usb2-phy: Describe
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
Message-Id: <20261226-phy-samsung-usb2-exynos7420-hsic-v5-1-e116e4d745e1@gmail.com>
References: <20261226-phy-samsung-usb2-exynos7420-hsic-v5-0-e116e4d745e1@gmail.com>
In-Reply-To: <20261226-phy-samsung-usb2-exynos7420-hsic-v5-0-e116e4d745e1@gmail.com>
To: robh@kernel.org, krzk+dt@kernel.org, conor+dt@kernel.org, 
 vkoul@kernel.org, peter.griffin@linaro.org, s.nawrocki@samsung.com
Cc: m.szyprowski@samsung.com, linux-arm-kernel@lists.infradead.org, 
 neil.armstrong@linaro.org, linux-kernel@vger.kernel.org, 
 linux-samsung-soc@vger.kernel.org, devicetree@vger.kernel.org, 
 alim.akhtar@samsung.com, linux-phy@lists.infradead.org, mani@kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1798285802; l=3700;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=2NedlvrIAUpRh+PBdxlsajd+/7pDlHZvROGUsRVKVqE=;
 b=aAGkyEsUO/YNs7veM5Gfd7/ChTWMb+HHcQ6dfVdGSXoZiKIspu/IkQC8nHByBKnI/m6lyPmu/
 LickTJ4zIOMA08dj0+jpIKAEyilGIJ3hVf2T2OXN4kXSjUpvhrz03PF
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

Samsung's downstream exynos7420.dtsi lists all nine gates on the EHCI,
OHCI and USB2 PHY nodes. The clock provider IDs live in the separate
Exynos7 FSYS0 clock series. Keep the nine-clock interface here while
downstream clock ownership continues to be reviewed.

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
 .../devicetree/bindings/phy/samsung,usb2-phy.yaml  | 53 +++++++++++++++++++++-
 1 file changed, 51 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/phy/samsung,usb2-phy.yaml b/Documentation/devicetree/bindings/phy/samsung,usb2-phy.yaml
index 7db7605..52acb9e 100644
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
+      - description: PHY reference clock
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
+        clocks = <&phy_aclk>, <&hsic_ref>, <&ahb>, <&ahb2axi>, <&axius>,
+                 <&hsic_480m>, <&host_48m>, <&freeclk>, <&phyclk>;
+        clock-names = "phy", "ref", "ahb", "ahb2axi", "axius",
+                      "hsic", "usbhost", "free", "hsic_phy";
+        samsung,pmureg-phandle = <&pmu_system_controller>;
+    };

-- 
2.98.0



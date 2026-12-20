Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797757539;
	b=zCqFBKOfmeBr3SFerCgsw5RPLWYDmIEEtNjwElNBgTTltMQ+WxAYLnKOUaLrSLmgmw97
	 vR2vrj/lRug+w/uN1CF4pnkMUUedfmCn41rzR9mv7bzHhCc5eRyIQ5VmhQIMpRR8YDhG5
	 ArZueBxyNEdbYxnl1N035GanYvK79W7CxEb6q7rvUff9FQFAlvelJYqBmdV6ljtk+5a5e
	 sjI/o9Y3/fGihiWMwfQpJi5nq+4HCzV02KWkhczq7HlU/Of6tVJdcNh3ZhhrnK1j/DZM/
	 F8WSpCXR7T/lw0myjqxti8LmpU547PKbubXjo5F3DhN6S9zmuT0dR/WAdmiJkIO4y/g==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797757539;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Yk+oihyr20S/5UGqENdF1uKWyo9g9BYenIzAqfz6FUk=;
	b=ZhbA144z1re6w9OzAU4DkMLNwdlJ4ithBxSRIKpzwsz8c+OmbOaWqfTLUbIcmoUmi65+
	 4/GQMErtnq3/w1MRVlRFqjJpLt+3HWpms89oZA1gukFHLxpgnKe8OjG90qnlgwun7V1bS
	 nUKOhKn87ElaGTs5F/GYplnN6ngRZR72Uj/I+s1U2v33vrx1Gh7gILW/yAqx6X2kFp1tF
	 /ka9uLQ606RS31e6MWKxsJqO9qzXcUxvmjPuZ8pHjI0bWnpIllGw4N9kDHrEg+5h3UzJ1
	 0Rp/oVf2NPmP/XrS1xOMmudiXsibl18bPeWXRzz8hLj3lkSXFKYQ3lAeBdkifZsWQjA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="KFF0FRJ/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B809F606A681;
	Sun, 20 Dec 2026 09:05:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KFF0FRJ/
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797757539;
	b=ynFAIqWW4v6vf5IOK8UocPJFxK7L/A86XSJm9UBwrHqf0zR0WS+gPBPCW8ZelnhAWYfa
	 WNEgrRfUfd3OsavyYXlAsvsNQzf7QrykwuA2r1jJVbILABZgYkNNUru430E2EJ36vE6tU
	 Ghd1DpNQN6ytBn6E2MuCoQmb4hDMGf4ASeajabUmOSjY6SU1ovximhZWon7bJIY1AoyjI
	 Aloz4dPmv3dix9+hw0SU5w8Io+A28T8gmEGiZlRt/+QOBdMyoxMy3KjCxiXf5rue+FWp8
	 uZjRcNd+YBC5poAJyqseUug6S1Yslf1Ero+KmQXzaCACPdXD8PkND5uErsV+Z77YFbQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797757539;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=Yk+oihyr20S/5UGqENdF1uKWyo9g9BYenIzAqfz6FUk=;
	b=V1NFOBHpdujmZ4QcQbYb8LSxUmgrifmM5KYzSJOfARCaDQ03NmV47yjngrPyzz0dU6rQ
	 W5rIlscbV2tY6rPhoO+jZV1tErvp8TZn77UQz0GW7vgo4Moh5+ZmT5l+Nu3FcJOxUUgAf
	 lguLY+dz5y9hMp3GOUnoj4WOdltOWBHfMp14Ow1TAfzVkveYkG45dVgAch3mgK/JJQ3Ys
	 CM0hgU4IvLUQTNyDAWExIYR8E7vO/H7VG2Vi5E672qDHxFb+jX5JQL5IoD7RxSFSZkwbm
	 Vp4TVQT8fH3tAnaEQp0RM+A0eE6kfRa6TMSBkS2xz+2UGKmDbsdlOeW/o9jGFOcerhg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id 0E1861F00AEF;
	Sun, 20 Dec 2026 09:05:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797757539;
	bh=Yk+oihyr20S/5UGqENdF1uKWyo9g9BYenIzAqfz6FUk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=KFF0FRJ/sYhikd1IbEtwLfL8S8e+v9ot5lwLv8pnxAt5n1aX4GyW4oOKmA2JeAcJi
	 CsnE+ZdbCZx2sAFXSAwpIoUnUSWgQRVgaSu3Qcb16oSK8NUy/swyr29FfyH83jxe5A
	 qvNCmGQtK00Zif2yST8q+PMO7SzRQLYJx+YUOOddnwzFIm+9m7lYhGe+T/jrPYmFFu
	 SNNtV/u1oI0bHzN8eBRAxBUHP9lKsuofwjU3AFGLKz6qAo7q/fy79OffWU0m1y24I6
	 5OtslhnR1fqbM/3dyCMmuiYU7vZGS+7NPSe4rCqp9gHTTayzijTmsRkZP/5p+3G0EL
	 /wRDfZaPHGbiQ==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 8DDD155C10;
	Sun, 20 Dec 2026 09:05:35 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Sun, 20 Dec 2026 09:05:36 +0000
Subject: [PATCH 3/4] dt-bindings: phy: samsung,usb2-phy: Describe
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
Message-Id: <20261220-phy-samsung-usb2-exynos7420-hsic-v1-3-42e5517ef001@gmail.com>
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
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797757533; l=3393;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=t2r4oRoPsMFhjjv1TMF3vi3NSTilgoh7VK2CiKUcnFs=;
 b=4nrNqFFjDuR4HFr4OMRGdY75E/qg9+ucSs8xDF2p23WFifn5XSw2Gjb90+IjAZV+Ui1kp/c9f
 uDVyyFfZkc6BA0s3rYwnEiSNeey5klUsT6FySY3Ywkh5gIuYgzHmPZv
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

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
 .../devicetree/bindings/phy/samsung,usb2-phy.yaml  | 52 +++++++++++++++++++++-
 1 file changed, 50 insertions(+), 2 deletions(-)

diff --git a/Documentation/devicetree/bindings/phy/samsung,usb2-phy.yaml b/Documentation/devicetree/bindings/phy/samsung,usb2-phy.yaml
index 7db7605..5a6768b 100644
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
+      - const: freeclk
+      - const: phyclk
 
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
+                      "hsic", "usbhost", "freeclk", "phyclk";
+        samsung,pmureg-phandle = <&pmu_system_controller>;
+    };

-- 
2.56.1



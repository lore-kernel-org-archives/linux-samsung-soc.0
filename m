Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797757527;
	b=B4MP93JxgB5o4pLczx/2gf7kzGEkOOWFZzBqa/hvc/c2t0mwd5ncNMPHhXlY5WPHsblX
	 LRZear6MhvadIS/TLsRimKVwfb0gWNo2Ex9k2/lK/jJLQsm+dg0GUHTUV2Z66RLiWG9qp
	 MPVqYrPUvq3RbMDyqKqTCbL7baedg68zWClqXu374RjVXukxZ7wBNaKC81IJQiLB25U8c
	 1pz0DIdYNRV6nhrECsvlS5+QnHG/TYHXZ3I9astJMW0D/Y76WO1zDme4za+zcsF1VazH8
	 3UsSzzQkIl7R/EzCvhMuo15vORFKmM4FJ8+vt/qXS0ucdnQlXNbS2XER1FtTNOLFjew==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797757527;
	h=Received:DKIM-Signature:Received:From:Date:Subject:MIME-Version:
	 Content-Type:Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vFlq6lfPkQLv9Xp+k59ZNK09R1GgLaaZfbTg77mT4tk=;
	b=CRKTNjpDS8WGGee2jPfTtk/QOspKXWQA/E0Y5knK/CaQhRyqneq6gnCE/dQ15UZ+hU9k
	 a5Htvr2K/1QRC8ZKPL4T/17IQJ6VaDEAo59fKNXR23rrvj+6PEEJbY3WfOpHcH8Xu3zZA
	 Lmg951U49/Wqsw2fHaYYLc8ocFyCz3WoOYPBTVh1q77edEWiRXwIbKUO+IdfA+bIYeCHs
	 t9lH+Qmh7qyMqcIA6AAbDk/Le4q9KZ3hGv9Aq2ov23bTjjcwqkTJFi4Cw82p+XAwZhSzQ
	 pgWqEhIgyhluYTHetdYzpgihoMTAkBRkb9ops972qqGH0MvvOUggGkby8ECfXHc/DAQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S5FyNChU;
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A39A5606A691;
	Sun, 20 Dec 2026 09:05:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S5FyNChU
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797757527;
	b=sWxK6mKiZi+gEea7urmJPWft11zYau82/d6z8NyeLxj2Bz40Sd5QvE+Laj91vH3pxINl
	 0BtQQNGY+PSG35Yn2OIus3qB2JM34fI3qcjOSk6yqbjmdAjU8vjHjW/DX4IBJ4ldZuZ4K
	 7hD+4/gRRCCQhOzeefCSTck8q6kPWIlceKie9UJvmoXgdMGzd9KG7wklZX7gguy0f/Y3u
	 TLBcm8TIlXNVyYiATaml5x+NIvnVkq45P2rLFF99IrkZb/mKUFdntp+EviZ1OR1+Z5oLj
	 6Ri3E3JBrr8CsUg/Rfbf69KBr4FaKcffBbIiJuOdZX50m6WhpauUFf71yVSE6vpST5A==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797757527;
	h=DKIM-Signature:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer:
	 X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To:Content-Transfer-Encoding;
	bh=vFlq6lfPkQLv9Xp+k59ZNK09R1GgLaaZfbTg77mT4tk=;
	b=CLccgltToN4uCRCCI/XqMPM9z4+L2VpweA6U7Twy+lu44EfGMU9sH/fD/ZSg/nPHc4Yv
	 W6CZqpSX7AYt7JzPBuOP5Eei4Q3aG3c832w0FQ5OE57EwJlF6bYColFAaoOGSdVhsKi5H
	 W/Aaote3BG3c5CXAKe+UZWApTkVA/LVv5co66u6qIU0Ur1zAKSxbdKklEJfe7oNASP7ZT
	 CNdJkMVyzZWxfAWs0jcrvP+zmu6mCkd9wUb4IJXRcSUK86rGlBdUu9+KMdPShEuvH6GxD
	 sfVquQCkKyvoJ7ZOOOsGytzAytLAjB/bHWFaR87AyCL7F9iSJcceitVtLt+NWywXAKw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id B52661F000DA;
	Sun, 20 Dec 2026 09:05:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797757527;
	bh=vFlq6lfPkQLv9Xp+k59ZNK09R1GgLaaZfbTg77mT4tk=;
	h=From:Date:Subject:References:In-Reply-To:To:Cc:Reply-To;
	b=S5FyNChUQJUkmfoxATx2MFsorS4cG1SDhot53J4yYJtVKrUxfPjBalrfN7SLnqQIN
	 WABKpy8k6BZGkuQt8hFlbDnywSajz6twWlPH/rRM6cR3brqisAp3+ZfZ8sWb8kyeDb
	 qYIBXPq5632ilbHGvNFevFUaDakBUBhZnWhNpNaLEdxTYf8Phd/AwwnE5stiu3GN3v
	 Aj/osIirHeJQFGXz4lUwTZvaSDOdVMuPCpH6mN8ezXqpIoK/h+sC1h/Qg8yoRlSXqu
	 MLcTs6cFWqobqBvstxINlEBGkh4nid0EQqDd1WbC560MC69SzUhj7E+DsEDbBTPzfg
	 ucLWlSzNvAkYg==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 4115F55C03;
	Sun, 20 Dec 2026 09:05:26 +0000 (UTC)
From: Jiang Tianyou via B4 Relay <devnull+jiangtianyou189.gmail.com@kernel.org>
Date: Sun, 20 Dec 2026 09:05:25 +0000
Subject: [PATCH 1/2] dt-bindings: mfd: samsung,exynos5433-lpass: Describe
 Exynos7420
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
Message-Id: <20261220-mfd-exynos-lpass-exynos7420-v1-1-76a3c0d303cf@gmail.com>
References: <20261220-mfd-exynos-lpass-exynos7420-v1-0-76a3c0d303cf@gmail.com>
In-Reply-To: <20261220-mfd-exynos-lpass-exynos7420-v1-0-76a3c0d303cf@gmail.com>
To: robh@kernel.org, peter.griffin@linaro.org, lee@kernel.org, 
 krzk+dt@kernel.org, s.nawrocki@samsung.com, conor+dt@kernel.org
Cc: mfd@lists.linux.dev, linux-samsung-soc@vger.kernel.org, 
 alim.akhtar@samsung.com, linux-arm-kernel@lists.infradead.org, 
 linux-kernel@vger.kernel.org, devicetree@vger.kernel.org
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797757525; l=2993;
 i=jiangtianyou189@gmail.com; s=default; h=from:subject:message-id;
 bh=1ho6m5Jrkd2cvixH9VE08qVznJmiqSw9beeCzEmDl8U=;
 b=Xpon43ue92dQVM6U7N0mK0XjCZ2VP8Ji9j/SPp8LyI3a92WZFBOcpCNeN84S4aCf2A+XvP5sW
 ZS2MMNpTEFqDQl7DcAxBk8spkGigCwYjuuiMMu6R/HLySZ9jeZg6oIZ
X-Developer-Key: i=jiangtianyou189@gmail.com; a=ed25519;
 pk=4uLehdKTyYvyZDq7e33C2k5cY7Jo95krjI//yU5NOKo=
X-Endpoint-Received: by B4 Relay for jiangtianyou189@gmail.com/default with
 auth_id=1914
X-Original-From: Jiang Tianyou <jiangtianyou189@gmail.com>
Reply-To: jiangtianyou189@gmail.com
Content-Transfer-Encoding: 7bit

From: Jiang Tianyou <jiangtianyou189@gmail.com>

Exynos7420 has a single LPASS TOP resource. Use the audio DMA and SRAM
bus clocks during reset. Keep the two register ranges and the sfr0_ctrl
clock required on Exynos5433. Child devices describe their own
registers.

Signed-off-by: Jiang Tianyou <jiangtianyou189@gmail.com>
---
 .../bindings/mfd/samsung,exynos5433-lpass.yaml     | 58 +++++++++++++++++++---
 1 file changed, 50 insertions(+), 8 deletions(-)

diff --git a/Documentation/devicetree/bindings/mfd/samsung,exynos5433-lpass.yaml b/Documentation/devicetree/bindings/mfd/samsung,exynos5433-lpass.yaml
index f154103..264391e 100644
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
 
@@ -32,3 +35,3 @@ properties:
   reg:
-    minItems: 2
+    minItems: 1
     maxItems: 2
@@ -57,2 +60,30 @@ required:
 
+allOf:
+  - if:
+      properties:
+        compatible:
+          contains:
+            const: samsung,exynos5433-lpass
+    then:
+      properties:
+        reg:
+          minItems: 2
+        clocks:
+          maxItems: 1
+        clock-names:
+          items:
+            - const: sfr0_ctrl
+    else:
+      properties:
+        reg:
+          maxItems: 1
+        clocks:
+          items:
+            - description: Audio DMA controller bus clock
+            - description: Audio SRAM controller bus clock
+        clock-names:
+          items:
+            - const: dmac
+            - const: sramc
+
 additionalProperties: false
@@ -67,2 +98,3 @@ examples:
         reg = <0x11400000 0x100>, <0x11500000 0x08>;
+        ranges;
         clocks = <&cmu_aud CLK_PCLK_SFR0_CTRL>;
@@ -72,3 +104,2 @@ examples:
         #size-cells = <1>;
-        ranges;
 
@@ -99,4 +130,4 @@ examples:
             #clock-cells = <1>;
-            pinctrl-names = "default";
             pinctrl-0 = <&i2s0_bus>;
+            pinctrl-names = "default";
             power-domains = <&pd_aud>;
@@ -112,4 +143,4 @@ examples:
             clock-names = "uart", "clk_uart_baud0";
-            pinctrl-names = "default";
             pinctrl-0 = <&uart_aud_bus>;
+            pinctrl-names = "default";
             power-domains = <&pd_aud>;
@@ -117 +148,12 @@ examples:
     };
+
+  - |
+    audio-subsystem@11400000 {
+        compatible = "samsung,exynos7420-lpass";
+        reg = <0x11400000 0x100>;
+        ranges;
+        clocks = <&dmac_clk>, <&sramc_clk>;
+        clock-names = "dmac", "sramc";
+        #address-cells = <1>;
+        #size-cells = <1>;
+    };

-- 
2.56.1



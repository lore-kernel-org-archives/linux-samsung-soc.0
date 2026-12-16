Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797414243;
	b=TD7iGz1gv0JkGfs5AytW4inJFIFSqveV7fTHOMvNHrFMR6HuCs+HnksTQ6lR5DFXknVS
	 UkJJf2AOhw0/eEGNh0nEB+rodOTkDl5HllNvMAzrTwtOVcayahzsdmjde0elDdtHCWLuG
	 XsjKH1Nf/UECcXw8XBydVi2LqNIHyVrmRNjTc1Vn/cYH3h18xdjNIV+H4zinf5FTwRy77
	 JqC68m3NB4wpWw1B3Uk80XkKgrGEu/9kq42aCuGhJzrIbMX1y0ftsl0ZexLVseikxRbxX
	 YfKRGgYfTHlFm4OqTIhFris2kDIZKr4k9lB/c8UgOq0Wq0J000LCps5/FgGZ5pFrs0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797414243;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Received:Date:In-Reply-To:
	 Mime-Version:References:X-Mailer:Message-ID:Subject:From:To:Cc:
	 Content-Type;
	bh=lLpbPrw5URDl6NZaYdJcWgbljmCoWOYHnkFLE4kze+o=;
	b=wuHko7U1Lc4NlfidvMlimHWhbzuKbBYlXS1izA2anP+R/VWLnFYVs8HABlhv3CBX0GB9
	 p0bSLibLI5sbeUsjLE3oRwd0DQ+zGQ4Oj9z0XdrWMywCRi/ssVZA+PzpBJfcGVFAVcXdS
	 ut+GRMMYwevN0EXvXp0/tVyHQhyqA7rb+RcAb++bAWv0H4a+jwCD6kvt4pvyJT54iVV2J
	 qEMJaulemdVBPE8j2SfTszxy6KGBRydaiE3WJCac8cuzVW7MkpcY/9KckxXxrXEhLWJ3A
	 ehPZYLY25gG1G+QtZ67Ud3LWM0bifGtROsYnZlz+hc+38udPqjd4xjXvQvN9e7/ybqQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--vamshigajjela.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YIzC7nxY;
	arc=none smtp.remote-ip=209.85.210.72
Received: from mail-ot1-f72.google.com (mail-ot1-f72.google.com [209.85.210.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF336606A324
	for <linux-samsung-soc@vger.kernel.org>; Wed, 16 Dec 2026 09:44:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF336606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--vamshigajjela.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=YIzC7nxY
Received: by mail-ot1-f72.google.com with SMTP id 46e09a7af769-8643c9b5b74so1436408a34.1
        for <linux-samsung-soc@vger.kernel.org>; Wed, 16 Dec 2026 01:44:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797414242; x=1798019042; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lLpbPrw5URDl6NZaYdJcWgbljmCoWOYHnkFLE4kze+o=;
        b=YIzC7nxYNKccW5dpf1g6PdSJm9EhKPZYCJWv1RM6/1Maxe9EZZI3ExFC7poEX2RT5Q
         kdcTyjBE2DioHaGHFHToR5t0rwSWGGsgachN/eWG8PEu2hq5ENYmXGpcnAlxQUxt0nQN
         eKsBY6FO0EXL/912l091xRZOwA9fNvURtBE6WmfqNzIs9o7em2v5HntpzlcZ86DtclyV
         atPlYaUPK14eJDSlspvbztPkSBvtHrBjbXncp7Xwy2p5da7+AkIdNbOAim1uj5PERgjT
         Wvs7irGwcHu6K1MIXyw5Z5pruNl/bLdoXEMME+ofyOPVln4+qWhigrKTmCnF/8bCSCz6
         /pjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797414242; x=1798019042;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lLpbPrw5URDl6NZaYdJcWgbljmCoWOYHnkFLE4kze+o=;
        b=qL7SRX5DUteijrPFTcg/q88aPj2NrxTPgbZxQVSb+X+ayVAWzG7PxhOkGjIEv0mOM1
         TIDciV7T1cZd7GQJtITTSO/bgOM7VRyIPSF51G0MjpKORyfxPIG7XEz8TOJeeJC0ZjDT
         FvnsADkXtUG+VnWrhwEWAuQU2ZNF4ZncD2LHrb//iZMHC06sna2wUszscvHNPTJRoR3F
         yoivstXNByVk5yHKsc2lwhXN6OtMwJ+Z5vVy7RAEPWHi3c9dy1O9qip5bQSu/yHoR4wJ
         lYmWBD/aehYmiERhqKkNZWggVb9j/3br70EfoYHLyqqmhYt6cIyYUzF8sD0yBuYdx/KE
         0zrA==
X-Forwarded-Encrypted: i=1; AL+hErHSqYdqhLBuIxISEuzdftJ392u+hLR1UwdQViWfu5khddIm5oKZ6qzcQyrqvhxex9o8+vGxENtAe1hIZuZaKyItQg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEQUh5tC51mkVOxSfBAoFds4OeziKSA8k4iIYNKQVWz2HdmUZmi
	LBWGWlxZ8+T+oLdnPlE8cqGf7ZY1EOWdx9WFBZRI0mciSfbifB79ICSYKdAUO5NcKnUYIPkiOj0
	7elhT0ONM0mNU0pfH13l9+/UT4pNx32Gu3Q==
X-Received: from jabeh26.prod.google.com ([2002:a05:6638:299a:b0:61f:f104:408])
 (user=vamshigajjela job=prod-delivery.src-stubby-dispatcher) by
 2002:a05:6820:a78b:10b0:71b:c012:423a with SMTP id 006d021491bc7-71f6d8563f8mr1182797eaf.84.1797414241539;
 Wed, 16 Dec 2026 01:44:01 -0800 (PST)
Date: Wed, 16 Dec 2026 15:11:42 +0530
In-Reply-To: <20261216094143.440240-1-vamshigajjela@google.com>
X-Mailing-List: linux-samsung-soc@vger.kernel.org
List-Id: <linux-samsung-soc.vger.kernel.org>
List-Post: <mailto:linux-samsung-soc@vger.kernel.org>
List-Help: <mailto:linux-samsung-soc+help@vger.kernel.org>
List-Subscribe: <mailto:linux-samsung-soc+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:linux-samsung-soc+unsubscribe@vger.kernel.org>
List-Owner: <mailto:linux-samsung-soc+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261216094143.440240-1-vamshigajjela@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216094143.440240-2-vamshigajjela@google.com>
Subject: [PATCH v3 1/2] dt-bindings: spmi: Add Google LGA SPMI controller
From: Vamshi Gajjela <vamshigajjela@google.com>
To: Stephen Boyd <sboyd@kernel.org>, Abel Vesa <abelvesa@kernel.org>, Rob Herring <robh@kernel.org>, 
	Krzysztof Kozlowski <krzk+dt@kernel.org>, Conor Dooley <conor+dt@kernel.org>
Cc: Doug Anderson <dianders@chromium.org>, 
	"=?UTF-8?q?Uwe=20Kleine-K=C3=B6nig?=" <u.kleine-koenig@baylibre.com>, Philipp Zabel <p.zabel@pengutronix.de>, 
	Peter Griffin <peter.griffin@linaro.org>, 
	"=?UTF-8?q?Andr=C3=A9=20Draszik?=" <andre.draszik@linaro.org>, Tudor Ambarus <tudor.ambarus@linaro.org>, 
	Jim Wylder <jwylder@google.com>, devicetree@vger.kernel.org, 
	linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
	google-soc@lists.linux.dev, linux-kernel@vger.kernel.org, 
	Vamshi Gajjela <vamshigajjela@google.com>
Content-Type: text/plain; charset="UTF-8"

Document the device tree bindings for the SmartDV Technologies MIPI SPMI
master controller integrated in Google Tensor SoCs starting with the G5
generation (codename: laguna, canonically written as "lga").

Signed-off-by: Vamshi Gajjela <vamshigajjela@google.com>
---
Changes in v3 (dropped Krzysztof's Reviewed-by for re-review):
- Make "resets" optional (not required): Tensor G5 has two instances of
  this controller IP: one exposes a reset line to the AP, while the
  other has its reset managed internally by firmware. In v2 I had focused
  on the AP-reset-exposed instance when marking "resets" required.
- Add optional "interrupts" and "power-domains" properties.
- Update example node to spmi@3a1b0000 (reg = <0x3a1b0000 0x200>) and
  include interrupts, clocks, resets, and power-domains.
- Also list google,lga-spmi.yaml under "GOOGLE TENSOR SoC SUPPORT" in
  MAINTAINERS while keeping "SMARTDV SPMI CONTROLLER DRIVER".

 .../bindings/spmi/google,lga-spmi.yaml        | 68 +++++++++++++++++++
 MAINTAINERS                                   |  7 ++
 2 files changed, 75 insertions(+)
 create mode 100644 Documentation/devicetree/bindings/spmi/google,lga-spmi.yaml

diff --git a/Documentation/devicetree/bindings/spmi/google,lga-spmi.yaml b/Documentation/devicetree/bindings/spmi/google,lga-spmi.yaml
new file mode 100644
index 000000000000..8098f79eb777
--- /dev/null
+++ b/Documentation/devicetree/bindings/spmi/google,lga-spmi.yaml
@@ -0,0 +1,68 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/spmi/google,lga-spmi.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Google Tensor G5 (Laguna) SmartDV SPMI Controller
+
+maintainers:
+  - Vamshi Gajjela <vamshigajjela@google.com>
+
+description:
+  SmartDV Technologies MIPI System Power Management Interface (SPMI) master
+  controller integrated in Google Tensor SoCs starting with the G5 generation
+  (laguna / lga), supporting MIPI SPMI Specification versions 1.0 and 2.0.
+
+allOf:
+  - $ref: spmi.yaml#
+
+properties:
+  compatible:
+    const: google,lga-spmi
+
+  reg:
+    maxItems: 1
+
+  interrupts:
+    maxItems: 1
+
+  clocks:
+    maxItems: 1
+
+  resets:
+    description:
+      Controller reset line. Optional for instances whose reset is managed
+      internally by firmware rather than exposed to the AP.
+    maxItems: 1
+
+  power-domains:
+    maxItems: 1
+
+required:
+  - compatible
+  - reg
+  - clocks
+
+unevaluatedProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/interrupt-controller/arm-gic.h>
+    #include <dt-bindings/interrupt-controller/irq.h>
+    #include <dt-bindings/spmi/spmi.h>
+
+    spmi@3a1b0000 {
+        compatible = "google,lga-spmi";
+        reg = <0x3a1b0000 0x200>;
+        interrupts = <GIC_SPI 0 IRQ_TYPE_LEVEL_HIGH>;
+        clocks = <&spmi_clk>;
+        resets = <&spmi_rst>;
+        power-domains = <&spmi_pd>;
+        #address-cells = <2>;
+        #size-cells = <0>;
+
+        pmic@f {
+            reg = <0xf SPMI_USID>;
+        };
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index eaeb60c1e1c2..68d515a382d0 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -11161,6 +11161,7 @@ C:	irc://irc.oftc.net/pixel6-kernel-dev
 F:	Documentation/devicetree/bindings/clock/google,gs101-clock.yaml
 F:	Documentation/devicetree/bindings/phy/google,lga-usb-phy.yaml
 F:	Documentation/devicetree/bindings/soc/google/google,gs101-pmu-intr-gen.yaml
+F:	Documentation/devicetree/bindings/spmi/google,lga-spmi.yaml
 F:	Documentation/devicetree/bindings/usb/google,lga-dwc3.yaml
 F:	arch/arm64/boot/dts/exynos/google/
 F:	drivers/clk/samsung/clk-gs101.c
@@ -25243,6 +25244,12 @@ T:	git https://github.com/cschaufler/smack-next.git
 F:	Documentation/admin-guide/LSM/Smack.rst
 F:	security/smack/
 
+SMARTDV SPMI CONTROLLER DRIVER
+M:	Vamshi Gajjela <vamshigajjela@google.com>
+L:	linux-kernel@vger.kernel.org
+S:	Maintained
+F:	Documentation/devicetree/bindings/spmi/google,lga-spmi.yaml
+
 SMBDIRECT (RDMA Stream Transport with Read/Write-Offload, MS-SMBD)
 M:	Steve French <smfrench@gmail.com>
 M:	Steve French <sfrench@samba.org>
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog


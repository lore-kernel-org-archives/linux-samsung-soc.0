Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798273526;
	b=ZOXwEnRUHPwgl4h6KnO7Ir3vzMqS27Hw60cZAf8TCXHQtsuphfJ3kMzOytkq1y/VyTNP
	 nLrM26ZvWsYdSC+Fg+qYjGyf+1mINCjmvUtP3pZIV04CCYWjvtx70QtuRfFpzf9CY5KBO
	 mkicQYR+pMEg66RX6TfCokY7pcIDbPrn4d5OaPoRu3DtCgDTWnJfVxd/unwWqw4zWJMf7
	 MOj1Ky5uPtdhJgekpjOH8hNJzOHecPjcy2+k0qzw3utluW/A76oO07SRjNx1XtIzRm3JN
	 5EE8dcQqiNgCyuTZMVR2fsEgYMRgeFsN6ylEiVRCZZjKL2uhU7duzzGuBH5A848tRDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798273526;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=T+oFnYa2hcnV+LbzHdLZGetBH4GcY8DPVdcez2cTkmo=;
	b=x0ICEzHEqf1jw84cMtneuj46ZR9D1a3xuCNicNfy3QLd2ONFt0wvlcv8rBiNbYRNCqo1
	 Q8hOSdcr3Z64vfQpoWq1eYVM3a/BfI6uwcUgIx43aPUjAJMhewSh5Y+7i86RkRWJQNQcB
	 dFO7jvhvZ3V4nWGV/7JdWPKhMVxWFCF95MygDghaYbSfFbOwne4WGTg8RIM3yNAEiPw9A
	 R4cL1ip1H+yDShVF4rQBT4tCga2qgVqG3jiddv7p6IQ7+x44hMrN/tst3EN19HLqS1GRK
	 FkmURZ9D6rxTYx5Vo5nUnj1Pj1Dm1W6AuGp4xeBjznJH/rkgXE/TUb797jWp+gPIV8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ZV5k0jmH;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BCCC606A337
	for <linux-samsung-soc@vger.kernel.org>; Sat, 26 Dec 2026 08:25:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3BCCC606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ZV5k0jmH
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c521de65d01so552232066b.1
        for <linux-samsung-soc@vger.kernel.org>; Sat, 26 Dec 2026 00:25:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798273524; x=1798878324; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T+oFnYa2hcnV+LbzHdLZGetBH4GcY8DPVdcez2cTkmo=;
        b=ZV5k0jmHc6OcPGPBMqTilrmfb6wXAOGB2oUJctcOD2B/G/5pfS7lAhWPZWxPxfwOvq
         /r+NxZz/gRFbjB8/xAyq4JPPbobfRz1VBnBkAUxset9CiV0NQNOWlGlmrd+uoXHbW8+g
         XeEL7OcdSPvCkwuTYpYzbU//FIH1cW5z/MXS0vux5V68J97t0vVXUFd67ktOyDAJwGrY
         50J/k+2TH+XvXHpgHntHFpIUJA6ISqslj1awOdmtkkGZolYkUIG6nR2Yxq7KvXJvNje+
         mbVeGlGesaHG3IrsfayNYpnXom5LxOmLOm7PobVhWYBO4wSMsKKxEebqy3M/DIjq14Zq
         3ogw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798273524; x=1798878324;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T+oFnYa2hcnV+LbzHdLZGetBH4GcY8DPVdcez2cTkmo=;
        b=mg8nqALue7YGI1igW1wyaoH5MoXi/w9uCALNi0AiHmhkj6c4X9uLVK7jdekfOLW0oH
         N5Cop3EniTL+f11H+Fbhrrh/7BSFoLKjO7fydGqS8S41C6aQ/1u32hswIkIlfYT9zuhQ
         U3uN7IwUW/K0xLlPk5fh826K/xJhez2CZ+Vc2j5hoaWAUwr2eh4TZmJXBXsbD9aAUrg2
         liN8iy22AQJDQ2kuTWzsFvq9L3FVjm8y3PbiN/c03ekML5Gi4BRjMMzUtg8C2fqPidA7
         edDXgbW6Z1C4I5PTZJBdKvvrJpJSbzj2WoaNtoV4bo/PasM1YTEpSmsJYCwswvcN+KHj
         UnGg==
X-Forwarded-Encrypted: i=1; AL+hErHHBW4efhGZRkCqwnGqEVmVgm36G/K+83zaCYZnmjoHzqtjphITaKhPkluClTUAkTczN69O8HUON4eDqX0jYYuYMw==@vger.kernel.org
X-Gm-Message-State: AB4q+uFncLassmstWrvOJ36W2yi3Mi1zO+AeOz3BC2xDmcZALQQem9gy
	QrBEt6+RqFIjnuqIVgZgy90hiA/FgsmT5x314Cso6W5stLs+fRAoJJDxXfKwdXWN2Ao=
X-Gm-Gg: AZFdTZdPtefpu/F8w5ZSO6eZoG940Tv2nCnchz14Cv/C+n8K4rjBcI4kv+Jb/7xTeCJ
	Wof2D6eY0DUCrfmyxkNtVQBI/ZBI871+zx0aoyEXrNyTVXHcQR44ZST6Lq3Wtj+j/XHgPCdHJFS
	N6cnuJIsFcGLx/upnKfa8g15tZYVbyY9imYdUXP6LSq1u4TXm2jlYM1YpoSsGXHeOQEQH2uUyFk
	IUU/8X9nrdXwAHJQJBGGp5vvx6lsuWRq2dmu1lfLvnUBYlIFrWwb7BRVyq+FpUbb8ENbdKhwOBS
	ex1mJXTgE3Zz5VFzWvisxPRZn4E4S4iYHZk4F1iHunThKCMrfCb0ZvcsGqxNCFZ4otUpR+nCSLp
	4UfO7GEPkoYg473PvaM/tkFxTRLPvzX6S+YP7gjIpmuEAlK7v8w+WZslg9a8FGyJ/NR7B2M8MM3
	HEoLasF+jw7B03xZpjlFi+TIjt5WZIOxqQqJIvmENmjBkTj5Q1TYRrwqb+yApHpWtCEqHsMJZqr
	aoIHPJNI0EsWAlllQygU+R/L6kQt7zb2e3mR+jbYnbABmGyBORrHxvw7jrADNCmiLGYz/BN/3X2
	Lf5wGoaJ+qipKhoLVPasiUlxyzNXLNWSnJc3yDRPG755c6AHSrGz9brV1SFC6CnwAXiHb7A/JXe
	wCnzlK5bjL5g1QSYeJCovoeLgBy97pJqLm1iJH+awwUcRDC9UBHxqTaP7/wLI
X-Received: by 2002:a17:906:478c:b0:c4d:4e5f:b138 with SMTP id a640c23a62f3a-c59ea818facmr874835366b.20.1798273523685;
        Sat, 26 Dec 2026 00:25:23 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65ddd0sm579293966b.71.2026.12.26.00.25.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 26 Dec 2026 00:25:22 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Sat, 26 Dec 2026 08:25:11 +0000
Subject: [PATCH v9 2/3] dt-bindings: soc: samsung: exynos-pmu: split out
 google,gs101-pmu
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
Content-Transfer-Encoding: 8bit
Message-Id: <20261226-b4-gs101-pmu-bindings-v9-2-838d7d490cd5@linaro.org>
References: <20261226-b4-gs101-pmu-bindings-v9-0-838d7d490cd5@linaro.org>
In-Reply-To: <20261226-b4-gs101-pmu-bindings-v9-0-838d7d490cd5@linaro.org>
To: Krzysztof Kozlowski <krzk@kernel.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Rob Herring <robh@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>
Cc: Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Alexey Klimov <alexey.klimov@linaro.org>, Ulf Hansson <ulfh@kernel.org>, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 devicetree@vger.kernel.org, linux-kernel@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.15.2

The google,gs101-pmu binding is going to acquire additional (pattern)
properties that do not apply to other PMUs supported by exynos-pmu.yaml.

Split google,gs101-pmu, along with its google,pmu-intr-gen-syscon and
reboot-mode restrictions, into a separate binding file.

Omit the following exynos-pmu.yaml properties that do not apply to
GS101:
- clocks, clock-names, and #clock-cells: specific to the legacy
  Exynos3/4/5 PMU CLKOUT provider and not used on GS101.
- interrupt-controller and #interrupt-cells: only used by older
  Exynos3/4/5 PMUs acting as a wakeup interrupt controller. On GS101,
  PMU interrupt generation uses the separate google,gs101-pmu-intr-gen
  syscon, and wakeup interrupts are handled by the ALIVE pinctrl nodes.
- dp-phy and mipi-phy: already disallowed for google,gs101-pmu in
  exynos-pmu.yaml (specific to older Exynos3/4/5/7870 SoCs).

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Reviewed-by: Peter Griffin <peter.griffin@linaro.org>
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 .../bindings/soc/google/google,gs101-pmu.yaml      | 73 ++++++++++++++++++++++
 .../bindings/soc/samsung/exynos-pmu.yaml           | 27 --------
 MAINTAINERS                                        |  1 +
 3 files changed, 74 insertions(+), 27 deletions(-)

diff --git a/Documentation/devicetree/bindings/soc/google/google,gs101-pmu.yaml b/Documentation/devicetree/bindings/soc/google/google,gs101-pmu.yaml
new file mode 100644
index 000000000000..9974941af439
--- /dev/null
+++ b/Documentation/devicetree/bindings/soc/google/google,gs101-pmu.yaml
@@ -0,0 +1,73 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/soc/google/google,gs101-pmu.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Google GS101 Power Management Unit (PMU)
+
+maintainers:
+  - André Draszik <andre.draszik@linaro.org>
+
+properties:
+  compatible:
+    const: google,gs101-pmu
+
+  reg:
+    maxItems: 1
+
+  reboot-mode:
+    $ref: /schemas/power/reset/syscon-reboot-mode.yaml#
+    description:
+      Reboot mode to alter bootloader behavior for the next boot
+
+    patternProperties:
+      # Negative look-ahead to disallow unsupported modes. The '$' has to be
+      # part of lookahead group to work, instead of trailing outside of ().
+      "^mode-(?!(bootloader$|charge$|dm-verity-device-corrupted$|fastboot$|reboot-ab-update$|recovery$)|rescue$|shutdown-thermal$|shutdown-thermal-battery$)": false
+
+    unevaluatedProperties: false
+
+  syscon-poweroff:
+    $ref: /schemas/power/reset/syscon-poweroff.yaml#
+    unevaluatedProperties: false
+    description:
+      Node for power off method
+
+  syscon-reboot:
+    $ref: /schemas/power/reset/syscon-reboot.yaml#
+    unevaluatedProperties: false
+    description:
+      Node for reboot method
+
+  google,pmu-intr-gen-syscon:
+    $ref: /schemas/types.yaml#/definitions/phandle
+    description:
+      Phandle to PMU interrupt generation interface.
+
+required:
+  - compatible
+  - reg
+  - google,pmu-intr-gen-syscon
+
+additionalProperties: false
+
+examples:
+  - |
+    system-controller@17460000 {
+        compatible = "google,gs101-pmu";
+        reg = <0x17460000 0x10000>;
+
+        google,pmu-intr-gen-syscon = <&pmu_intr_gen>;
+
+        syscon-poweroff {
+            compatible = "syscon-poweroff";
+            offset = <0x3e9c>; /* PAD_CTRL_PWR_HOLD */
+            mask = <0x00000100>;
+            value = <0x0>;
+        };
+
+        syscon-reboot {
+            compatible = "google,gs101-reboot";
+        };
+    };
diff --git a/Documentation/devicetree/bindings/soc/samsung/exynos-pmu.yaml b/Documentation/devicetree/bindings/soc/samsung/exynos-pmu.yaml
index 5bd39876e3b3..48e48069be2c 100644
--- a/Documentation/devicetree/bindings/soc/samsung/exynos-pmu.yaml
+++ b/Documentation/devicetree/bindings/soc/samsung/exynos-pmu.yaml
@@ -12,8 +12,6 @@ maintainers:
 properties:
   compatible:
     oneOf:
-      - enum:
-          - google,gs101-pmu
       - items:
           - enum:
               - samsung,exynos3250-pmu
@@ -110,11 +108,6 @@ properties:
     description:
       Node for reboot method
 
-  google,pmu-intr-gen-syscon:
-    $ref: /schemas/types.yaml#/definitions/phandle
-    description:
-      Phandle to PMU interrupt generation interface.
-
 required:
   - compatible
   - reg
@@ -190,26 +183,6 @@ allOf:
             # part of lookahead group to work, instead of trailing outside of ().
             "^mode-(?!(bootloader$|download$|fastboot$|recovery$))": false
 
-  - if:
-      properties:
-        compatible:
-          contains:
-            enum:
-              - google,gs101-pmu
-    then:
-      properties:
-        reboot-mode:
-          patternProperties:
-            # Negative look-ahead to disallow unsupported modes. The '$' has to be
-            # part of lookahead group to work, instead of trailing outside of ().
-            "^mode-(?!(bootloader$|charge$|dm-verity-device-corrupted$|fastboot$|reboot-ab-update$|recovery$)|rescue$|shutdown-thermal$|shutdown-thermal-battery$)": false
-
-      required:
-        - google,pmu-intr-gen-syscon
-    else:
-      properties:
-        google,pmu-intr-gen-syscon: false
-
 examples:
   - |
     #include <dt-bindings/clock/exynos5250.h>
diff --git a/MAINTAINERS b/MAINTAINERS
index 5e5417a48d0b..44ec861a7733 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -11615,6 +11615,7 @@ F:	Documentation/devicetree/bindings/clock/google,gs101-clock.yaml
 F:	Documentation/devicetree/bindings/mailbox/google,lga-mailbox-array.yaml
 F:	Documentation/devicetree/bindings/phy/google,lga-usb-phy.yaml
 F:	Documentation/devicetree/bindings/soc/google/google,gs101-dtzpc.yaml
+F:	Documentation/devicetree/bindings/soc/google/google,gs101-pmu.yaml
 F:	Documentation/devicetree/bindings/soc/google/google,gs101-pmu-intr-gen.yaml
 F:	Documentation/devicetree/bindings/usb/google,lga-dwc3.yaml
 F:	arch/arm64/boot/dts/exynos/google/

-- 
2.98.0.rc2.307.g244b56dba8-goog


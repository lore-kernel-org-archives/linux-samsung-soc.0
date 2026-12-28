Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798476395;
	b=XUCY3bthXloYYlEpRxWDcD3aJgpYSc/iByhglV4o1LT+Xx0NPHJOGC1hcfIX4MsXw7j4
	 bcTbazQJn5BhPoG5uZQCgXSU9qPaTuF0zCD536MdTnN7R3/UtBNKZbUQ58etCFYF/lwa+
	 Tu8+wQ33rNhJ3Vsh3FZe7tom6F+mF485iCaWRgG7hZoW+EirFJSXHPODybx2eKB/wfI6z
	 WLdZBR93OCt/O+Dnpdirjlq9+HNZqX1hEdzoTmcAWjqccdZvCgKFdFwq6BFT0Yv4+QKj+
	 iX/HbliHWW0KFzQr9rnQW8+cZTwmxcWCeEKN2CnseVSnS7L/As4a82BVHui6EeoI1gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798476395;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=T+oFnYa2hcnV+LbzHdLZGetBH4GcY8DPVdcez2cTkmo=;
	b=23SiVuS5Nhbb8nhqS2Wg/z4BXS9ch+0lnvA2Mub0HFWZBKgVSpG2KBpvxnbY6lx6MrP6
	 6EYHrsiGkfYGp/LEnyhZDHi/X4cOlqQYkjz5syVt2feXMYD96cjYoPSzWQoVeb3sbzu7r
	 V7Mc1/zvN8T5FiW/P1wqaMTX42jcm9WcR5ndi63iesFpu6/mBCjIwmEAvMfzMPXfKCQCc
	 thJvuVfqsi/5u5FgLCqFqnm48j6Suld4q1AeXIb+Ufh/aGjver6scs6w4+UE304DMnJ7z
	 /LriDHVm1IutY067M9vtr3Ws1/ZhRv53i9KDjfbhpJu82E221dgREBiltYr96XbTCKA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=pjL8GuBF;
	arc=none smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 27554606A684
	for <linux-samsung-soc@vger.kernel.org>; Mon, 28 Dec 2026 16:46:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 27554606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=pjL8GuBF
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6c30ea07359so7629548a12.2
        for <linux-samsung-soc@vger.kernel.org>; Mon, 28 Dec 2026 08:46:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798476392; x=1799081192; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=T+oFnYa2hcnV+LbzHdLZGetBH4GcY8DPVdcez2cTkmo=;
        b=pjL8GuBFHy2FFhqQCzsRD5o29U6Rq2NxQ1lr6g0IwD2Kihiksc4PnchslvGjgD3eWq
         8/7VMevKDGiAe0De85353TQrFUCaGT0x8kFVUn+W7t8kZ6EiNEnp3NSK5jhm2CiFX0WO
         mTycy4/3fu+dfv+2VisBNA+wKXtINqS3ZMx8Bl87JKv4rAA6tZyPfk05GQE6n0fZqU9g
         8W8K/npfNWQM2rbKN9279yLhZLgWSw5vXYVUYW4b2dGGh3vecdp254/vSaWHmsyLCdxK
         rhqdYl+VPL5yNIdYtLz4NkGkiccFCpghknQ3hrOyHAc616kltzKK/AcMS/T+DtfVr61D
         o4rQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798476392; x=1799081192;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=T+oFnYa2hcnV+LbzHdLZGetBH4GcY8DPVdcez2cTkmo=;
        b=Yt+nER/wvfM96ewOBvFRtz7QZ0MPjPzinNGPJOmuYWEqNaN07LoqGfrRBDZe2ClNP6
         sWoRie1bB5G+JND2KV0RWqF9DxsQV4ZweB9auaPuvLJMearaN1XmpdxPGtSwbK913Okc
         VPkWI4egi1eHmCnPCpcpiori5T04ShxlVyK50Q4lCtpcpEneqEEhTw+2qU9mWqrRzduK
         1rKwJLLT7sitlHkGG0RemmtypL7HlvLevkMdhD50eQTO1oiwao3VsYznuK/qTUtb+YOI
         Xp4hHW9+StggwCYm4GfnbFFpP/BQSZh+pIdTPea5DSA+kCL9egaVr/xPAYn/9om6BDx0
         QX+Q==
X-Forwarded-Encrypted: i=1; AL+hErH5S2qGA2dXoeHoGXo4OLoEuTlHzdkd/DQ90TsHCTbNhFgmIHSIMjYLHZQzO9AHqehSO+ILERxbkYcCvZgcdDhl4g==@vger.kernel.org
X-Gm-Message-State: AB4q+uEK9VB4cBeZqzDo5fhBz+OYaVjekxEnD/YP5jRMQ0wRctGepFnx
	NHBN11R/UV/DTYLj2tGuQtpFwkadC7olmaBTxUEuWC4xrS0COlRRdAdjrd0HAGw7olE=
X-Gm-Gg: AZFdTZfh4HWMj3Qxd+ZmZlF76wRosZZezrxuHpCErbgRKrX24X+ZBOYsPQ1PSzjkohL
	ymwrky2HfSfeSpDhlKoIS4DLED5PmC0CvuWPJq83WXotwKkbmLgB9aqk39ysbdDub3wK0TB6tiu
	VJ3dlk8rT/O/BF87bGArDF2tdhZ6ifniKOfREjz1959l8A3gjQIGF/H5NZlhv0ut0AbNS9X55ML
	Pxkli8qk87VbZCjygArqn1863DivkhQcDGpzcXexaJiM6X/0a5E0GBkjrfRk0AGLPdRO3qVu5AL
	bzjp+GlX2lSnvHxyEpClj2isI2rf8J53CYX8Ulnu006Q6GtWY+aXwM8W3PGFrgehNm1VGF82I0l
	+vRGIvR/3GpMJ1JGvErWsdDkrb6YSmeNj58iFyB8b5w6ZCaAo8b8e0adJBRZWAJZ7hpZnVmFH4h
	Z1n/5C7nePqDi0izEDr4NIWpURLxrR8dlWb4y8dSn/AQIT3o8ayjZCUFv0fR8Y//icENDCxb77K
	MeiMOZ5M4V74kB4+IQuMiOkpbhbFXTw0wLHFznwzV3Uzg9mGnb9UNR6pTGgsr30i19HoEGz8jCl
	WZ0stqlZkAkBQK6LagniIhb0qIeai0VnXQ4TZHZZ5uGJz0DGwxprHN0wj1Bu8tD83dFGP5lDA3D
	Ik3yNkuny9yuMspS0+7kKelKNAQO1l/C6sOqnBts=
X-Received: by 2002:a05:6402:c952:10b0:6d5:54c9:146c with SMTP id 4fb4d7f45d1cf-6d554c91fa6mr4670723a12.7.1798476392337;
        Mon, 28 Dec 2026 08:46:32 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d5c4af2867sm4246729a12.33.2026.12.28.08.46.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 08:46:31 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Mon, 28 Dec 2026 16:46:27 +0000
Subject: [PATCH v10 2/3] dt-bindings: soc: samsung: exynos-pmu: split out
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
Message-Id: <20261228-b4-gs101-pmu-bindings-v10-2-7147996543f4@linaro.org>
References: <20261228-b4-gs101-pmu-bindings-v10-0-7147996543f4@linaro.org>
In-Reply-To: <20261228-b4-gs101-pmu-bindings-v10-0-7147996543f4@linaro.org>
To: Krzysztof Kozlowski <krzk@kernel.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, Rob Herring <robh@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>
Cc: Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Alexey Klimov <alexey.klimov@linaro.org>, Ulf Hansson <ulfh@kernel.org>, 
 linux-arm-kernel@lists.infradead.org, linux-samsung-soc@vger.kernel.org, 
 devicetree@vger.kernel.org, 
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


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798476393;
	b=ZlFLp0aXKwwQKdDCX6E3/jB3lPSiPo7nne1AxzYa7xFIDhpTW0HeWltyzBJqt1mGsU6k
	 Usau8RDDD0iedS73Su8dk2ior6rwKKcDWirxiR3xvWN0kLtAEzfLZbkcwbVr7ucSrEkIz
	 WN8o5Kt6Pyk9jzHb7yBTfZN93JDhxgfLyk0hf+4ZBJCyi8g5+WLlMbbAavN9MwTtzfP1T
	 aXlCnqhBWVSfqwWpcBOHMhCFasuO+KuQCLnFQLY/qjSm+/nSVdxRQmYl5kU3i65N64B7J
	 Ep3keeLiCNoSZTI5mPBZkmGjxZHR/utzdONM3jY1oDIgyrQ87hzWZ89tZvbjaCS3R3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798476393;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=OKFRc6ztCSTp6M7OFCT2zIKA8qvTbYUh96bVpwU8qdI=;
	b=o33vqGfk7nv5H6gI5Qr9JMwJQemR0XhB47UNkgxMEPKSzi+2R+xCXddl+LZjmmMr49av
	 IGfZ99HHMjyem7d4ZZattViPwlsVlEftz3vMexZkaccRGoDpsKcooh0OAKCOM00WuXnN4
	 btZLstaznauH8y6zwJ8vQLdLJIePbRaJ4GtKTiYE1OOtvE+65vnfvviP32WCE/DGjHzoR
	 eGpr3QSUE402D4e3VSN22SbsG/kyL70Ktb1Qr/MRsoqz6yXphDlqvj7O//1AW+ytWh2d5
	 zXIkpFrDfnTTqHL1yevJYjHHxwMrfD/4vOw+4JFKsoKMpENH4B+JxeJJ7kNPBjFA3wQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="X/eq3/yH";
	arc=none smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1898F606A687
	for <linux-samsung-soc@vger.kernel.org>; Mon, 28 Dec 2026 16:46:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1898F606A687
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=X/eq3/yH
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6d6133ee1c4so4101009a12.3
        for <linux-samsung-soc@vger.kernel.org>; Mon, 28 Dec 2026 08:46:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798476390; x=1799081190; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OKFRc6ztCSTp6M7OFCT2zIKA8qvTbYUh96bVpwU8qdI=;
        b=X/eq3/yHiAC8ozJCFBzBP/TXHrAS4NvirHo7RnOU+7V56x8nPXyCgIOCi6VUm3dg61
         8i6UDyyV0QtbWQA6PuTBzlI5VTxyH3d0/I3FxVtLIcvCdhCbFr30Yl0N21JEtyNIM/jw
         T2d+Aac0haCX9UL20D0XodlNqX316Gj1UwSvguK//oWH0q181jsSPbd6XN0giXXX3az6
         4wSIWYrg6yPsyvOs9Rqd+E6jCpnIg/Ztnh/zRYArkvJW0G1F5wyX2OWsmWVlVot+dYKy
         grW2tTPREOfRJZknWxsoI7aUJae//0uIK8YGcefP9EYFVwvFRQYIJKHI6Fdo6FysU0hg
         afQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798476390; x=1799081190;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OKFRc6ztCSTp6M7OFCT2zIKA8qvTbYUh96bVpwU8qdI=;
        b=WwgBK6HxfYilLpJLH6Ek4M9icFw/48E+kQG/6CwVhC1h7gjqwRNi3YVQDzHfryVAtx
         7aqK7UWfYq4OP+2mH+6m0CO0XeGD60cUiTaf8EyCPOQhsiXwhpoydrSAkUK/w7g64en6
         8pQB0SXxxtH/XQpJklZjPFPzFlO5OU8MWCb0cTOJgwx69ZB4BOo7GWVcNmw3QX6CR3t+
         j3bLvnpiOQ3REBJL0UXmsHQihnEkDnpAarPY0nW+vTrhNL9TUa/AmrVYrjl6JYWzw89i
         iM0pN7Um6a8DDU2XqjOqVE+7cmJMkJdCvwAC6Pif10Fde2R8YyouYZ9Vl2fDuLOW0fo7
         V72Q==
X-Forwarded-Encrypted: i=1; AL+hErEkDlEXchTlZfJOxPhkNY740sFLHbKcwjwQ0iNU+0Qn5kmv+a8r7iIgdiXQYBo2IeTktebveGHJBnunwnkM7JhfWg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFdoJcG4rh9YzWZD8HOpUijvOMDZj3oufEh6zm9n1uGgxPTevMk
	4sXbPEz8Z++MbrDzBeu23UTFGhJoJoIpKRr8VgvzUXD/TQoN8EMWSPCIjP3SccsefTs=
X-Gm-Gg: AZFdTZcdfJ0py/TSYO+nhZ7jc5ygrAbZaClgnn8GJ4xbYWSbUilL82cDep8sI4H7ZQi
	nbIQjcN5af/28TXYIax3ZJSuzJ+8xYOPFAOXdCEVYSnoF5/FWZhWIIdTAT9tYb+fgF6zMRxBp68
	RdKxlAffzLOAbaSGpRGXOa47NmkjSH09QAzdgW84onNnwRq9vW9/LFfd7e2KiCCvfdsmfWV+JZc
	2HiCJfHa2jBcLbb1cGDL9xRthw/7x6FsproY3MwX4qU1Hi6gYcnFyF2fCLEMhA5u8G0X8tijMrB
	jaFzVXmltDIGnU+UEcZCy4A9ziB0CPANMfxIgy6SqiR5iumLsJCv25C/eSzKbY14aFhATfq1A12
	FCMkU9gG6LbSPBjakn1K5kGZ41G0EU8ZmGbz27I95RQ5u9GVd+qremFA9EGXNTn9NgeKR2Awtmv
	YE5P1ySZE3+P+ureNaOxDFIyE6spkvWhATFSzMZTDLWHNx0rbxlQnJ/i1+5JG1kGKwCnD/dvhKC
	rxlIt5VXHhZTB3in4JWaczY3DxgyZIWJ65nNEEoa2Uq8gn48HJbTn+AfjH1Mo4LbYH8dGUeikQ+
	uQHgX4NAlcIgy6Rel1mm08NXh1ikTIbsz3Nd8gNGyPNyLhyqA+FV80eEw5BX0xvV26cFu3XNSfF
	bbDKfJSfCiOmBCoSMvn+zTojOfIEjeeDuPi3KXCE=
X-Received: by 2002:a05:6402:3643:b0:6d2:5323:921e with SMTP id 4fb4d7f45d1cf-6d300084ebamr9616318a12.39.1798476390524;
        Mon, 28 Dec 2026 08:46:30 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d5c4af2867sm4246729a12.33.2026.12.28.08.46.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 08:46:30 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Mon, 28 Dec 2026 16:46:26 +0000
Subject: [PATCH v10 1/3] dt-bindings: soc: google: add google,gs101-dtzpc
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
Message-Id: <20261228-b4-gs101-pmu-bindings-v10-1-7147996543f4@linaro.org>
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

The Exynos Distributed TrustZone Protection Control (D_TZPC) provides
an interface to the protection bits that are included in the TrustZone
design in a secure system. It configures each area of the memory as
secure or non-secure.

Reviewed-by: Rob Herring (Arm) <robh@kernel.org>
Reviewed-by: Peter Griffin <peter.griffin@linaro.org>
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 .../bindings/soc/google/google,gs101-dtzpc.yaml    | 42 ++++++++++++++++++++++
 MAINTAINERS                                        |  1 +
 2 files changed, 43 insertions(+)

diff --git a/Documentation/devicetree/bindings/soc/google/google,gs101-dtzpc.yaml b/Documentation/devicetree/bindings/soc/google/google,gs101-dtzpc.yaml
new file mode 100644
index 000000000000..263d04af4e06
--- /dev/null
+++ b/Documentation/devicetree/bindings/soc/google/google,gs101-dtzpc.yaml
@@ -0,0 +1,42 @@
+# SPDX-License-Identifier: (GPL-2.0-only OR BSD-2-Clause)
+%YAML 1.2
+---
+$id: http://devicetree.org/schemas/soc/google/google,gs101-dtzpc.yaml#
+$schema: http://devicetree.org/meta-schemas/core.yaml#
+
+title: Samsung Exynos Distributed TrustZone Protection Control
+
+description:
+  Distributed TrustZone Protection Control (D_TZPC) provides an interface to the
+  protection bits that are included in the TrustZone design in a secure system.
+  It configures each area of the memory as secure or non-secure.
+
+maintainers:
+  - André Draszik <andre.draszik@linaro.org>
+
+properties:
+  compatible:
+    const: google,gs101-dtzpc
+
+  reg:
+    maxItems: 1
+
+  clocks:
+    maxItems: 1
+
+required:
+  - compatible
+  - reg
+  - clocks
+
+additionalProperties: false
+
+examples:
+  - |
+    #include <dt-bindings/clock/google,gs101.h>
+
+    dtzpc@11010000 {
+        compatible = "google,gs101-dtzpc";
+        reg = <0x11010000 0x10000>;
+        clocks = <&cmu_hsi0 CLK_GOUT_HSI0_D_TZPC_HSI0_PCLK>;
+    };
diff --git a/MAINTAINERS b/MAINTAINERS
index 89e33ec33fda..5e5417a48d0b 100644
--- a/MAINTAINERS
+++ b/MAINTAINERS
@@ -11614,6 +11614,7 @@ C:	irc://irc.oftc.net/pixel6-kernel-dev
 F:	Documentation/devicetree/bindings/clock/google,gs101-clock.yaml
 F:	Documentation/devicetree/bindings/mailbox/google,lga-mailbox-array.yaml
 F:	Documentation/devicetree/bindings/phy/google,lga-usb-phy.yaml
+F:	Documentation/devicetree/bindings/soc/google/google,gs101-dtzpc.yaml
 F:	Documentation/devicetree/bindings/soc/google/google,gs101-pmu-intr-gen.yaml
 F:	Documentation/devicetree/bindings/usb/google,lga-dwc3.yaml
 F:	arch/arm64/boot/dts/exynos/google/

-- 
2.98.0.rc2.307.g244b56dba8-goog


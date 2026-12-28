Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798476396;
	b=O5jSOr2Wr2/hM4RA+1+bPENxrrCiZqfomu6CoZYHy6h/82ur5BoTpMFcphztv1Cmj3sN
	 vEbfgJIQOwGHQVuTR4KklUbFDMo8k/6VMFodaw9qUDEgfhKXl3360wT/2BpCmYtGcWXs8
	 QlMjGTBN92ggsvLFT67uvrr4pJpaZNSKUC4/4chwNtorv8M0lh3u2vbpFEF+M7yzsXyCa
	 xLODCEcf/8QbnKvABCbz6Mw1TSUkm2YL15wHgBo5lSM9sf9y4OXlWkGvSVxRVNKnTfRrw
	 Ni0ilDX085yYOuqcj+AQOAeXSGvs0QOMNhCML51xisnIUKYxQ0KNfAnddWBQn1Lrtkw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798476396;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=C5MjLP5TZVeJ7uExk832vG6OXpwqZPWEfjB+fBaED+w=;
	b=3C2nue4LLThKH2VdF4REa5paibjY0rtR0xvlaSBN/vDEIvjppBvo7ByJtyNxdYqeqgkq
	 /tiG8q6+yB/guGvehdDl4r+Q8LAR9WsqCHjR6VEWx8yLvVdlK906Bj4J9NcmQNDeMYlTs
	 I2AfueUnzdGkPSZKdLh8ettx0SOEnO+sqSETwYiWnGIu47ePfRZ3uXKyoNnelRTzGW9Of
	 kE4lOoY1rPZEWffx9SmYB4iPbNKTCvFNp/8BdgAB5gu1nZ7DihqkhhlmBb01PVzuGGpgj
	 9ZKatmTywRwTs/DZFLqEUgk6NDZr7aMmSmeOU4Wj5QJwW4w6R7I/8qQVj/3BHsfNg2Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=yhZtGBqc;
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2AF0606A689
	for <linux-samsung-soc@vger.kernel.org>; Mon, 28 Dec 2026 16:46:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2AF0606A689
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=yhZtGBqc
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6d0388e5a53so8641826a12.3
        for <linux-samsung-soc@vger.kernel.org>; Mon, 28 Dec 2026 08:46:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1798476394; x=1799081194; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=C5MjLP5TZVeJ7uExk832vG6OXpwqZPWEfjB+fBaED+w=;
        b=yhZtGBqc/0tKONmsRevYvXA0XPpF98PJWXGdmPnktlths9hrF1fGEGZhC+aiVOUSWm
         l/wRNTNdXMOs6z3fJMusa4/dH7DnT+nuTl1eq0Szoc85PxvHPLdpkzRBfEsAmWi+aNaN
         9BYlcVCazpbuADbrCeHzN8sWv/zWk4kBhAcuSftk+9WzzOqs4WL2KbDuMKxkYP2A4DEm
         V57IUL0Wgxp53QU26Vviw1iU90Uz6zhIJRHsly/p2McfZFhZUARgVjVrPNC0rovcYgur
         Jn5VtdodITwtPw59TeNOY/pA1Uz3uL62xKkmAJy9TTH0fHN+L8AlL9Q5RkOsZT8ASHBT
         GZFQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798476394; x=1799081194;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=C5MjLP5TZVeJ7uExk832vG6OXpwqZPWEfjB+fBaED+w=;
        b=v7Zj5L3CMFliofQNrGT/QgNyDcSlzuoEmRAbnQSiKqK66k+jeBLsGKi1Zx1oQAX7es
         VdlbRvGyAOdK10gkB4kfile42XDLXo/JZ3s9tp7YmGd5R27MEhXjn3WurXP/PfBHRnDF
         5O39prx1UNRyz2vIUfl7jlRxE6eLSv1sCQtIWLqbJ4MwgBTZp3kqTtksVqORxjpy/E6s
         I1tthlznlyNBpvWF+th82poQQOcfZvXa7pEsnIChtHPQUhtmpLJcP927Oq7EvuLYmfRX
         bHxOHRth2718CuYTy5pwmL+pdcp8HIvlbZUNLJ36earSoQ/ucxVXSdIt1Bf/YIxPaMcI
         V5Bg==
X-Forwarded-Encrypted: i=1; AL+hErFGwD7uJJz+DUmfyb/ZvhzSgphkFSr0YYi7ZCcuxi3eUOUGvm+m93x5Q/xC6Xi66YT9WOzDY4EydbuzE5HbBcVdZw==@vger.kernel.org
X-Gm-Message-State: AB4q+uE/xC5drXO+nUJVFS8pGvWt2XoIILf9oqtVKwszyTTepd++DFZM
	AyXlrjqG28GpfaqT4SEv0rXtM09+9XuZxRWx8kffXiXJETDHMk6Bk6Cy74qi69jTMqk=
X-Gm-Gg: AZFdTZdJYYEbkjgql08PVCszcfYZ7oXjhksP5+TO0zCn28zqqUJMwg5wfCaJj7/wfeS
	rNIiJieUfDiUYFVCpqJ4sR7hajRHcIMXqcAxPQxoRhLIh2DQ+lOj+Kui8X4HcUdnCL47CHrxsUI
	Wwxq0M/njAp84mPhX3c9B849Yd8NmlH91xpD3e4lAxD7tUcl3mfnrLtCJVOEePoldn7fDkeBeAg
	YPFB9kE0yqZJ1v+/ZZTj1xUMMXmxmtIBL+fV6KsEX8EXL2ehkO0f/b1q3o5I2NRpjP9dHYPIYs/
	X7NacnfZlEByXJT72reQTr1ATgRj47RDCE+kF5idD9kxxBwPvxfhcXq6bN0gleqFaPPufKSjr6T
	LBZ2PEgTzJIP+qRY9MjNJbYtHuUU996+NnacoEAdrMx9BfFbrCNfqXAV/MqGBV0x0ABcrHzK1Nn
	MXhGWngT5OLmPc74N/OfeGwN3y+ecMYq84KUbK2n8FhPNPp/DnmZB/L6B7H6m3HUxRvQ6Vwgf/D
	JhnaXv9qYQuX5jNSB/4wu0LLLJmnXHInYbXU562g7hB9EcDOHh/w7zloyrIaK+ujZHsMKw2XDs6
	H5UoopPHGXch41UPBsqGkMshVrwxqDaATuGyD19nas1jPjJyXDKY9SCmIzWdDmzFn8iaMOpAV2R
	Gnx7xqocgaOIt08PXbvfmAkNdrZA9KATjevFoal8=
X-Received: by 2002:a05:6402:916:b0:6c6:e89e:ad13 with SMTP id 4fb4d7f45d1cf-6d2fed38233mr10687231a12.13.1798476394179;
        Mon, 28 Dec 2026 08:46:34 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d5c4af2867sm4246729a12.33.2026.12.28.08.46.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 08:46:33 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Mon, 28 Dec 2026 16:46:28 +0000
Subject: [PATCH v10 3/3] dt-bindings: soc: google: gs101-pmu: allow power
 domains as children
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
Message-Id: <20261228-b4-gs101-pmu-bindings-v10-3-7147996543f4@linaro.org>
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

Power domains on Google GS101 are implemented in the PMU and should be
modelled as child nodes of the PMU.

Allow power-domain@ child nodes (requiring compatible) and the
corresponding ranges, #address-cells, and #size-cells properties.
Conditionally require ranges, #address-cells, and #size-cells when any
power-domain@ child node is present, and link them via dependentRequired
so partial bus properties without children are also caught while
existing GS101 DTS files without power-domain children continue to
validate cleanly.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 .../bindings/soc/google/google,gs101-pmu.yaml      | 62 ++++++++++++++++++++++
 1 file changed, 62 insertions(+)

diff --git a/Documentation/devicetree/bindings/soc/google/google,gs101-pmu.yaml b/Documentation/devicetree/bindings/soc/google/google,gs101-pmu.yaml
index 9974941af439..4b48da7f1fbb 100644
--- a/Documentation/devicetree/bindings/soc/google/google,gs101-pmu.yaml
+++ b/Documentation/devicetree/bindings/soc/google/google,gs101-pmu.yaml
@@ -16,6 +16,14 @@ properties:
   reg:
     maxItems: 1
 
+  ranges: true
+
+  "#address-cells":
+    const: 1
+
+  "#size-cells":
+    const: 1
+
   reboot-mode:
     $ref: /schemas/power/reset/syscon-reboot-mode.yaml#
     description:
@@ -45,11 +53,47 @@ properties:
     description:
       Phandle to PMU interrupt generation interface.
 
+patternProperties:
+  "^power-domain@[0-9a-f]+$":
+    type: object
+    description: Child node describing one power domain within the PMU
+
+    additionalProperties: true
+
+    properties:
+      compatible:
+        const: google,gs101-pd
+
+    required:
+      - compatible
+
 required:
   - compatible
   - reg
   - google,pmu-intr-gen-syscon
 
+dependentRequired:
+  ranges:
+    - "#address-cells"
+    - "#size-cells"
+  "#address-cells":
+    - ranges
+    - "#size-cells"
+  "#size-cells":
+    - ranges
+    - "#address-cells"
+
+allOf:
+  - if:
+      not:
+        patternProperties:
+          "^power-domain@[0-9a-f]+$": false
+    then:
+      required:
+        - ranges
+        - "#address-cells"
+        - "#size-cells"
+
 additionalProperties: false
 
 examples:
@@ -57,6 +101,9 @@ examples:
     system-controller@17460000 {
         compatible = "google,gs101-pmu";
         reg = <0x17460000 0x10000>;
+        ranges = <0x0 0x17460000 0x10000>;
+        #address-cells = <1>;
+        #size-cells = <1>;
 
         google,pmu-intr-gen-syscon = <&pmu_intr_gen>;
 
@@ -70,4 +117,19 @@ examples:
         syscon-reboot {
             compatible = "google,gs101-reboot";
         };
+
+        pd_g3d: power-domain@1e00 {
+            compatible = "google,gs101-pd";
+            reg = <0x1e00 0x80>;
+            #power-domain-cells = <0>;
+            label = "g3d";
+        };
+
+        power-domain@2000 {
+            compatible = "google,gs101-pd";
+            reg = <0x2000 0x80>;
+            #power-domain-cells = <0>;
+            power-domains = <&pd_g3d>;
+            label = "embedded_g3d";
+        };
     };

-- 
2.98.0.rc2.307.g244b56dba8-goog


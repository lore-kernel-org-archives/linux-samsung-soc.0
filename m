Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349468;
	b=MHPmVMlQtfLO8eJWn4FY+fPeqkh2xMReeTsNctF2BpAIklyL0sGAkBCkhK2lWznYAZMo
	 4INZuLij23IQacK36dPW3bCQksy3tiUMpZjqbLHvdtcLubvs5Hqijk9KBBWf8SNZJ5vlS
	 JKSHihieoOH7Sn+TjrVCpsVm+BxN1r78x7Vsnzxzpcjg8myPeNSNEKzfQopqNYmXzcuty
	 YpgiLA9h4ohrNUdD596iLOhmrYVkTaKs7Qgjwj/q7JaUD5vMvPf6KUiA9dfkODsFzKUjx
	 KC3NN9fnFkCrg3rQNiqNK1P0i1GFJNMkx4cYTtmUc8N0QtAcclEd4686eHVEoP5r/kw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349468;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=/86KGqokVkEGRJAuuu5IiW3937vHIjXg3saVH/lG5tk=;
	b=yPb/7wrEGwN60ylT2x04od9znVpNguCEpwnLpkCGffJcyN3HqTOx3dRs8OTCMCNUoGPG
	 78QbpjIICI24nDtyzTFZdAU9KbeoxHGZqO0PuHXFPMOGoL3NEyxq4TvJ98tE71GOrWFIf
	 0hGI37IqBLtitj+jkDS06J+LGuYkJ6n33ESYbaI9CO+q8Qz4Z8GHJrkOsZX2Uv/R5ZzuD
	 5KTadhhtBAayp0QNj4LfaAlfuruPghs877an2fbPA7ff4Zi5EBV5miO0Iq7JPuu4RHqmG
	 XKyZl3caJDmxGwDbVnw8G5RFwwFAoFy9irfAv+eZWDpX8mdltYSAkUOXpGdMtXga0tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=x2pUXhm4;
	arc=none smtp.remote-ip=209.85.218.51
Received: from mail-ej1-f51.google.com (mail-ej1-f51.google.com [209.85.218.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5B994606A68E
	for <linux-samsung-soc@vger.kernel.org>; Tue, 15 Dec 2026 15:44:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5B994606A68E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=x2pUXhm4
Received: by mail-ej1-f51.google.com with SMTP id a640c23a62f3a-c526cd606f0so145318366b.3
        for <linux-samsung-soc@vger.kernel.org>; Tue, 15 Dec 2026 07:44:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797349467; x=1797954267; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/86KGqokVkEGRJAuuu5IiW3937vHIjXg3saVH/lG5tk=;
        b=x2pUXhm4k4lB/nYB8OZVPGXzDPAd7e10uNjcb5ecrtKNUDi2xK1kHwSmLiU5uTY+3p
         DPLIsS5WJ1/4eVWzvHLRtl/wbHrvaGI8LfXB/ur1pVT9OeAs94Y8sGAJLnd6aWp8POpp
         gn0XsCf0pS8LaH9o4NEv22Tc4iO6rS9iu4SnIw0/EkAUgzGtc8ITU94n7MMf0NM2XDl4
         VEXIcy2vdjxidlF6AbxVnAq4BkMVWGYUX3zOcI2FbbO4bN/7bEvPu6g4oq+7dnuFa8Fb
         pLvmXAQWPtTVgiC6J6udT0bkJ+RAVzv16HGapsbEbqihMLsAJnrtYNLfR058sbAsVTTf
         1v+Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797349467; x=1797954267;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=/86KGqokVkEGRJAuuu5IiW3937vHIjXg3saVH/lG5tk=;
        b=GXBMwfXBrbTOHMM8oBCF7xzrJrfdI7LO90b9e+cEktrEamuTLBk8F2dHelE3BWVOJw
         bVgVIyxST3Rzf4MUYpZxo3fBiTS7cMjUcQ9XbeKzHGcZaEeJJwbEYdFVV2ImfYLcFIqd
         jKPCBxHpvUboqIKXfQ6tlmq21bHxKUywpLeC2ZwDtlxPlFiTDwTzYQPL6C8wLA5R6900
         jvzsW4nizo5tiWO+9gJct7OZauqyJlyTh0zVik2f9DzsOjnL5YoZ/IVfx/rCkODPAU8b
         mu/KkZ+ciurJWyKHrI6ZMauFHNsl269Oze4Qr34hFGynWAk+diXiZH5leX3JZsXGsG19
         A53A==
X-Forwarded-Encrypted: i=1; AL+hErGGIWa4aKFYZhpHSJavDDziLUr0H4dncvi72r9GrwrlinL0FsT3LQYKHHgGdRozQPn1FgzXvSamc5xkq18Rm+Okcw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHV0PohjAAbA1FfSclozfRg7ILw3DTqk8jUq0wpu9RvMKYuiaAe
	vfiOv4+ue2xxEul1CGmWG91H60/tvJ4K6mcZUXkBBI0f/LY50oJzlJd7iadSsw4CO7Q=
X-Gm-Gg: AZFdTZf2tPvDqKZFDecpeFRLDqQVTXxke5ZSkCvpkayypSa0KaqMGA3BdL/rkNcEu29
	vKPo3MDmMO4ht/a9oVsTDBLpRL907/IuqDA273PcRHXnHGCMLFSdHTrqMceL8zXrIgQOzH8BGT4
	1xU2KcRbMG0Mjl2Hg6XWjN2u2FRSeSwD+qhRyqeMvQdzPwQmIjYvwWS6+JYyjqBC4YX4yrI+xDX
	omVfwmjEbz2VvwazS/rLQUgu99kdQ84nQspUqy9v/L9TjTMzuWHVRD3M21ixejfpMXnVjk4fdAW
	imxzmuN13+YTzlVRCZXLDdlrIgDTmIwauuQCb7wbsnlfFripyrh8pP3FIQQSeUjoLDfVIJzLM8R
	H1NklPCnmXRBG8Spgoozm6P4gUe6tRuqD60eVukulpyiou4VbXTU+0NGDFAwdgMjte/nXrVRbuA
	Uy5WjbQtcaqT1tAZYecoSAjf2VZlIhVFp1QqvxWDRGfwVFNeuAdGbmyVVmyfof/MZ0OUei896dC
	0Y9fhfATZjkOHvV7r6RYDAjYW3f/u8rlN+eFA22d31/ZEhTGV3RlP0JVVJANAwSNwxSpEnnl5/9
	YTh/SjgDGw7SmnQISDsuXW+cJm/X7vEArSNYkdrZ0Df4kqrDlXAXsdgZuq2hr8JJ7B40a9DRbi3
	MPZZrNvPmT+Q3yiDWU+QPD1LXqz65FjdF1fggNnw=
X-Received: by 2002:a17:907:2d29:b0:c2e:317e:d711 with SMTP id a640c23a62f3a-c55f3971ba4mr768620966b.27.1797349466858;
        Tue, 15 Dec 2026 07:44:26 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783eeccsm74907666b.39.2026.12.15.07.44.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:44:26 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Tue, 15 Dec 2026 15:44:13 +0000
Subject: [PATCH 03/11] dt-bindings: mfd: samsung,s2mpg10-pmic: Add meter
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
Message-Id: <20261215-s2mpg1x-odpm-v1-3-4e28d6b77caf@linaro.org>
References: <20261215-s2mpg1x-odpm-v1-0-4e28d6b77caf@linaro.org>
In-Reply-To: <20261215-s2mpg1x-odpm-v1-0-4e28d6b77caf@linaro.org>
To: Lee Jones <lee@kernel.org>, Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
 linux-samsung-soc@vger.kernel.org, mfd@lists.linux.dev, 
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 Vincent Guittot <vincent.guittot@linaro.org>, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.14.3

The Samsung S2MPG10 PMIC includes a power meter, covered by the
samsung,s2mpg10-meter binding.

Add the power-monitor child node and extend the example.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 .../bindings/mfd/samsung,s2mpg10-pmic.yaml         | 29 ++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/Documentation/devicetree/bindings/mfd/samsung,s2mpg10-pmic.yaml b/Documentation/devicetree/bindings/mfd/samsung,s2mpg10-pmic.yaml
index 0ea1a440b983..7c1815c64063 100644
--- a/Documentation/devicetree/bindings/mfd/samsung,s2mpg10-pmic.yaml
+++ b/Documentation/devicetree/bindings/mfd/samsung,s2mpg10-pmic.yaml
@@ -30,6 +30,16 @@ properties:
   interrupts:
     maxItems: 1
 
+  power-monitor:
+    type: object
+    $ref: /schemas/iio/adc/samsung,s2mpg10-meter.yaml
+    description:
+      Child node describing the power meter.
+
+    properties:
+      compatible:
+        const: samsung,s2mpg10-meter
+
   regulators:
     type: object
     $ref: /schemas/regulator/samsung,s2mpg10-regulator.yaml
@@ -76,6 +86,7 @@ additionalProperties: false
 examples:
   - |
     #include <dt-bindings/gpio/gpio.h>
+    #include <dt-bindings/iio/adc/samsung,s2mpg10-meter.h>
     #include <dt-bindings/interrupt-controller/irq.h>
     #include <dt-bindings/regulator/samsung,s2mpg10-regulator.h>
 
@@ -95,6 +106,24 @@ examples:
             clock-output-names = "rtc32k_ap", "peri32k1", "peri32k2";
         };
 
+        power-monitor {
+            compatible = "samsung,s2mpg10-meter";
+            #address-cells = <1>;
+            #size-cells = <0>;
+            #io-channel-cells = <2>;
+
+            channel@2 {
+                reg = <S2MPG10_METER_EXT2>;
+                label = "vsys_pwr_modem";
+                shunt-resistor-micro-ohms = <5000>;
+            };
+
+            channel@b {
+                reg = <S2MPG10_METER_BUCK8>;
+                label = "vdd_mif";
+            };
+        };
+
         regulators {
             buck8m {
                 regulator-name = "vdd_mif";

-- 
2.56.1.987.g2ec0ab4260-goog


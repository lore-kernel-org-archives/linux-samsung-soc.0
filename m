Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797546849;
	b=JowXV5UwJ36uAXHot2MFVp0l6Io1AHIEsdhJfTrBsNuC/nG4SGehLDuC9DSBZw4kGB5d
	 8m+icaw5q/vKGcdERxXxH1dj9fa6IVjoIl4pb/zBmSwJiwlrqyTqgwcerWfaSQHgrOe0S
	 2p0jvft6UD74FYaIPId8XNxnG6CNEyIlIbT7gdl85ftqUyW16bpytsLtWDA5KW1cb6E+i
	 yfblZngK9OjQ5zvAy2VgIJwdaOkuerRwazT50ghT+b2J4cF1W7H1P3k2arQFL+JikuTu0
	 wKoj30s4fzTznFkz6301NiPDQBAUJij/LJwZ0+/5ld0cHi2Ibafiqo1++FyvkyCrj9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797546849;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=fI6MBUSalyXrnCV//QOeUI/MW694bt0UxIwlqqPVKQM=;
	b=oVOoMTQt35rC5qRpz55qoHTJ6VBcagxVsBLmFx8MSDZVJH97eOqPL16L5xSHZefKGtZC
	 oIw+N/p3qe8dzrfm6D1oy4xVzwXHQuSH983MlOVpWRkQZncI7yj21CIhmLjdYAy6e2JvR
	 ASh4DEcTzCcfrXoLVeYPU57ZMRxV9dJGeXpIUv/7PyHQenIx4ZLcu4Qat2ZJRHAdenkIc
	 sLHzbt7hYW4K7C08up/bQrQ0Il4gftK8kstd5L9zHPihytxymdG4Inq2vVYdUzHeP9XH8
	 k97yixyvUl3pnxL6r9EK3luzZTzguHwgGRrRkoMZjZDDmFdBOc9EwkqQLUbyiG5qnwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=BGeiJ8Mp;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DBD0606A681
	for <linux-samsung-soc@vger.kernel.org>; Thu, 17 Dec 2026 22:34:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DBD0606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=BGeiJ8Mp
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c56bf0629c1so14224266b.1
        for <linux-samsung-soc@vger.kernel.org>; Thu, 17 Dec 2026 14:34:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797546848; x=1798151648; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fI6MBUSalyXrnCV//QOeUI/MW694bt0UxIwlqqPVKQM=;
        b=BGeiJ8Mpqp1XEEl/OtC6jZAXvJW12yYKXDTQBCkQCRuk8BgEbWeG2d+9h+J/LjbSQ4
         36hHOfc+2PqwLMqYXrtISgAPBBe1DJ6WiScXYRa6ARuHypNds9CcWvjXOB5Q9UEgRISU
         BG9h1gbIY6TS1NR/iT6z9/H/AtkTqL2KmS2e/1TZXPK2RIfD37NEfP0hWRXbS8F8p7JX
         FGon+NtB4i3AbODy6b2jFr77SDjlcp/JxBAcV8hutE1dT09Ci1EA/s1Iz1DJmu23uiwZ
         FDNsoPzn+undTA2w4WEf5JWrn+nHO3SSpno6bD1p2pIFmJLSN9xXL/nJr6XVdxgcskPm
         Ig6Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546848; x=1798151648;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fI6MBUSalyXrnCV//QOeUI/MW694bt0UxIwlqqPVKQM=;
        b=LuF2MajqQlG822vRC6BOw33PY4mlIu53/+UVkWMZnQo8//j5nbCIDvkiSFGob2A/jp
         GSZv6mKMv+Htj4pEfA8klqxrfeXMoLMuY/rjpL1oRnOVReu14qrpijrWv9jAq5j9F6m9
         WUpw4Fe+HneSDywfiWXJqLyZlB/iYjvdSZlVazozQJ0FV+8F/Y27qf+rvR6EnOW9FhLg
         HZlpHRfScaih5RDkOEcY1r31d2nnu1fjWvPLu+yK82rre3hZLBTvOSpGvzPgl6qcfMvV
         cGfEafbQoCQmRefXhNSvwus5Gv+TdA0OKvkU/vPZj50qe0qwZIOe2iHHFgOa9hAv+ihO
         jGuA==
X-Forwarded-Encrypted: i=1; AL+hErGZnsKYybJBkKq2NST+ppYBaun4oVz2cqxTNgxnwWk0I+Ji1Y/XwSlbExeYi6p4Ia9J9ZbxWITPu2//x9cBEujxyw==@vger.kernel.org
X-Gm-Message-State: AB4q+uF07u7JBy8OgHYrqajY3/ne3jg8Uc4cOr8QfXtR8w15YxG3yxaE
	sIIwTSjAFcUUGRjViTSZD+uuwsM1O0KgM5EEEr1PwJc/5o8QaInuzmBmj6tv4TI6cvY=
X-Gm-Gg: AZFdTZcSS8CQ7cE6ZSBFq2ImljT0v+1qO7qJPpRgA4W81ZrhVkaDEGrVA0Y8sDzM8Uc
	N76wF4UGbyhaDW63khihB/oDxz8hggj79lB0sg0q819EooIMIZpLE5GHzfxrb5ouUVCyeKTKiSi
	RW5eopqC/Y24rcLqsWp6ODsvqDqqstGkkEenGmhVka0LBp14vXzmSt/UyK1MO0ivLNUmtEBATMi
	5IfUhUm51qZngeCEBBfIpc9A5A5f8VNCdC2fn1TIjPiusDM/TE/pRaYJkKQWXGXr1gVO4IUhiCY
	8/6Q6Dm6XVba7rp+2/U4BIs0eICvRSZoRRqSiSHExFtrIoTn72rJzcgOWBZtxYwnnpkrA0pmOg4
	JFEiXhjr4glCMc1zmY0OnQbPbOc1hLJ6gOAAsx5405wRFk3eIsJ+CGal+XfBKJk6CCvUMxDPPa4
	eOQSbhFLFe2K8qJ98YCQO1I3hIEDzWro/tieVnAQaXoa6FLCHdirodtK3uT4E+tlImfC2/dYDbD
	96P7jpPsNLI8Hkg5QLISjO2j1rPljuSj42qW1SgAGSTybPJO1me5OqtCowqE51o8Gn1anlUW8n4
	Ly7aBj27ZHjMORO0RkCzLJCgbNuwZsm87OZz81ub9FydyQ1tyE0w5C9FqbcEnwzyCrDxxx9xnu2
	a1suHKXOA0B8W8Q2XV8mJxPXLtPt2NppfKp5Jw0E=
X-Received: by 2002:a17:907:7291:b0:c55:a2bc:f847 with SMTP id a640c23a62f3a-c56a3071b53mr254688666b.0.1797546847989;
        Thu, 17 Dec 2026 14:34:07 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cada4esm219559566b.4.2026.12.17.14.34.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:34:07 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Thu, 17 Dec 2026 22:34:03 +0000
Subject: [PATCH v2 02/18] dt-bindings: mfd: samsung,s2mpg10-pmic: Add meter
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
Message-Id: <20261217-s2mpg1x-odpm-v2-2-662d53412758@linaro.org>
References: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
In-Reply-To: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
To: Lee Jones <lee@kernel.org>, Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Joshua Crofts <crofts@kernel.org>, Juan Yescas <jyescas@google.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, kernel-team@android.com, 
 linux-samsung-soc@vger.kernel.org, mfd@lists.linux.dev, 
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 Conor Dooley <conor.dooley@microchip.com>
X-Mailer: b4 0.15.2

The Samsung S2MPG10 PMIC includes a power meter, covered by the
samsung,s2mpg10-meter binding.

Add the power-monitor child node and extend the example.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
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
2.98.0.rc1.299.g237ac43ce3-goog


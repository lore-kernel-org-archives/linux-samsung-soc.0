Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797546850;
	b=vb9NwD6BUB+PnbCQC1Vx3Dxo7cubxfLioIZ2iCjy7XjYX3oG9DV26Swr9B7W61fJv7OQ
	 p9UJCeVRkjkGjcZPXe1pJw+L3mKNvvSPaKYiZIkX47ha12uhv8L+vGgAbE/tVIOSK+MgW
	 2KxzMnqOQz+RM1KYJZqykNYsZmJ1d1S8Y9Nh7JsCxj1TST0syUwoNakSGCe6tgRZIyqfy
	 0nIQfK2x6nGEO+/V4TWrR85Zmw/o4ELvq7SiV4OBTKQHZWyG84/AehRJSK3OhP2DmutGb
	 iUQmCNAqbd8w954wGulxcboHod82XCrqhDwM9T1heJ70SdKRcTTi5xepSGOhNC9bFDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797546850;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=iJFMhT6EX/6Fu7yf8X6MiAu8cuov6/RPU/9Q3Jhu9Jw=;
	b=mTSGiH0Rfmo2jAmnJ5E9sYNrum9aG4dGi+ZKe62c5sM38aG26y75ydhmEhFZ7RwNoAXT
	 ZzlahtUkIdEFIP1eDwNN38LJs3rsq6og1RBA2kSEET13jYAJR380m5m8ne5uSInoLJFDc
	 prrogd1V1cEOhaEOw1Yc2/DxAV/ByBsuWk/d2Sda9gtsHS7fFQ2kr2+6Y4pKcJx2UP2kr
	 l7fHhijv0TxpQKlehpNhDrfEmq36JDrMZ5SYPeZMBdDxCiLxbduIuO24SEdhEwO4u0J4o
	 ry5ghnJbYoobXNvUd6kiJFHBBRcktkn97PsQNCSGrXysxuoCwZHtOfndNPNiBUDRl1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=nzCKYlnt;
	arc=none smtp.remote-ip=209.85.218.50
Received: from mail-ej1-f50.google.com (mail-ej1-f50.google.com [209.85.218.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E11EF606A680
	for <linux-samsung-soc@vger.kernel.org>; Thu, 17 Dec 2026 22:34:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E11EF606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=nzCKYlnt
Received: by mail-ej1-f50.google.com with SMTP id a640c23a62f3a-c4d28f75d62so200997166b.0
        for <linux-samsung-soc@vger.kernel.org>; Thu, 17 Dec 2026 14:34:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797546848; x=1798151648; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iJFMhT6EX/6Fu7yf8X6MiAu8cuov6/RPU/9Q3Jhu9Jw=;
        b=nzCKYlnt6fmOVk56GrTeJMWvkYhzvfj1GZdT7FFDHRhxUe8dJs+fFKb+VFnG2q1cSY
         dI2yVD5Zkcx3ulMbd2n4TCXVio1iqobUbZVbmRt2AiKbF6gxO9lFYpdkGcuT7nzX3M3X
         5V6693fCDJ5wMYjYeLLX+WY4r04IJsFo3Igcuz+xIwK4MyqBsH8vAFoJK1t+o1DMnqk1
         yrEmGrF7my6qYChfFc226NIy+4BJd0uNY+87TVnJwuBGhYKSRSi+4hIYK3fzD6QLSkny
         hRi4nAJVI2Z/i93Y0iFxAlyCa4KvHYVtn876Q2og6lReJ0x0J4YfhWEasF7U8nA6QyTC
         d50g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546848; x=1798151648;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=iJFMhT6EX/6Fu7yf8X6MiAu8cuov6/RPU/9Q3Jhu9Jw=;
        b=kI2y+2qrXUHSNGWMo8eHqsygpDEsBK5TmQPfuqbpBDD13wJmUP5s7DoWlDuG9st5tq
         JHQX46GCedVavOR/VhchYsl+Vy7W1sSd8fFTIEWxSqP4lsj6E4AQams81zzc/Y9P3mKE
         BiTAPp5QY5GMjUgmF/cmco4bdbKZyEqD+Fg7GcMSZgG6aYR4K+grnoFEb9GC+tUH3uTO
         ZA4RgrMWzaDW3E1gC9ada8vRVkEaFcxiJXGEnP9a7mJdTm9pM9nEsr9OaeP4JHbf/Km7
         PKDC5FDJQshP5gE0GaIZFSUTiEBpwdVDClQw8uX9oQRGlfNqkC1YH1ax6p++qvLLwY0d
         6+7A==
X-Forwarded-Encrypted: i=1; AL+hErF1OrnO1JtzjdBiIw3FtHcRWSQvtFWsoPecrww1t6DEOARUcVaGRhLOfgqEckhEBCUdCApjPxgqB3ccyHUXXMxT7w==@vger.kernel.org
X-Gm-Message-State: AB4q+uG+eap2yI1JMY0f/IxixCzQow1LCQXMXBoxhVwc/85EfVLUhoi4
	Zh3roDnJq1pdP3fUVu0TmIWUbgGCGzphCjKS/cK7TPvfFxR+5VGyOm2vMXDsBnwHgZ0=
X-Gm-Gg: AZFdTZf3Bm9Tu/EZuk0kgBiB1hkmAaZ4Khg2jmmyu1baERxrahbM7Y7iaW77AH+89ha
	W4Ey2SYcGSJh+dmKu9a3suOKdclmgviQUXOLOdd5wopvU+iP3CxE7e0Dccia8OfivlDhTMFR/LX
	dwb7+QxETrgF+GtJBLTYkPpXYaIj2Axc9YWGLpq8zXJ9Dx/kVqt5y/lCAXXU+WWWOxpIU9UUSsD
	MAKFQD1yYL9Mahq9xnF7PE1iFe9qEUxCXCyoHE9TcXcJrY1U4x0jm7WqdEfFpHywHCT3SmRPrtO
	yocXYdqduOImm+C0ZDKDm/jDTpe3VdLPNW8/D4B0UnN4HbRhR5lfUP9zL/Sn3KMagG0ptBKJCOr
	yB/cZL3jsCItX99NmQ/iXN29SuA1OD4nQ9b9P0N88ScV3ieyyCph7JZyp8Y/w+ArB4aCgI/YPII
	i7d99HZHmslZhhRQKuV+QPDq0vd2tA/dCCFUm3E/KpG70i6tbuh+O/+Pz9cfvcgBZut6rLcJDLC
	1rSEEDiqWvAc63doOgBytgQXlckgEh79NkGQL+USLYKa3YYqXHWofrtXkKLe5eKknXmoWob9uS2
	BgHqUBJVN6CGhVpqT0trp7GLyVbKdYviFHGpLwNig/2GPA+/9r/nZ2q2o5HHCzA3uRmF2x0LQ2D
	sbVke1lIJwhilUIq47x39rOjXljCZ+7zoDO5p8Cw=
X-Received: by 2002:a17:907:9344:b0:c55:8b4f:6245 with SMTP id a640c23a62f3a-c56a3789da0mr227986066b.49.1797546848454;
        Thu, 17 Dec 2026 14:34:08 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cada4esm219559566b.4.2026.12.17.14.34.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:34:08 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Thu, 17 Dec 2026 22:34:04 +0000
Subject: [PATCH v2 03/18] dt-bindings: mfd: samsung,s2mpg11-pmic: Add meter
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
Message-Id: <20261217-s2mpg1x-odpm-v2-3-662d53412758@linaro.org>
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

The Samsung S2MPG11 PMIC includes a power meter, covered by the
samsung,s2mpg10-meter binding.

Add the power-monitor child node and extend the example.

Acked-by: Conor Dooley <conor.dooley@microchip.com>
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 .../bindings/mfd/samsung,s2mpg11-pmic.yaml         | 29 ++++++++++++++++++++++
 1 file changed, 29 insertions(+)

diff --git a/Documentation/devicetree/bindings/mfd/samsung,s2mpg11-pmic.yaml b/Documentation/devicetree/bindings/mfd/samsung,s2mpg11-pmic.yaml
index 62cedbbd9d8c..625b01ceaa9f 100644
--- a/Documentation/devicetree/bindings/mfd/samsung,s2mpg11-pmic.yaml
+++ b/Documentation/devicetree/bindings/mfd/samsung,s2mpg11-pmic.yaml
@@ -25,6 +25,16 @@ properties:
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
+        const: samsung,s2mpg11-meter
+
   regulators:
     type: object
     $ref: /schemas/regulator/samsung,s2mpg11-regulator.yaml
@@ -64,6 +74,7 @@ additionalProperties: false
 examples:
   - |
     #include <dt-bindings/gpio/gpio.h>
+    #include <dt-bindings/iio/adc/samsung,s2mpg10-meter.h>
     #include <dt-bindings/interrupt-controller/irq.h>
     #include <dt-bindings/regulator/samsung,s2mpg10-regulator.h>
 
@@ -77,6 +88,24 @@ examples:
         vinl1s-supply = <&buck8m>;
         vinl2s-supply = <&buck6s>;
 
+        power-monitor {
+            compatible = "samsung,s2mpg11-meter";
+            #address-cells = <1>;
+            #size-cells = <0>;
+            #io-channel-cells = <2>;
+
+            channel@1 {
+                reg = <S2MPG10_METER_EXT1>;
+                label = "vsys_pwr_display";
+                shunt-resistor-micro-ohms = <10000>;
+            };
+
+            channel@10 {
+                reg = <S2MPG10_METER_BUCKBOOST>;
+                label = "buckboost";
+            };
+        };
+
         regulators {
             buckd {
                 regulator-name = "vcc_ufs";

-- 
2.98.0.rc1.299.g237ac43ce3-goog


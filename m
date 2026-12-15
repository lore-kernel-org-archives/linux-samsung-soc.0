Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349469;
	b=bcH7zoKRQkQ2DQb3ItTFhwbWpmKjTj1yHEyHyFQxUPhj+++xBQ/JSVAfx2+id+gT8gVk
	 IMGU/T+1culpZQgjM5ZY/AwrV416jCB+WCfOSJtduRE0JTuife26Rm6k3ZK7kGtFrkDl6
	 eg3dVktL86hGMUMJnL6XzKkqu6ny3saGwK/yTNsEC9UFCITBVGsb+AtxxIsw98GIgpwTH
	 w/3OM6zuQYix62Bgkv+g3imiz/0UOhcjMdZDj9eVa1LC13qBvOtmKLYe0PzGSf4ma3Pl4
	 mQVx1cZHBgjm9NyfQXM4KO9RiL6ZZ++wXOfMHM0cAm80meaIfaG77wky/RHn5azyRbQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349469;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=fRLbgZS2uoeK+fkl3z6lII15qrhTmC7ovw6Cnf+hp7E=;
	b=k4IrBSQTU7SyeQzg9kpbbeWZYNepsyxUK8aZnRK0wqIXFnlrfIeXM1yzwUs2P9ZUnWmg
	 nqL6lXJI6M83GjUEiPbRBPgUwQhD148ofdMpP86XuVfTL2IiYJTaxe+8SucCkN3U5WI6Q
	 Pj0QYRkC4md1319RGi04zxd71/SWBFEU/iqy1RTiqnhupux52IFBiM7uPi4iZ8biMnQd9
	 ZDGR5lz5YAZlfNBLRvMgt9BorQGlg2tS2YMwLmD/XLwlLHQFTgRsUBGjXr9Eb3wNrI5Pv
	 n4Xi7reqpRXQxlogJA+Ex8fsl+vIo4HlfM4zufGjASj30s8FgRt1ChJzhvtYQHQy0lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=V6YQFlf5;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EAD76606A69F
	for <linux-samsung-soc@vger.kernel.org>; Tue, 15 Dec 2026 15:44:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EAD76606A69F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=V6YQFlf5
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c559e9bf774so128796866b.2
        for <linux-samsung-soc@vger.kernel.org>; Tue, 15 Dec 2026 07:44:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797349467; x=1797954267; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fRLbgZS2uoeK+fkl3z6lII15qrhTmC7ovw6Cnf+hp7E=;
        b=V6YQFlf5Jg966upkSkiqGfcjGQ9AzkKVvbyYBU0LvFibGbWYua1/aCDZi3Rg1WkC7i
         SvVku30DlCjxtWSYtW471esMEfQ+RTaqaUfNnPWCvoIEMSzSj/FlclZTarAByUZw0c2K
         KE7gW4EuZc8iXKDfDsgwuAgUl+nAElvbjZ6bnlqLo7YkMmT2LdyiNnPMNaET2uyBOrz4
         xXRtH2Drs4yxeWR721D0ZOoHN1vyJ+IyIGSAcxOxngfGO4BxxXmhq6t2KDo5aPTZqbrB
         6iwbvubeC//0yB9xB52pVwpXCltkRF5MrELad867vMOt6pkZBHhrA6HXIqfGvZXUUYrY
         eGBw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797349467; x=1797954267;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=fRLbgZS2uoeK+fkl3z6lII15qrhTmC7ovw6Cnf+hp7E=;
        b=qR0R4f6TOAkS+2/jan+1W7wvx7urJsv6i/cHE0/ZxArz0BpEKFrqF+3+CKbXrS8mcE
         h1L3twBhgiY+Dm4colNbaZqcRm55BOVKG7ZKDCK1zsziIW6SnSF0vyhYXWPetq3aGbXA
         UYp7RQsqfnIjaJBSiBLrNYUAg6bvEq/bZMj/fo1JxpauQh+sM6NTP+fvdPMHJMma7HWA
         vAWYFb8SiCOcvZyShlSnRzqYfrju8LoIcEioa7w7LpXrUL+mmoDVcNYYfUy4dGBT4aVO
         89rKvTwdJWFajSf4IFbrBgzUcfsLPfM+zXJFWx0/LxDmqPgLNPon6UYJ6IabN7LScR4L
         oKjw==
X-Forwarded-Encrypted: i=1; AL+hErG6n4xUEHZ7zpjST3G2jTjPzT0zVjERDQ1nKZXvP5LT6hqLBGzYvxaGcki/3DoK1XIrXoVLQsr4yaAFl8fU856ywg==@vger.kernel.org
X-Gm-Message-State: AB4q+uEXoDUrFlKVEr7DbvwLpPRhYX9f6XKBrEEQM5r0OYFQad7WeJea
	SryeECCOzM88sS/5TY8EP02V9WV+6L+JUaN+GcL52UWbCVZdz4zrvLbvbGEnn/OoxYk=
X-Gm-Gg: AZFdTZfWVmfYh4lv+NGbdhDwqtJx+P4DbPglQXIA7O+r07bjPdbsZCz/UuCpwPUAzNx
	tAAMtwKu9jclL2V5BvH97msnhCsSLDgLJsJoR3jDx2QcFY6dSHrDR/ugJz1tphyPngBfCGQ6eUX
	tBYZvfY04joEo+qmChsDNW0VVMe4TWletTu0xyOptX4tM1y+9HVIses+rBW1LetIuAtgWJ38b8o
	lUelr4n0sD+ZJczAB+VhHEluJLqinymaxHgAdVXJL7T/fKgI7rNhHXTg7oWi7Tnzyx1a8veV9s3
	22j9jFpzOvBuS6r3k/BOkRwft5nJW71+kaBp0T8aqaVAgUV7XOGt4zrvaUzqbIQhG8frgn6++dD
	oojwTvmc4idUqpGF0Ltjq6Q4SK7/Bx8vRB7PU1UGtqsJV26B42aucaqNU4WdeAR2ZA5899GFfjL
	5I4EwhJmus8nymD4wb4FlydNNdKA0FoJbyXZzl3tfc4hTQiHG63v8zzQaYMAzVxfKzRu8CbFCQ0
	JSgMyja4T+rc34KLWN0bNLGgmXjk7jwRCxQN4Hwuyq5d5Gpw5yHxdi+KxpISpHT8C8hr9brf46W
	U6dSCC99pt/W61g5B1omGTHJW5SWUhJ0lzHpK4In4sD6QHgJiXZdQWMa9y5azrW15GromVAz7Cz
	nvOV2RR8iJIySFifrN4KU6Th8lg271Be1NTTYCmCn
X-Received: by 2002:a17:907:3f18:b0:c51:5589:355f with SMTP id a640c23a62f3a-c55f363fa8amr693691966b.5.1797349467393;
        Tue, 15 Dec 2026 07:44:27 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783eeccsm74907666b.39.2026.12.15.07.44.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:44:27 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Tue, 15 Dec 2026 15:44:14 +0000
Subject: [PATCH 04/11] dt-bindings: mfd: samsung,s2mpg11-pmic: Add meter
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
Message-Id: <20261215-s2mpg1x-odpm-v1-4-4e28d6b77caf@linaro.org>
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

The Samsung S2MPG11 PMIC includes a power meter, covered by the
samsung,s2mpg10-meter binding.

Add the power-monitor child node and extend the example.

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
2.56.1.987.g2ec0ab4260-goog


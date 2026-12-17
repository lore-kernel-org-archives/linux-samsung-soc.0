Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797546862;
	b=WA+sU4mlwzGnR9tcuCTF0V+3zdLDz0utkfzHecuSd+xb03kCYgs+vv9aGVzSqBq5oT46
	 sc86qWKSKnUZ61HR+j0PvDf8zf+4R9ASagbRfY7Q2YYTQDrLPI2LhM4NMwCRMNlhpbXav
	 hnKXpbOCHWjhq9cEDYvSnfS/SDcxe07OjggzDCWH2HDy9bAurO0V6ecmNcmeznibpGw+T
	 oPGgX1qW/dgYsU95hh0ly3pTlaRjlbszL0dVGsoIv/BBDVMNZEULprzXxX7UOXbX95/xf
	 eokrOY3vqTHWphl0qRuKhjBl29YX2BCwSVCvJrwslEwNiKXTJp9KuY2NP1ovvT9zgrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797546862;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=TG5tYtsC9MGhKLyVNM0aEiqJ/IS0lNn6VUAYu565lY0=;
	b=SKMpPIDQ+VoKXd6uK1oxWXx35CBe7rxA8KAX4+qF3byNRFt78b3dcHjmI6QVn6sRYlaJ
	 LkGVy5Bw62Zu7NxihRJZGJFHbR1DYYFmm666MnTFy6HVaMH575uEhrtCaT29AqvAzQG6m
	 K9JAw6oVo4WmjXysScGN/OWFsqbJhvJmK0QnzTlrPd4TBSkKCXOzbCTOk4KYXGyflC8g4
	 kyUGQ1eDlgBXUXDWc8OQkzbs5g4zzSgPwrvBZ4ezYufVYxTgYxlepkeIUn3hv6RQtIG2T
	 6W1tAdjaSslIYGMaQTZTX3nMLd/w39n30zzktdtWqoAScoFLw39ljvvONbsmip3fsVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="WiIkkMU/";
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59FCE60A260D
	for <linux-samsung-soc@vger.kernel.org>; Thu, 17 Dec 2026 22:34:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59FCE60A260D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=WiIkkMU/
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c567956a12fso237905566b.2
        for <linux-samsung-soc@vger.kernel.org>; Thu, 17 Dec 2026 14:34:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797546861; x=1798151661; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=TG5tYtsC9MGhKLyVNM0aEiqJ/IS0lNn6VUAYu565lY0=;
        b=WiIkkMU/1vPbddZpISGTS/on8QZbkxSrdr367JibnX9+nBd+MndwevRxdVmIRl4tL4
         hWHIssBAjG+knriV6zMkKSX434Y9SiPs53DKp12ApD5Y25cEjhFNvqk0ZvKTBwCVG/E6
         bTFSR2gmYrx4jlTuxI6oN8BFV2j2GHx+A1ydjgLGdIkeIyaEBRFRKnWm4aPV/xAXx8zZ
         yBH6oVxzBK0WliGIOKnCZKy7XbpV4C00jwq2tY0x7La5RejijxErJyI57dGPXuojWijr
         7inWJHezFpSLn2bLHfU7WNv4i0X8uNsaW6aEAaM/GSmUGLaiSWNXod6P5d8PvzCK/xKD
         o1wg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546861; x=1798151661;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TG5tYtsC9MGhKLyVNM0aEiqJ/IS0lNn6VUAYu565lY0=;
        b=pPSbyt5vhAU8UVpqGG1NwWiylwYiVJmsie1rci0dlKMsAzBWS0XoCTexfYMk99DtWJ
         BhJRcD/vcdDDf++uGA5sDsg7u3wPFY90e5KBePdU8uE5L6gpDm9I5D6Iuwinf8JOhMDH
         KmyPxQjJWZymilv1NiPxjBVgBh5GwCPEVIFsTV35Q6LpMT7dyirwzihmM1qk1vmN6RzK
         guN5F5vJRFh06tx3tde4SjA/PE0QkTVUk6FXzefNWHr8NVK1+U3qsJ8Yv4H7nbZZTcjR
         HEjQLju92NXZ+u0lRrD6hFB3qw1K/4k2/RH8EylcP+wj4QYr0DSbe8ZSpVouCzbd6tUy
         ML7w==
X-Forwarded-Encrypted: i=1; AL+hErEQCO1zg52e9rmbO/x+ubw2TckjLwYvEqb+jzvYa8oL6yTi2XgpokOA+NRcA6J7hsL76XaKjQvgaYD/lFZfsuRR/Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uFtfbd4lfYr53Khd21SyZcatuRvgInsX7kx5UldB3OIBh39yx8V
	8zFvtAtx667OqvwTsAXGF0Vo2hWQ9wa96ygjKgAodlaM0ir7KAAHfPHo3HFP40Kox68=
X-Gm-Gg: AZFdTZd+05jLkWQP9q2m9CcbzdBqCNVSNxRyusukknOgtA0er1JrgH40Cd0cdE8mJdO
	2D0rFFzrWo5drcfNXRzhaHU+ZcN9xCSalvpe+2uKH12hX6ZOxb16k3KJ4CFDSVeMEAqbjzOIwam
	WYbJysQgWoRBpyEK6NoToaYwuALIHClgYwQTNR7seHfc9LIwfsPfLO+9V3WMPT9n7+X+tPJJjC3
	DQbiL/cOuNygLsXRygxDty/9PQGadOK/F6mJwcjqRMZcSSfJL/z/aN+1iaECcK8Jns/bJjPPdYd
	DwFH75n+srsmKz9Dsqwwek+rGwg0CVQULNYKEtNSfClKGwnvPaDvyf4o+oRJQ47Pw8qpLkEyAlG
	lpf63aLiOojUzXoBP/ujOFEqsDn9fCBkt1X7WnEPcqhHok+gbS+3u9bCwO2CV4L4nWt2a677WYj
	FbOzcZorqhv9WpIdnf1dJpA5E9Cho1kYA/XEr5CmslFhae3ojwPkhTUKx/KIEvC7hwzfJFKHB2L
	Pa338gpQQnbiP0tx+psw+Qa2nDY0yD0Tudrb8C/SSOd2TmDhZTc5HCFnW2PhSM3+jjeBfvSQ5to
	jbOJETQ7c/nGLmQM+FkPvgP5VamdbcW9VbxFGbfEVp29Gcq2PGJ8r9CkFwOTIT0QXOS0BR3gvia
	tbfEsB9NFw6G7InatwlKlacLaziQS90mQK9WvQYo=
X-Received: by 2002:a17:907:948e:b0:c55:a79d:3ffe with SMTP id a640c23a62f3a-c56a36db3bemr244543866b.27.1797546860886;
        Thu, 17 Dec 2026 14:34:20 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cada4esm219559566b.4.2026.12.17.14.34.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:34:20 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Thu, 17 Dec 2026 22:34:17 +0000
Subject: [PATCH v2 16/18] arm64: dts: exynos: gs101-pixel-common: add
 s2mpg10 power hwmon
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
Message-Id: <20261217-s2mpg1x-odpm-v2-16-662d53412758@linaro.org>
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
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.15.2

Expose the primary subsystem and external power meter rails of the
S2MPG10 through hwmon so standard tools like lm-sensors can read them:
vdd_mif, vdd_cpucl2, vdd_cpucl1, vdd_cpucl0, vdd_int, vdd_tpu,
vsys_pwr_modem, and vsys_pwr_rffe.

Add an iio-hwmon node referencing the power and current channels of
those rails and the voltage channels of the external rails; the fuel
gauge already exposes battery voltage through hwmon. The power, current
and voltage of a rail carry the rail's label; lm-sensors shows them with
their units.

The S2MPG11 external sense rails differ between Oriole and Raven, so
each board defines its own iio-hwmon-s2mpg11 node.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 .../boot/dts/exynos/google/gs101-pixel-common.dtsi | 30 ++++++++++++++++++++++
 1 file changed, 30 insertions(+)

diff --git a/arch/arm64/boot/dts/exynos/google/gs101-pixel-common.dtsi b/arch/arm64/boot/dts/exynos/google/gs101-pixel-common.dtsi
index e6d6e0c90bb6..775158855fec 100644
--- a/arch/arm64/boot/dts/exynos/google/gs101-pixel-common.dtsi
+++ b/arch/arm64/boot/dts/exynos/google/gs101-pixel-common.dtsi
@@ -65,6 +65,36 @@ button-vol-up {
 		};
 	};
 
+	iio-hwmon-s2mpg10 {
+		compatible = "iio-hwmon";
+		io-channels = /* vdd_mif */
+			      <&s2mpg10_meter S2MPG10_METER_POWER S2MPG10_METER_BUCK1>,
+			      <&s2mpg10_meter S2MPG10_METER_CURRENT S2MPG10_METER_BUCK1>,
+			      /* vdd_cpucl2 */
+			      <&s2mpg10_meter S2MPG10_METER_POWER S2MPG10_METER_BUCK2>,
+			      <&s2mpg10_meter S2MPG10_METER_CURRENT S2MPG10_METER_BUCK2>,
+			      /* vdd_cpucl1 */
+			      <&s2mpg10_meter S2MPG10_METER_POWER S2MPG10_METER_BUCK3>,
+			      <&s2mpg10_meter S2MPG10_METER_CURRENT S2MPG10_METER_BUCK3>,
+			      /* vdd_cpucl0 */
+			      <&s2mpg10_meter S2MPG10_METER_POWER S2MPG10_METER_BUCK4>,
+			      <&s2mpg10_meter S2MPG10_METER_CURRENT S2MPG10_METER_BUCK4>,
+			      /* vdd_int */
+			      <&s2mpg10_meter S2MPG10_METER_POWER S2MPG10_METER_BUCK5>,
+			      <&s2mpg10_meter S2MPG10_METER_CURRENT S2MPG10_METER_BUCK5>,
+			      /* vdd_tpu */
+			      <&s2mpg10_meter S2MPG10_METER_POWER S2MPG10_METER_BUCK10>,
+			      <&s2mpg10_meter S2MPG10_METER_CURRENT S2MPG10_METER_BUCK10>,
+			      /* vsys_pwr_modem */
+			      <&s2mpg10_meter S2MPG10_METER_POWER S2MPG10_METER_EXT2>,
+			      <&s2mpg10_meter S2MPG10_METER_CURRENT S2MPG10_METER_EXT2>,
+			      <&s2mpg10_meter S2MPG10_METER_VOLTAGE S2MPG10_METER_EXT2>,
+			      /* vsys_pwr_rffe */
+			      <&s2mpg10_meter S2MPG10_METER_POWER S2MPG10_METER_EXT3>,
+			      <&s2mpg10_meter S2MPG10_METER_CURRENT S2MPG10_METER_EXT3>,
+			      <&s2mpg10_meter S2MPG10_METER_VOLTAGE S2MPG10_METER_EXT3>;
+	};
+
 	reboot-mode {
 		compatible = "nvmem-reboot-mode";
 		nvmem-cells = <&nvmem_reboot_mode>;

-- 
2.98.0.rc1.299.g237ac43ce3-goog


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797546865;
	b=XVwty8ztNcuurrL/bU3qc/Q3cCU73zOzZxCpRHj+t5mQgeJi1gVmjfXldkvSWRVXyA1G
	 7mn+lWWD/W73zHLivBqH7sLM5k6zDk0iJNimbCZ8np0lhXE8i6DuavFt17jheF/n2P9dG
	 EMAb+2utV7hk8YwkP04exFHcI54FJQrep/vc6u4Jm/UjckgJL+GfkMJ5h77EoaJqHtEMq
	 Vcwh1Yg2KVRvUtoX3SeGLxc92rcNT6jGcKvL8fH/fR0EP5OUoFfn/xWSzuQdAe6JD8mVA
	 ccOeex3D8ZXge1NlqJVl5zomkvxzz9AlKQ32nRofLFF7txbzCopY/1n1+4dYO2IbG1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797546865;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=jNnk75Hm7Wcaz+ZNvre7Ps6y3m5TcE9RcR28XGig0/8=;
	b=Ek2KIR3lcrRQU87rE3987/1JtsJ0KldrwVqz7d4AsclHQbzG0lFjJJRGlh1B4kjNBSjY
	 3vL5MfFg7pyNV/rsnP8/EguDALkI6zqUlBRsE61p4YG+LEx/LLJ7ISvn75shN0DWNHDuq
	 HMrfLhqFTv5760eWuhV9DD6ZePiMgYPid8iEZASf+fRGYeSuhsDPVwF5W9gtALhtyClfg
	 LB0HE0amUJ2gZlFWML5zvdowC0vKy4uQrqb+0xmTe0H/6FLLNF2LwtCbdR+530290fHQQ
	 cBevmc98d5pB0uhKMHwYgLa9OAh2Kn/aGiVINDB6C8x2PfUWxADpHIgZTxGyftahZMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Qxvq3TLX;
	arc=none smtp.remote-ip=209.85.218.46
Received: from mail-ej1-f46.google.com (mail-ej1-f46.google.com [209.85.218.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C878860A2631
	for <linux-samsung-soc@vger.kernel.org>; Thu, 17 Dec 2026 22:34:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C878860A2631
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Qxvq3TLX
Received: by mail-ej1-f46.google.com with SMTP id a640c23a62f3a-c521de65d01so223856666b.1
        for <linux-samsung-soc@vger.kernel.org>; Thu, 17 Dec 2026 14:34:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797546863; x=1798151663; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=jNnk75Hm7Wcaz+ZNvre7Ps6y3m5TcE9RcR28XGig0/8=;
        b=Qxvq3TLXzZqgJGUZVz12a7A2noEcjE0Hz3WmDc01KTSOS+sR0icfbYJSY1FjsojdNK
         37hZie/IzfEIE7LVx6yGsWpzH6YZKDQ3JuT/PrelTG7ZnvFIHtEC50jFG0a0q9cPWIBX
         74iG0dAeDnsZuljhFs1ewY2IwsQfxlbFnic4Mq2PHb1LQ/SpgMVXESsSeoEuafLaezvC
         rDVq+O+md4D0w3H2AUX7vXgzzGmjpJ3YayQvONHXfFqKivxSZuMEGWxOKtkkYlsUmT4w
         InB8hGdsPL01gQ3As4jOkC7QxBnOVZF2jie3dvkClxtHz4nDMGnfxSO0VOq/7wTD0gGY
         c8Dg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546863; x=1798151663;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jNnk75Hm7Wcaz+ZNvre7Ps6y3m5TcE9RcR28XGig0/8=;
        b=L/AxmvvzKoZL1Gdl2gxe/Pw0lrks8PU4jE/OR6r+uDsPec6yD6JY8X7sCmp8+dkA/u
         FXvInPhdJ1PvUdAGx9ryiwE1SnJGE0D8/Aqcg3ObHjLqOPoQERlwqy2HLd9gd+Sy+GE9
         tL2vocgv3gWRTk7e8sodhux7El93xE2G3IPxfntL/FldeCGRmWGNUiQ0ZniZXxpwqM0z
         PNlwiviaesNSUzKP0g9QVwQF0U4K35aliqPVB9lFys9WtC0aVbb3L0jIF+v3etMKzMoz
         RQY2ZL+9BHhwIB61ug8hW3wUEtT0DAn0MstJYP8RUEeFtBbHvGWskMp7K1ydaBrgNz98
         VmvQ==
X-Forwarded-Encrypted: i=1; AL+hErFGneKvJmgIqGRVLWFFGLVIcC4KcguinglMEKdNzh2BtkUMW+oTFN8z1jpFXWeYU41vXCEW4+Z7989l66OS9jRnTQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGRK1/d8v0XxyNaHk+F2uaRjjd4gC3L5uxr7/QIB6a1rLVHZGBt
	KBwZY2c4buZwSziN69NOVs5dsWK+r5Rh6JzDoIqP7j18fBpEuhQL8V8+Rdk2r46JZ3g=
X-Gm-Gg: AZFdTZdKAQ6gxHfWJeU30XDCqfxiH7TysVDxhg9zuHiSC07Tk8tQ3X4G5214BZHnOfk
	5jIgLRg9uf5z3EVJ1VLSAkkTUNbrNY1YoE0cOABMoODJYKOoJ3U9sfYwhwl/cUdxEutdj+rvk/6
	Vx+P3H3gXgJPUxCFhw1U8OnugkQ8MzWDBkdsdN4892Y5N4+dfgE3A7GLqYb5IsuvLKd7x/kbSaO
	bkgsU4WmVkIRg+jPZHuHIRfG9OII7VeODcFR45e2X06Fp5GKp1DUuEl50pzlmUIxHVpmAxgiP3L
	Ho69tOgcijhV2UrJnEjWKgvZJu8j+2hjSQnuY9RrfFeow1/UmslcLf/4zTrdfKSojNtLxHq1Ecb
	Tr2STTtugbEOU1IQZREnN3NXW6e4XuD5Zzo8qui4Wxhk5oS8cogAheTxTbAg+Zl2jdJxK3HPh1M
	RQPF0jcbE3M3OPwDpjBk+hLrNmUTbS4w1s6ncWTfpf8fWfdoO0W3at6XY7nhQdZbQPmLA/h/i75
	wqj73NBDdh2i8AM2MO7zzPR+LWgRmXaBeGQLN1QSql1XBBbgGfl8sezF/oeacfncQs4RtYf6nM9
	I36kwpDxj8UC7CaXFyp5xoaqMlz4eRneDUOmTSTc5kAEoqqz78Bqqo+EvOK/sWAOMT7lQr2iZnX
	PRWpVhPrhmtDSaLry5MxuMy6URJomx0bj287vXLo=
X-Received: by 2002:a17:907:c13:b0:c4d:4e5f:b138 with SMTP id a640c23a62f3a-c56a35c7923mr230381766b.20.1797546863372;
        Thu, 17 Dec 2026 14:34:23 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cada4esm219559566b.4.2026.12.17.14.34.22
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:34:23 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Thu, 17 Dec 2026 22:34:19 +0000
Subject: [PATCH v2 18/18] arm64: dts: exynos: gs101-raven: add power meter
 and hwmon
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
Message-Id: <20261217-s2mpg1x-odpm-v2-18-662d53412758@linaro.org>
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

Raven uses two board-specific S2MPG11 LDOs for UWB (ldo4s as vdd2_uwb
and ldo14s as vdd3_uwb) and leaves external sense input VSEN5
unconnected.

Label the two UWB LDOs in the S2MPG11 power-monitor node and add
Raven's iio-hwmon-s2mpg11 node exposing vdd_g3d, vdd2h_mem, vddq_mem,
vdd_aoc, vdd2l_mem, vdd_aoc_ret, and vsys_pwr_display.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 arch/arm64/boot/dts/exynos/google/gs101-raven.dts | 38 +++++++++++++++++++++++
 1 file changed, 38 insertions(+)

diff --git a/arch/arm64/boot/dts/exynos/google/gs101-raven.dts b/arch/arm64/boot/dts/exynos/google/gs101-raven.dts
index 7c4273796a22..d2ecaeac3e52 100644
--- a/arch/arm64/boot/dts/exynos/google/gs101-raven.dts
+++ b/arch/arm64/boot/dts/exynos/google/gs101-raven.dts
@@ -13,6 +13,32 @@
 / {
 	model = "Raven";
 	compatible = "google,gs101-raven", "google,gs101";
+
+	iio-hwmon-s2mpg11 {
+		compatible = "iio-hwmon";
+		io-channels = /* vdd_g3d */
+			      <&s2mpg11_meter S2MPG10_METER_POWER S2MPG10_METER_BUCK2>,
+			      <&s2mpg11_meter S2MPG10_METER_CURRENT S2MPG10_METER_BUCK2>,
+			      /* vdd2h_mem */
+			      <&s2mpg11_meter S2MPG10_METER_POWER S2MPG10_METER_BUCK4>,
+			      <&s2mpg11_meter S2MPG10_METER_CURRENT S2MPG10_METER_BUCK4>,
+			      /* vddq_mem */
+			      <&s2mpg11_meter S2MPG10_METER_POWER S2MPG10_METER_BUCK5>,
+			      <&s2mpg11_meter S2MPG10_METER_CURRENT S2MPG10_METER_BUCK5>,
+			      /* vdd_aoc */
+			      <&s2mpg11_meter S2MPG10_METER_POWER S2MPG10_METER_BUCK9>,
+			      <&s2mpg11_meter S2MPG10_METER_CURRENT S2MPG10_METER_BUCK9>,
+			      /* vdd2l_mem */
+			      <&s2mpg11_meter S2MPG10_METER_POWER S2MPG10_METER_BUCK10>,
+			      <&s2mpg11_meter S2MPG10_METER_CURRENT S2MPG10_METER_BUCK10>,
+			      /* vdd_aoc_ret */
+			      <&s2mpg11_meter S2MPG10_METER_POWER S2MPG10_METER_LDO2>,
+			      <&s2mpg11_meter S2MPG10_METER_CURRENT S2MPG10_METER_LDO2>,
+			      /* vsys_pwr_display */
+			      <&s2mpg11_meter S2MPG10_METER_POWER S2MPG10_METER_EXT1>,
+			      <&s2mpg11_meter S2MPG10_METER_CURRENT S2MPG10_METER_EXT1>,
+			      <&s2mpg11_meter S2MPG10_METER_VOLTAGE S2MPG10_METER_EXT1>;
+	};
 };
 
 &acpm_ipc {
@@ -47,3 +73,15 @@ &framebuffer0 {
 
 	status = "okay";
 };
+
+&s2mpg11_meter {
+	channel@14 {
+		reg = <S2MPG10_METER_LDO4>;
+		label = "vdd2_uwb";
+	};
+
+	channel@1e {
+		reg = <S2MPG10_METER_LDO14>;
+		label = "vdd3_uwb";
+	};
+};

-- 
2.98.0.rc1.299.g237ac43ce3-goog


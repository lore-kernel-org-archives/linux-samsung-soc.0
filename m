Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797546864;
	b=un+BVB7O9oTqJOOE9gsk10oybEQjQVMKeQ+jvMq5V/X7yZtUMS+cYCKOH97z9qSpcH9O
	 vuBP2/tnv2VmFWrKBlMOjV1pbhpzkni2FyLLSL2308F+EOlfhSZV8plfSE4kqlRTZOYfI
	 tmwKHWLrD25wfmDaDe1hF2z/GpbU9t66N7m0aeJoUoYLxcqzDFI1x+RHzd+u+y1/slaOn
	 vm+uaGfcUvt9ioNZr/KCsm0eG5cDJXjNaS6ihE1XEeb+3UBbohfWkWH0awSNVHfJ0WU04
	 OpUQkCw/bG+P0+LAiQyl4MXvBaPFuuAuSbjLSUJuVUKDS6w/ZtusBYjHtTFznind9Zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797546864;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=GCJ5Hd1a86x8QmZbTdB5pIKu+x1+PwLQbFcXYz4s5mM=;
	b=fFbvlMK71kQcqo5ezfdCdxpA0AlhiIeNkDUwgkOD/mzQtMvon9s4VL5Npt4c7FkJp+E1
	 J3h6pklFlJpk/HTMkDcoSfTwQ23TNpnJyBZCZtUow4Tr0kWugzRqpEVNM3ruLpqUzCewC
	 tS6VHG5hSx9wr7EF4RkTgAxjCFSbhukb0L2g951x99FiWKr0OS4QhOmFoI8jJjMLcXTCX
	 7FpNJ536F4mh/kRVD/o5NblVf1qSdIm+5ZoFexe1URdT9GbY/o1w4khQhkvkMAGgGOptr
	 rFRrOD5FVQUhGuW0fJ8PQMFZvPpoiGoivUyPy2fzgfX1ovi4+qRiGhC2as2yoFi9P0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=gNa2BSY+;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A340360A3822
	for <linux-samsung-soc@vger.kernel.org>; Thu, 17 Dec 2026 22:34:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A340360A3822
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=gNa2BSY+
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c4d28f75d62so201036666b.0
        for <linux-samsung-soc@vger.kernel.org>; Thu, 17 Dec 2026 14:34:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797546862; x=1798151662; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GCJ5Hd1a86x8QmZbTdB5pIKu+x1+PwLQbFcXYz4s5mM=;
        b=gNa2BSY+Fr3dQGGAIJ3HRC4ZSsNckKoacjTd93RHrPvUFwUp52JQ+iWRtPLcQW3ecj
         kV5NeJD4ulrSHc71lSU6Fje5UVGh7bcLnbMVTAal43uVA/xY+vvFjq7B4kZPv5ruJcv+
         vKbRflBR1iDQRUDsf5TUTQqvcmg36EgH5nYA1XspPxzz7ubi2UBc2ZxeKlYzhCLsZpMJ
         yNSj1eMrHfuPDWbh0sYP8vHETEEhU8OfaHN9HY0F50yjxmJtgZ6JdBP52RtGoE098a/Z
         wxdOTR9A0es/34BWlgy21FKZjJYDuLqVqEScS1PM79Mqsj+3vNeof12gL/RRQvWxTdZK
         vrIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546862; x=1798151662;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=GCJ5Hd1a86x8QmZbTdB5pIKu+x1+PwLQbFcXYz4s5mM=;
        b=o7mNLWORJO7CcTLk12N+TAVMLz9bD5auAn6HQ+FYEFf0ZTSLOOxfTcPDKTB1An7tkx
         IUQjunBOJlXNjTG3/EE3iFbzSFCGkw1NC3ez+ZW5UvLQsQ4qCcGJRG6mS6BEouQa3//s
         NglF7MYi+FTjAN/9yQ7iz0vpAv7hBxYhHfYDOLQuZVfQOvQjjjO4WPz2XqCXfuPVGssq
         GPzrzLefW+OqqjcPNECZ2umlQDuPkegEKyckGmZHVZ08B1AP+v20uWRhD1SyQOlVs4s+
         lxZcu+6OlpvUuXyWpWA1mPCyen6RprBcz4/WUEjN2ah+IT9csoYCv3jvvxury9L2ijTk
         6C2Q==
X-Forwarded-Encrypted: i=1; AL+hErEN+Lrj+yfG8bC0QKSmVzvPOT1lBPoGQzFrgPoh4Fswljy5DZTKl0+/7F4hdCx6sJnyeVa5JXDoYVeycooA6FCLZw==@vger.kernel.org
X-Gm-Message-State: AB4q+uHoFtj6B44PsH03rlQv/e12lCYvlaIa/7XcrwJ+l3EM3NrQe+tS
	awh38ojGkzOWEeGInXrWEo+afjDo+OPqpZ8wOJoXLU5ik0OtaqztyQhQbKGOmiz5kLk=
X-Gm-Gg: AZFdTZf6OLIBlkW9Y+5Emx+5Hu7WEP5SQWk5XcunDCg2QeYtfQXn8VZNS4A59Xf11Mh
	YHcLHSFWdAl69SFB7rpEXwYmuONnaTRPUR9hxrW61j6j3RJAuzEaAtsBKEp0Zy+NXFL9npLsVDW
	EQFXrPoDxcafsHI3EeAxzZTf3MrB1xVLh9RP53rcuYpfLLzkvJgIKAZxBUQbvsARaRPFDLJbSX5
	QTStJ6zpohQPecDGSHpiUlsDk+gSsTDxSzej3KecUnXR+xt1+u1b268XeCs+XRDmJ1ThctVw6AU
	LachwUuMOSykb/1DtDzfNQg+l9eQrfjqI4Mr8/SjzRykgVH/spdJnuIZpfiP39vvjrrQmZ21eac
	bFurruji36VK82z+EUMUr/w1fI42uzNHlHv20rgi8WBkKSrjy7StU9+Qu7wbZqh2HbWNaHxJCBv
	NpUJV4zQqfcZ6E/qSufPqmL3Rn4QTJDFo6xjw/zb1HzMRbWjVHlHiZbGeKGLjFYLyV74GPtrzTX
	hArdptXjwfpTGx5sOgwBp2TQolVjCzUKwD/yf1UNeLHWrAJ87ux7m8Ub/0i/S15h00CbIG18w1D
	ZSTfovtG5v2Mqyi4v27IjRUSizyNUa7hIejCENYbjmB6UcxpTzGcttXmITCKJl7sqc/ONZJvPo6
	8fg4y3VWrtZe6NTY4/TM4KEaw6HtouIro0MeXY08=
X-Received: by 2002:a17:907:2d91:b0:c55:8652:d13b with SMTP id a640c23a62f3a-c56a3525c02mr233077766b.16.1797546862113;
        Thu, 17 Dec 2026 14:34:22 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cada4esm219559566b.4.2026.12.17.14.34.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:34:21 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Thu, 17 Dec 2026 22:34:18 +0000
Subject: [PATCH v2 17/18] arm64: dts: exynos: gs101-oriole: add power meter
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
Message-Id: <20261217-s2mpg1x-odpm-v2-17-662d53412758@linaro.org>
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

Oriole has two board-specific S2MPG10 LDOs (ldo14m as avdd18_tcxo and
ldo31m as nfc) and an additional shunt resistor connected to external
sense input VSEN5 of its S2MPG11 power meter (unconnected on Raven).

Label the two S2MPG10 LDOs, add the VSEN5 channel node
(vsys_pwr_wlan_bt, 10 mOhm) from the downstream DT, and add Oriole's
iio-hwmon-s2mpg11 node exposing vdd_g3d, vdd2h_mem, vddq_mem, vdd_aoc,
vdd2l_mem, vdd_aoc_ret, vsys_pwr_display, and vsys_pwr_wlan_bt.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 arch/arm64/boot/dts/exynos/google/gs101-oriole.dts | 51 ++++++++++++++++++++++
 1 file changed, 51 insertions(+)

diff --git a/arch/arm64/boot/dts/exynos/google/gs101-oriole.dts b/arch/arm64/boot/dts/exynos/google/gs101-oriole.dts
index c5a3958c2320..f3ad7a1f8f49 100644
--- a/arch/arm64/boot/dts/exynos/google/gs101-oriole.dts
+++ b/arch/arm64/boot/dts/exynos/google/gs101-oriole.dts
@@ -14,6 +14,36 @@
 / {
 	model = "Oriole";
 	compatible = "google,gs101-oriole", "google,gs101";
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
+			      <&s2mpg11_meter S2MPG10_METER_VOLTAGE S2MPG10_METER_EXT1>,
+			      /* vsys_pwr_wlan_bt */
+			      <&s2mpg11_meter S2MPG10_METER_POWER S2MPG10_METER_EXT2>,
+			      <&s2mpg11_meter S2MPG10_METER_CURRENT S2MPG10_METER_EXT2>,
+			      <&s2mpg11_meter S2MPG10_METER_VOLTAGE S2MPG10_METER_EXT2>;
+	};
 };
 
 &acpm_ipc {
@@ -51,3 +81,24 @@ &framebuffer0 {
 
 	status = "okay";
 };
+
+&s2mpg10_meter {
+	channel@1e {
+		reg = <S2MPG10_METER_LDO14>;
+		label = "avdd18_tcxo";
+	};
+
+	channel@2f {
+		reg = <S2MPG10_METER_LDO31>;
+		label = "nfc";
+	};
+};
+
+&s2mpg11_meter {
+	/* VSEN_P5 / VSEN_N5 */
+	channel@2 {
+		reg = <S2MPG10_METER_EXT2>;
+		label = "vsys_pwr_wlan_bt";
+		shunt-resistor-micro-ohms = <10000>;
+	};
+};

-- 
2.98.0.rc1.299.g237ac43ce3-goog


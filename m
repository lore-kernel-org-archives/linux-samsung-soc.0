Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349473;
	b=SFxML6OE2SqIT9e0DVGIWROD1TStLvtBlFwF8HwgpkMwRl7+BN3Fcm1GLuO6mUZU4W+F
	 t3OAYVIusA9nHK0sMsCWmnoczv+a8JKHWQfG82WliEddeflTgd/NWi0/ePnqQz32tPxS6
	 F3StFP/sKRKF5jMRF2gZUOHmwGYklMgkYIl3y26Mvxwt328S5WyDHDoUzaw0UBtNfy5oe
	 SQ5zbmwp3kHbYG09BPTcOV7eFx0ErNU7WA/2n7HNXyMOkEVd+BkMpjRxj/lvDFh6nLvRA
	 ifq1sD6owvjuUQpcTekDqU9iUACa4EU7qWrZJdICJLmpsheWLGkndzuZaayUNhohNZg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349473;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=XRc8kFHKBctEPk1GgNLjeW4EyToyEWQ8ZFqNUZ3z2GU=;
	b=HSAq75p20n1x+dVuAM3lkQOuwhqFZRtOtTWXEyAsFHBU4rZ+GxBdX9otPoxsSYQe7+0e
	 V+GGWhbTVCKGdzrlLhf4yPZeH+nsCldlzmxWFqoJf9KWps8XiRzG3/bpvnmJ4UfANIwAD
	 8/38tru0ecILbmJIhgtpL8veDNDHGdhcZmTFW6ao5ETPtOWNi/MuiVj202zMK6viayBxS
	 gvV4r+lOpLRYNDodsnNguT7Ip123RdHETqqEd3Ue+Z6PRVV0vbLRD4YT8wBemDFTvvz/z
	 s1sr5cuTVdhC9FH98NkyEeiadnEPxevbg0rvqAZP/xBw3+S6yQRwLVb82HOJqyV8ZPg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=QDvg+unu;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3B148606A695
	for <linux-samsung-soc@vger.kernel.org>; Tue, 15 Dec 2026 15:44:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3B148606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=QDvg+unu
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c55b2b09e44so131735066b.0
        for <linux-samsung-soc@vger.kernel.org>; Tue, 15 Dec 2026 07:44:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797349471; x=1797954271; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XRc8kFHKBctEPk1GgNLjeW4EyToyEWQ8ZFqNUZ3z2GU=;
        b=QDvg+unuV78x7y46o4sQ30Qn7gezMGoSMEvv1xfUeZSqJtmKZaZh21flQrBwHKvEwr
         MdocMv/+G6Fx7VNDNMGqR8liLhzToHuOu9/M1iKzTpgwB0+NncKZhiaKkY+L5zZ5XTXL
         H+SlOSSoN13cBMtFCfiEF65u0/WnVx+bWibIMShdF7P8zZBXqRQe4bnhAx4tQcOwf4ik
         r8sM28VNSF8wJiVmJCFGAi2GxFU9A7ZEAGHl9XSyxywNB9lQeY/IbIoww9Ci/3VunGaJ
         1cqb67pUFdJEaMpfBHedhxSpF5YTVlqJMfW2WSVy45hOptR3F8iMqD5j85bXUym+hh98
         evCA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797349471; x=1797954271;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XRc8kFHKBctEPk1GgNLjeW4EyToyEWQ8ZFqNUZ3z2GU=;
        b=0fHd1usYi6HChwKhAZ7MqV11fV6cY/h+UcpOXKOf9DQbTW/3IEog7Hx9x4O+NtvJn2
         rbTFjVHNXV5yAEzxTPaYLh5pMvkrzk8Eex9qEHxa63SDfMeCQg0usKw0np6lfSky0DmG
         wtgzulln0gxvFydNWjd2hp42WpuO/Hdp9DVcQ3TY2ca/46T1KjM//U7tHsMWDfx/ZLCG
         +O2vmiWA2+C+0Ua4aoM9XVw2IaGcC4tSFEBZ1Dt0aIhfE7uusFko10GORHn6F3HkO4l7
         HjozM+cbU9LsdK/AFUQfvyDMkbDVmaLqsFSUHNJW+xfqWT3Wedi1qkUAokZ4zoNBkll1
         qgRA==
X-Forwarded-Encrypted: i=1; AL+hErGurlQ9Jt5IAbm56523KO++bBed5sg/Mh2vpEG2zQu1SaoLyiimp2s3odRZ4f1nJntobA2RGlMjcypEU6V9Lj+eag==@vger.kernel.org
X-Gm-Message-State: AB4q+uEp6uyhSHzzbP11sQIqCe04X/UnFilPb40DZlmegyfrAhe/Uk8G
	JHEmD1rWurqCoAtJMUMgRmQzuNB/PEfXbHXaC7adKr2W4XkfgMt9gIwhvWsIJIgwrIM=
X-Gm-Gg: AZFdTZePhQWhxn9O0oz9KCqrAs6umFdRMUbp/UKi4YFT8iFFbr7EaWgRK97mHQuo1lP
	g/d1mrChzQNM2uZ58CPA80v+nMHhU0mhVp6IfjCf2h7mn76xJhgM25SoFP93scQAm4QJSTPh+lj
	RlSZt1l1hTDpNvm1JOsuh/dR7Fd7bEXsgtII2ovinHt5Rb0K1i8ZokIyC9yg8l10SCkAmyJtazL
	MlOFVEqiZ7jY+SkpQuB5XCtEX745Cb2tsTg5XxT9UABBzTeTubmCflUdceRCwN/CkZbATGPaX1K
	OtJQw8pXFbJbuI87tvd3flVGTxTB6tYsXrii+nFPlm3PPTmVq+weCTOSWuQwh1Ym7cW/aKXX5/p
	0/yObBM26XH7fuhSJIyG8NUcwVUnWKbyZPT+97FGW3FyUt/MJ8trRfTiNABb/Zfq4Ob7AxNeyiD
	+nUw7A+7VIF5R4ALBN4G/Pxcn80vkcTionbOqKFSKkOQmaQcbIhhhpCb0pnbHeLLZ9bnR+VZoVv
	UVv7yoJgWdRbY3aBFRmeg8LC9IxRDJqco7VCOt4yISmF/YUjRQOlA9wPWEZuJIj7NoeUtiz3JFw
	1UdaBYdjBwVatk596oysphfhAK4iwZ9tNoOSiTMm1JMK9KQhttlniELDvSpth7BI+24tCk83PtV
	n/YsNWVLHLTyOVyM23vxMxUf+oFuKHDNLTvXLhjg=
X-Received: by 2002:a17:907:2d29:b0:c55:9a54:403e with SMTP id a640c23a62f3a-c55f3a7bd67mr747277966b.15.1797349470714;
        Tue, 15 Dec 2026 07:44:30 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783eeccsm74907666b.39.2026.12.15.07.44.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:44:30 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Tue, 15 Dec 2026 15:44:20 +0000
Subject: [PATCH 10/11] arm64: dts: exynos: gs101-oriole: add power meter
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
Message-Id: <20261215-s2mpg1x-odpm-v1-10-4e28d6b77caf@linaro.org>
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
2.56.1.987.g2ec0ab4260-goog


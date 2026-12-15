Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349473;
	b=m1VhH+12M88MInja0reqQwWsHneh580uEZ4RDTrb12zXMQhuH5Ak51RcvCZEoGD6k92N
	 54t+CFK/84fK61Ok3K3ZvrTOp9klMfvBd6YSpmpvbQQIm5Tt6uH/LT7jMUs2T/Dn/QztX
	 51+p6eMTV4nw9NejeRH8LCmjtiwXQ+h5EnaXhVWIrmIa7KN2ilQxe2GJsJ1eXRH7eMD17
	 wSfUCllRtfW5u9mNuUC/BVAgDpkzXK2AlGKOA9arjQUIilXJrNNSmzc9rYC8P9iJt5zNO
	 BnIOzzsS/H89scsXn9kHRPt+PTYUEV4ZedtXPTsE9LUh0oyYjwfuv5Hx1+UyzV0UFyQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349473;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=7QR4uxRdLOMu+QHIaYntREjWFu8OGBMPIWmZaM078Ok=;
	b=hRme9fFsrOYdLRy6BlePE7b4Agi196lu3dO0/pwqJjLs8GYKzUeTxQo0PEghZahnK7aU
	 VIk5GxlM9KJ3y1fEE5087wfBeu6sgXkoeGBiUXhXpVvg/zl0b+ekxoUVXyiHuKttj4Kx9
	 1IXEHdKrO4V51yEMT0DwKLr1mGVtULkqGQEW+YwoJvvfhnnHurmVLV2GjxSSEibbiRWhA
	 5tWmJD3CEWDPUrV3Ybeb6JFhPcZ5JV5a7i4LWSLPEAx/Vda/UTRMyxAhfFfm5HhMV/892
	 gv9KZ2N9Q1lZqCgvthRHd3pvqaozs/ziNwgTxNrozDGxsg7xAPye1No6K85uyGzNAHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=HLCqIQ9h;
	arc=none smtp.remote-ip=209.85.218.44
Received: from mail-ej1-f44.google.com (mail-ej1-f44.google.com [209.85.218.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29B6E60A3817
	for <linux-samsung-soc@vger.kernel.org>; Tue, 15 Dec 2026 15:44:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 29B6E60A3817
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=HLCqIQ9h
Received: by mail-ej1-f44.google.com with SMTP id a640c23a62f3a-c55abbe80d3so173268666b.3
        for <linux-samsung-soc@vger.kernel.org>; Tue, 15 Dec 2026 07:44:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797349471; x=1797954271; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=7QR4uxRdLOMu+QHIaYntREjWFu8OGBMPIWmZaM078Ok=;
        b=HLCqIQ9hxvumZhdgEmaefLxtShgxdYDwM6VAB0WzU/bpWPk7kx+Qo1qASwToBvykb1
         i2Y/6Hn7R/3VQ71LggE5ye5VxrRD0xAGMzrBdP8RtlrjAZ/MedSzk9QyWXGDbS/X2c1y
         H6MB2I4OAEsoRmBM2tRjYIj/KaQa10KQ3zksODUMcCmyFw6yQsc44d5/xg6AOID1ylU4
         og+GcuiTqQEczmsIQJYS/vw5bRdL4nq29TGR8hkQRevEU9JGmbQ52Z/gab11xIShVk16
         OpzYEeQAiwYEZZ2WsnrDcykRS6upW7e02/GEpvbRx7VyPg1XMdxh8w7SUXaoUL5Y3cxU
         8YXA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797349471; x=1797954271;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=7QR4uxRdLOMu+QHIaYntREjWFu8OGBMPIWmZaM078Ok=;
        b=yKf7RrVM5bMTDIOuV1mrZ5b7zyeLfXPSk5TwMFTUGK0Dot1xX8IP0kXiGKD6/uTMeK
         940Z+Wb8x6jWQHQdIXoQbNpevXHU8s6RouW7C08sUqbcUfPlOLwIMTXp66HNZbRprBrk
         pNqAgZHOvCqYmQ5MZDYqU2OdSeI6UjfeunbiSZ83idtayqNaB94x+F2aFK4VkGb5MRU8
         f5P8kClMf4aBI2BmbkIgNphmvI1uHmdb1b2TRn0I7vzrLoPXQEUzx9J/vT+q6cAECcse
         6odkmT1me/OlP7GgZgUhMj0OrCrhXszhnCW1un0eWflkQUyQc7skP0/Y1TRIXgrbSX89
         FWeA==
X-Forwarded-Encrypted: i=1; AL+hErGaNlL+JIQLKfT+TjcS5jprPzsdLA1764Z70SuRLsAdlHYgYCE+zMh39yCMZ6jSq5cJDOWAbNktnjz06PwubMw5VQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uGTRGIsQCe3Mw/RsAqwHMC6aBZvAH7ZndCFKrvQ6WowBBsFwViI
	muDxWwehLUmBExrP4bHbjwsjHH1S5cZdb/5K3CKzCeGRFeciRufx1n8nZlLTrX+IIYc=
X-Gm-Gg: AZFdTZfathkkTYwd/beXMulmWxva3ofHqN+FdsFjJZBjHc32hKLpLRyu39b+Y+qp5MQ
	GaxT0K0cKjZIMNrZWULjQxsTULY071dY21P+9bNUHK0EkzVdzWTpkjvjEXYlfziWRrjoPkr0Zfr
	zZwrffvFvavbMD/OE1eIR1Wf34jmpwwQKLDrX5CC34T5FkoTAcwgdW0lC5Ts8yq8xkOd+oFJkF1
	EzZLVJzwgkzatDh04f1btrG29/c4bGT3r3OFYa3FgreOGWoYRHOlTqyrKP19kg4sR6Yl9CDBPBP
	iMeTLsLWI51VitlOR0wsCa++S6GYw8trtSWg96v7Db24Z1ipsnlWV6be0Qt+VWd+mDBK8srkwuU
	UVt44eDuMXKIPrvRd/Gkftn5Pl7hFix++T5stwlytmhExOEMSOwx9iO6c1Un3OxjqWH+8JIq1PB
	/PwpqfCyM5wOeJlc8EIUMz3elk3PrPstlaZ1zWjAhZMg3S1KKWFlTbxBANY/4u8SUv7KXye8D2L
	L5mg+nRPX/y2f7sRyeySZgwcH9UQ5nhRqxPT8zx2zN4wBNb1xVHEGsGvkLVe4UxEjf5UrJE+ah2
	RhIUs+4GyC0oOBYbskHgEDnkV9KwZ6Mlx5a3Fa+ZpKWHGejNN9X98meGJTM+/nA4UCiAuQQjZKd
	xaD7ZceaL7TdRpJT5jzn+1cAAoNgAJbkSPZNqgDL6
X-Received: by 2002:a17:906:4796:b0:c52:1b7a:5e5a with SMTP id a640c23a62f3a-c564afe44c2mr236104966b.5.1797349471551;
        Tue, 15 Dec 2026 07:44:31 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783eeccsm74907666b.39.2026.12.15.07.44.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:44:31 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Tue, 15 Dec 2026 15:44:21 +0000
Subject: [PATCH 11/11] arm64: dts: exynos: gs101-raven: add power meter and
 hwmon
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
Message-Id: <20261215-s2mpg1x-odpm-v1-11-4e28d6b77caf@linaro.org>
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
2.56.1.987.g2ec0ab4260-goog


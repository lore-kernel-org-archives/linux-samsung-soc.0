Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797349472;
	b=NKC9wSbZJRlHAHRcoF827yop6z3GD6LEo8PfI+jCRcg+rOCucZwkqUfk/SecU2Zhav3H
	 g+2zyEYblEBMx/CfFdtemU2N5OlZuAus3Lb4p3eyGvn7poUJVBzlk5y+6piocNTQZrgTm
	 5WiF4pybTJg6UwPiN5ewSXRZ7qUauHUPidI51s3h37k+kNp1r/mQJksy/bLUR5MWVC4WR
	 Apid5UHrp+qPRApsfR/VLba9+M+4VMlhmCGqcEGuZzguIcLWewgAGj8Iow01HYXHBRcW/
	 vRFROnVjVLldYv+eaqbYo1zUi492bcoYP3IEOLapXWxWp3scY7ePavkXVHoe/AsSOAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797349472;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=UNL2W+lDwX7y1vN/H/bGLacEg7GF5Vqm9aeRNRUyzZ8=;
	b=5FNtr+RYrEm2eqde5VZ7SumFtmhW6EcouadVcwTDjmmFNHj7emvGNkadJI81R+t3gDZo
	 iTyVbAz5iQs1g6RgWcrxMs3ZqD/VsuDpMroneD7Zh31coNjdcT/EzBqh9KlPLjTYbrypd
	 /3yrhyJIrWdXs/xUD8KFzuyXtSYkUweIPvgs4txMbBWzGFdUOJbLRMHyn+7cgqbSuIjer
	 BpfIBdzFGccJQmWi2xvzFQREKZkU9GCKnmsYAg5J94cRduD67qAUephzLpi8n6/E2x56T
	 FrS6nAmC5wBS0wqKgiqCUCM+8Fh+Gk4TwQM+HWzGaQrPg9JBuyppLNFWpmR2nFmX/oQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=drE+YMrP;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF8C760A262B
	for <linux-samsung-soc@vger.kernel.org>; Tue, 15 Dec 2026 15:44:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF8C760A262B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=drE+YMrP
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c55ca0025c1so167181866b.0
        for <linux-samsung-soc@vger.kernel.org>; Tue, 15 Dec 2026 07:44:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797349470; x=1797954270; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=UNL2W+lDwX7y1vN/H/bGLacEg7GF5Vqm9aeRNRUyzZ8=;
        b=drE+YMrP0jHkebLavZMdmCretn7ws7g4tHixT9jfpuHxDid+hJTdeObaGS2dT3+GdR
         3gurcecky81kdaPIX1c5/dwdkGIw7yyJyXtO679ef8OOqdYn2pEWiijbH0mcwgAybeZu
         /inyVW6/qw+Sjgr754iJGDHm+O+w82s287R92unNLKgyvkSyZvbHDw/KCTQWkA3/TnGD
         HepOfg2CBSnGf3qynrGjcvAX5gXJrvMcZGyyFwIPNn7AIrlOKaYblcQ1zA2VJtxEy2AS
         HI8/A8cEL8BOJfPfu4sbt089ivaPRbUqXKDa8p7hcL8/8VE4N5/Ymz4tT53C6TufZDfh
         iodw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797349470; x=1797954270;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=UNL2W+lDwX7y1vN/H/bGLacEg7GF5Vqm9aeRNRUyzZ8=;
        b=bWx1zA3crIx6BmxSD5ZFUI4SicRSsvOiAthrHZpcACNjgKAXcgVfnmYfs+WhaLwJqD
         JTK2Eli2z/HOMwsW5ZRxo3qV677eL4IzPcZcL9fqkvYJvJNstNDyUOJlUki3WN6ahENx
         +gTgOKmpahcQRd+QpSVtAOHPIIfpLNd4Cgbetcl5Ei3Mu/Su787zo2a4qrljn1i6nhJe
         D2ep7UMfTYDXxzMNV0hw8khxKl7na4xlEbcHnmJUOi3A72Ow5ASD33z0NpNmlQa8l/P5
         qeMS6/pLGyaBMQrijAkSNQ6iyvhibaEJp8dnBalcxK+YwWf7YZcM3BoZrZSFfSn5JbxG
         N+ZA==
X-Forwarded-Encrypted: i=1; AL+hErFVQCpTK3YqAIQ8M1OCHk2ZGCoDwvklwYiIZhTZZp01qA1AuappTcomRgw1sCcypPg7DebbbT0zyzYV6IKNHWw4Sw==@vger.kernel.org
X-Gm-Message-State: AB4q+uGL5OnLPS4K01YIUh2iMFrxvlj09fII+VeWP94LGVTINT5MdrrR
	GIeGnBPjQlmUuIqdDUbYjKVH8LvFIenuykJiyfDIALyYqrnW9zOMWoGCjMn6WdXQdKE=
X-Gm-Gg: AZFdTZdjETA8p6+ouUT2W4z79DE0yiFnSL8V2xGxwHqQg639YAkrIpE+UlQZSj1m4qJ
	CJUMUwOo+mLjFgxLKV8auNqzm70/JXwhBt8jt0kqHNfgrVb3hSdL7LE4IGP37/+xRpntsv0hLK8
	M2pqafu66HnCzF+t7NiNFiG2JBMKQU1bXgdDGe6d6vo6ccl6KA4ra45XGemm1+I5bwjLydX0YOI
	DhQLc4Vl741hR7dNU3x/jfyjR+102KxVI957iiKXzLkI9z0IIFeEqglsof398NAjnyQ34E8JG40
	LVwKU+fMBR8sWx3t8g4wnYjhxsUkzUcIgi1+2Vl3pcxsooVLOepdODoaxeT7mwZuuCUOrWPYRPT
	epE9mFx+S7UDaUBe//ZC1A9AQINBYvReFF1Qo7IgpGqnYGxnsFcr58CD2weIfGEcvwR3Dap2Pw5
	ln9G7ROKENW08PPAQ4wKKWg1S8V8szGw6/MEdFLB4n1py2rfEw0ezlQqWgkKHXPy3kyQqwes5D1
	SvNlFkuVAlwbcpyhBiuVi0Zp3p8vgNXXdmAcqjWNwfW3MPwIaDcNdpfF206iX7x2Mjbwn8hCW5h
	EEF7za+KLuS8zKTq4EOl6QlStmx6s4ps3bAcJ6YXzDov89/BlGeJ6Uw0tV4H0ZTKu35Sg5fugxq
	vIrqBO+F/2G8/P5ZgPahdwP2MrfH8VNQjp+8bZwc=
X-Received: by 2002:a17:907:72cb:b0:c50:4b7a:de71 with SMTP id a640c23a62f3a-c55f39a414fmr725601766b.28.1797349470223;
        Tue, 15 Dec 2026 07:44:30 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c565783eeccsm74907666b.39.2026.12.15.07.44.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 07:44:29 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Tue, 15 Dec 2026 15:44:19 +0000
Subject: [PATCH 09/11] arm64: dts: exynos: gs101-pixel-common: add s2mpg10
 power hwmon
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
Message-Id: <20261215-s2mpg1x-odpm-v1-9-4e28d6b77caf@linaro.org>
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
2.56.1.987.g2ec0ab4260-goog


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796378730;
	b=H2dp5sVauqmuSi+Zni/OwSBU5BzRR9ghYQLPjejNjlURh6NHt+RlS8kUxkYmZJ3e9tXK
	 AvG4jIYK9yVIMbtbEhbAJ/487EuF4NHoT5CVN7eB1zKaLJbN8ohAmt4OXsVuPFrx6xMAK
	 xTVeSTUpzw86nelFPr8Z7wncv/0GDuQQUD0w4flBhFewA8Vub/gGMU1gcqhuUveqczl2r
	 gHBHioJq83/VUfEbJWg5Z414WJJNaJyi3UBPprhwjrL6vr7Vz+dWTfhddqnnQ1pMP860D
	 cMbT89vcKbrKohEMLBDzV1RUPS7+L/V91oNxeDIZqwMeTo1bvnpO2cCBpEfsLGjgBHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796378730;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=mMwC2R6Bas5j69prSVd13BJLcJR6cC5deLg5mJWvbPw=;
	b=lurHtKNg6Jmjz+Qp4cJ54ZvvMlKHNtPl91eCIDKEAa3ILZcdHeSaodCtUL0Xu0DeRny8
	 4h2crgaKau0oPXu8lT8bzp/DLfLFN4EUOXngucBkJNljY3/RHUh6zUU/2508Np5ST92Uk
	 VEIxxjJ3L2SD8FVdoMTHHM7w1rtINJUS0cobt4MrlXY8D0oRMZr5jLk3sUqjFX1cgBy0D
	 R0Zr2mNMOJaJ1Tjh7LC7KVj3PNehVr9OzjkGWwY0etmIH67adO+xpPvleIBCKrBlUUjxM
	 oAnl/+sr9LUv0aM4EYmKzKXk+zdy1K0xq3lskfyEk74Kym9i/f4L/17JqHbJMudTkog==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=GjWKwNxu;
	arc=none smtp.remote-ip=209.85.218.49
Received: from mail-ej1-f49.google.com (mail-ej1-f49.google.com [209.85.218.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B6F060A260D
	for <linux-samsung-soc@vger.kernel.org>; Fri,  4 Dec 2026 10:05:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B6F060A260D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=GjWKwNxu
Received: by mail-ej1-f49.google.com with SMTP id a640c23a62f3a-c513a854320so85318366b.0
        for <linux-samsung-soc@vger.kernel.org>; Fri, 04 Dec 2026 02:05:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796378729; x=1796983529; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=mMwC2R6Bas5j69prSVd13BJLcJR6cC5deLg5mJWvbPw=;
        b=GjWKwNxuwRmmCuKjhLDi73m1qk1uSctopNuye6um4QiqBdmrUnRM9zaTB3rVdctNdw
         1uQ2QM8xB3PdTRRwcBNToLGOP1LZTomxhmZ3yek4y8QT34eTzXtjqOTCYh0NkG0MhImM
         JiWilhgmNFiyOJ/c2KTKBalRv/9Qwh8rO1Ua0d3s6BCsKZthmuK0pN35epe7r9lLmq4t
         WNLq4j+rhb78tMOTOAyykn+rwNS7W9xIHdLK7OLKQIe8vDCRyiZEDtL5Fj9LkA5wtO0P
         h0VBCG68bZSpu31iVpG0+0nwPE8V0JIfNRZd/d6KG7sPIsvjpEYBeK4jcUbKppdO1mQ7
         bkiA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796378729; x=1796983529;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mMwC2R6Bas5j69prSVd13BJLcJR6cC5deLg5mJWvbPw=;
        b=Y9ZfYgTQnRW3r6CXBJZqlemtMW7x7AN8GQnX4zyLEwVsLCD8MKzUnmGRtCN9VnF3et
         tMzTMoDZ7L/x6PEDzaVtIPT98gLkwiLPsJANRgDnJp/1QXo9mnI5Y+3kqVJoFYubRgaq
         ncls/AF1i+L+rCgsr3gRHehP/0vSNtr4n733HqiF4YCiaWbHeD20yGrtHjZ+7lG5IU5I
         5kCtFN0kBpvNvWAFA4fXU3zGc2GNnLeJ2CiE3pUX91XHmEvUfnGMFlYcngVDXo1hAYOR
         9D63mptfToCSSbm6Rywtk8swBLfPgOipQuQ2l2Ld6BQuZvAVVbtYlWGqqGgZtnnkN3/t
         /kjg==
X-Forwarded-Encrypted: i=1; AL+hErEvtNCOqeGZw2814vlYZsNec6TkG9dYNjVUL/fi/yLsIEhJElNCXL6mP35TQ6AapDg1Hh6mT9/cj85gVWRhhyezcg==@vger.kernel.org
X-Gm-Message-State: APuU4Z9dR3YJpPDdFvSaQwvSH1u8uwxr6W4rKQ1ie7dVudsUnQmpozyP
	FL/EWDSUAUO3I85Yl0WiNLExSJsOoeSXHFJCjtikvApHX32YQFRweHdhD5LQvvpJbhQ=
X-Gm-Gg: AZFdTZceiAiqkQpJLmBGmmDiq8rOJFoNAQIqL3jTtWQTQ6PWHyHHioVXpkwZdCfoFjW
	zyU13+9xOY47I5QFI2KGBqPQ6iigd14Yskjbgzs2lBe3Wnyt53iQWKkMBlHIBVR9KHUevQOZmNN
	DqbNrXCEGhzyInhAZ5nIYg2lzo+pQnX+aq2BtNTAxOmvBFaBHsi3yi6DXC09BIfcb3OrhbSspvW
	6IVL1PH1fR/hB/G6UmhXYa4e2v49+P/Q3LKtM3irCZMNEDQZG35WzV1oddIJ3/ObPS3qg0BBLlv
	Hu9ctK2qAlPG2XF3xkThQiod1IatJyY0tIROTtJoCgRUa1O+Fk5c9cPiHevUUc7tyzCCZldB+LW
	Poz7HxCR353Le5aIRgPfUEb6iXKFsKby1vGq6FYlQBK1v8HJKoQMWEgvg8B1YeDrHkaj7VE0lHo
	vyyqRWGIjF7YvOVmHKytm1ipe0m3wt2/Cki1ukA0yD6Tmbn8X88xwx2Qt45moQh56hQEA+6YWWP
	Fzqs7dUm8773eXrHbipFG8XUoILKQITcHX/yYWsKAfcctQhy5yxKniPW0+3CEajUjuYVU+s2gOJ
	lcDIAsxd3vTs7SDdKBV5u3FjH8cZrfl+pHlLErpaOrSulUCmmdKMKzRXvvuX6gVRnh75W+Xh1Ls
	Ho8eW2Yu7Je0q37hG2w==
X-Received: by 2002:a17:906:3718:b0:c52:6301:f577 with SMTP id a640c23a62f3a-c526301f6cfmr64155666b.30.1796378729053;
        Fri, 04 Dec 2026 02:05:29 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b42be89sm96229666b.59.2026.12.04.02.05.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:05:28 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Fri, 04 Dec 2026 10:05:28 +0000
Subject: [PATCH v2 6/6] thermal/drivers/samsung: acpm-tmu: add .get_trend()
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
Message-Id: <20261204-b4-acpm-tmu-irq-storm-v2-6-614fe39140ce@linaro.org>
References: <20261204-b4-acpm-tmu-irq-storm-v2-0-614fe39140ce@linaro.org>
In-Reply-To: <20261204-b4-acpm-tmu-irq-storm-v2-0-614fe39140ce@linaro.org>
To: Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Krzysztof Kozlowski <krzk@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>, 
 Bartlomiej Zolnierkiewicz <bzolnier@gmail.com>, 
 "Rafael J. Wysocki" <rafael@kernel.org>, 
 Daniel Lezcano <daniel.lezcano@kernel.org>, Zhang Rui <rui.zhang@intel.com>, 
 Lukasz Luba <lukasz.luba@arm.com>, Alexey Klimov <alexey.klimov@linaro.org>, 
 Rob Herring <robh@kernel.org>, Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>
Cc: Christian Loehle <christian.loehle@arm.com>, 
 linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.14.3

With only the upper bound of the trip window armed, the thermal core
only polls a CPU zone at its passive polling period while the zone is
inside its window. Because cluster temperatures swing by 15 K or more
within 15 ms (heating under load or hardware-throttling at the hot
trip), the core's two-sample trend lags the zone and step_wise lets the
big cluster run into the hot trip, where the hardware throttles it.

Add .get_trend() to report rising at or above the trip and dropping
below it, caching the last .get_temp() reading under tz->lock.

Pixel 6, non-debug kernel, 250 ms polling, one boot, 2 to 3 runs per
cell. Columns are TMU interrupts, peak temperature of the big cluster
zone and the throughput of a busy loop on the two Cortex-X1 cores in
million iterations per second.

Both Cortex-X1 cores loaded for 8 s:

          step_wise                    power_allocator
  before  85-232 101-102 °C 0.87-1.10  28 82-83 °C 0.50-0.51
  after   4-6    98-100 °C  1.03-1.06  28 83-85 °C 0.46-0.49

All eight cores loaded for 60 s under step_wise:

  before  3700-4450 104-105 °C 0.64-0.66
  after   9-95      100-101 °C 0.72-0.77

"arm64: dts: exynos: gs101: tune CPU thermal zones" tunes DT polling and
sustainable-power for power_allocator.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/thermal/samsung/acpm-tmu.c | 25 ++++++++++++++++++++++++-
 1 file changed, 24 insertions(+), 1 deletion(-)

diff --git a/drivers/thermal/samsung/acpm-tmu.c b/drivers/thermal/samsung/acpm-tmu.c
index ff7a07dbd58a..5c3285f0bd20 100644
--- a/drivers/thermal/samsung/acpm-tmu.c
+++ b/drivers/thermal/samsung/acpm-tmu.c
@@ -77,8 +77,9 @@ struct acpm_tmu_sensor {
 	struct acpm_tmu_priv *priv;
 	struct mutex lock; /* protects sensor state */
 	enum thermal_device_mode mode;
-	/* Last requested upper bound, protected by the thermal zone lock */
+	/* Protected by the thermal zone lock */
 	int high;
+	int temp;
 	bool enabled;
 };
 
@@ -232,6 +233,26 @@ static int acpm_tmu_get_temp(struct thermal_zone_device *tz, int *temp)
 		return ret;
 
 	*temp = acpm_temp * MILLIDEGREE_PER_DEGREE;
+	sensor->temp = *temp;
+
+	return 0;
+}
+
+static int acpm_tmu_get_trend(struct thermal_zone_device *tz,
+			      const struct thermal_trip *trip,
+			      enum thermal_trend *trend)
+{
+	struct acpm_tmu_sensor *sensor = thermal_zone_device_priv(tz);
+
+	if (sensor->temp == THERMAL_TEMP_INVALID)
+		return -EINVAL;
+
+	/*
+	 * Cluster temperatures swing faster than polling can track, so a
+	 * two-sample delta is unreliable.
+	 */
+	*trend = sensor->temp >= trip->temperature ? THERMAL_TREND_RAISING :
+						      THERMAL_TREND_DROPPING;
 
 	return 0;
 }
@@ -414,6 +435,7 @@ static int acpm_tmu_change_mode(struct thermal_zone_device *tz,
 static const struct thermal_zone_device_ops acpm_tmu_sensor_ops = {
 	.change_mode = acpm_tmu_change_mode,
 	.get_temp = acpm_tmu_get_temp,
+	.get_trend = acpm_tmu_get_trend,
 	.set_trips = acpm_tmu_set_trips,
 	.set_trip_temp = acpm_tmu_set_trip_temp,
 };
@@ -569,6 +591,7 @@ static int acpm_tmu_probe(struct platform_device *pdev)
 		sensor->group = &data->sensor_groups[i];
 		sensor->priv = priv;
 		sensor->high = INT_MAX;
+		sensor->temp = THERMAL_TEMP_INVALID;
 
 		tzd = devm_thermal_of_zone_register(dev, i, sensor,
 						    &acpm_tmu_sensor_ops);

-- 
2.56.1.915.g69d5ec7298-goog


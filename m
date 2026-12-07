Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662398;
	b=JiFMIt24nESau+I5j0Aq5UJOheq8h2j+LbgFpRUsKN6HtOhcna2uE5jJnFM3tZr2VM+N
	 FWcwG/SpxjlmSZH4xMIwRtQXckCmUOv1sz16LSDxp6PIAa+98M4Ll1Fq/sV/eKgCeEcPM
	 7L8hIdp/riQ1NpHSQOzg9Dydeb0W8nWj6cEMNtmuuJEAFYxQ7JFBIiU5kWgt+uBq0EWfB
	 iD1UhsBuL7BI6C6lGloSDW1dafGdUKdpc4NqcLaGqtZlC98snzf+fDxyN4+SZ7O2BSUrk
	 HfePAsilS4Ck0QPykYerktqt2zNbgE3xXiuQMTw7GfJjCWn1FBEIMbdVfn8WENXHr9A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662398;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=1Hq1a44NOMvJJ8mmAm5HmTJZLROkfct3LrKLCLPuUks=;
	b=2tW6fjhE4ENt3/GEOAi1AGI53GLw65AMO2/+L0YuPtzLrfxKaALzeV8+ZQ3lGAg6Faxc
	 21nalLBCYM/Q3XDiC9XMiukpx0mCu6UwBBUrTTuUcXJoa5YEQHnYitrKyMtS5c0kuCO2p
	 RLjoll7lCOgoQMv4yMF7ON4bgPlG0vlZDhYRUHiVEJYOFRSoCFMN7Ba4opIARwBIi8vmC
	 F5bMZT4YkNuNezKB20tJP3hbObenTQlSnsIDfKE7g7J37v45TdsjrujKsyZLQlrzI3XXt
	 kpeFck5DOU2ozIENKXYK4RpUNJxCE54ncfBY1TCP2+fhmBg0+h9uyxnVnNn8UTAYtHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=bx9boGUF;
	arc=none smtp.remote-ip=209.85.208.47
Received: from mail-ed1-f47.google.com (mail-ed1-f47.google.com [209.85.208.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5A4E60A261A
	for <linux-samsung-soc@vger.kernel.org>; Mon,  7 Dec 2026 16:53:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5A4E60A261A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=bx9boGUF
Received: by mail-ed1-f47.google.com with SMTP id 4fb4d7f45d1cf-6b8c60e0d39so4439388a12.2
        for <linux-samsung-soc@vger.kernel.org>; Mon, 07 Dec 2026 08:53:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796662396; x=1797267196; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1Hq1a44NOMvJJ8mmAm5HmTJZLROkfct3LrKLCLPuUks=;
        b=bx9boGUFBM1Xu3D513wBnkR+ND+gRNH56+zVQNe8+LA6CyBCz13I7yVVs53q80dQZt
         OmRQVFXnjYTFa54GAM8BTbQwvv17f77zlHvJ3yDHEwliI57IFhcFXSPhPFX1YLfcHQiE
         WWycjUW9AgvPUd1BIxzoKbHt0msGsGzHyzzQekx5Y6TO0YKIGK0cNq5FdrwZxKoIycfl
         MaZ7v8NMAvJ5X/lO9b3REn9USQwOKCEPqe3gTRIKhOp2gRfCYAqf+1qZHMxOz+1EbDvp
         6KKeF3mdUxghfVlP++STqp17zuUCR8yIc2w2Lz59HSI/3IUr4pbEwr0xuUHazTgVI/us
         g4/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662396; x=1797267196;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1Hq1a44NOMvJJ8mmAm5HmTJZLROkfct3LrKLCLPuUks=;
        b=hxfqGmb0G9+hRr61jr/UvDAHLIbK5HVTH5qBtj+fZReUJNo5JPD3vFmsaipbeFaoHW
         C46Mj+kaYu4fB/9qw4ICovZk5R5TvGtb/EihgGXDOE0nFIgmgXfjihEUMfa32IKG2Uzh
         dTAab1pU5GIi89AQ/d9qfr1cuS/F2agBuoFxAFb7jYm0x1irxLYFO+cPvBEyW+d6Zx2J
         4hSl5m+fkZVHglsAJXDDSY7zNUMwT38kFoF2sgyLP/sRe9bJFRhVOVT2qQh5vJH9ur/0
         T13VZ8fIWS3SbFLhyku6tVMlQIZTSXSmv3i6dnQs2GUxylRGSK2snd5KmRLbTYBP2haA
         ixxw==
X-Forwarded-Encrypted: i=1; AL+hErECy03tLu9Tl3ah9WlA0FaklHO2BsjjyOpC6EZgK1hLSNFN7WFOMz7JeQ4mypZHHkoiX8fWka2VYUGWWHwcElBArg==@vger.kernel.org
X-Gm-Message-State: AB4q+uFnOzbx3VfpR+djxijwTIFEsDpH9XQRhU0v/nWag8nUZrMkCd+Q
	bUGjV1JXDFIWWzX3u5m4i7xMV+HTyShhE+3LVDatWSHj7CUfWFfkWQHe6iJi1xuOpyZJx0BC5/r
	B4J8sfXS19Q==
X-Gm-Gg: AZFdTZc9Jp1jqosI7TS+i/bMDOdUAcyC3ioYDrcalQcOQxWU0gGDnRI3np77IKLpMXG
	rZRFBRyxhDDEI+rXaBUGgo0oSOOLn6qfEzMrDngiOjv0eLgiS1EJsUf91EyGfc14CCW0X9jCrRU
	HgW06rzGpScgh9PMZcGZf509MO5qeMTwMd7c+/WqZP0YtTgqxulrGRAlv7Okw4MKvAPfYNqzuI2
	svQj6QZVkJt9w3ENRjaXbLM+6dPS+jjHIXTQ5ld5zcFjNkVweT3SuPcRMrxx2PmHJHLIl1fJx/6
	+9pHAbGkD0XJjdkqTztj6QgULY44tt9nlf4wtFDbcc0kKSuyAofjwbMj9rfzGEo6XmEvdEtwzf5
	rr1xAJ1SYmVglMs71IIFTWd0HYDBvOUs3+s+wGrZDDBoA4dn//37oCMq61LHQr1y7wo6h5KcqZB
	emOm5gZDhhHAUg2YFBChzHvUza1oyYSYEnrCXBhCvz7Bioqk082Bbx+JXvvoleM7zrUzj7fXNln
	TxUpE+16B08QQSqNrqDKA7pzxSNoaBSoKkT55UlI1cuYSeS108JnBMI84qqjKx8asYAiaQJLbl/
	/n8/J6gD5hSIvTmennJ/aX/l6IJq99TOuOCeJTLb083MCO/n/EJHyhKgImfrJIjaMDJLbwOkPM9
	2RQ40++T8geSjfRZ+0g==
X-Received: by 2002:a05:6402:4515:b0:6b6:f5b0:88b3 with SMTP id 4fb4d7f45d1cf-6bcc04e3f0amr6369682a12.3.1796662396411;
        Mon, 07 Dec 2026 08:53:16 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbc00ed87sm3419771a12.34.2026.12.07.08.53.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:53:16 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Mon, 07 Dec 2026 16:53:07 +0000
Subject: [PATCH v3 7/7] thermal/drivers/samsung: acpm-tmu: add .get_trend()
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
Message-Id: <20261207-b4-acpm-tmu-irq-storm-v3-7-cf7a288d17cb@linaro.org>
References: <20261207-b4-acpm-tmu-irq-storm-v3-0-cf7a288d17cb@linaro.org>
In-Reply-To: <20261207-b4-acpm-tmu-irq-storm-v3-0-cf7a288d17cb@linaro.org>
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

While a passive trip of a CPU zone is crossed, the falling comparator
is parked and the thermal core only samples the zone at its passive
polling period and when the zone reaches high. Because cluster
temperatures swing by 15 K or more within 15 ms (heating under load or
hardware-throttling at the hot trip), the core's two-sample trend lags
the zone and step_wise lets the big cluster run into the hot trip,
where the hardware throttles it.

Add .get_trend() to report rising at or above the trip and dropping
below it, caching the last .get_temp() reading under tz->lock.

Pixel 6, non-debug kernel, 250 ms polling, one boot, 2 to 3 runs per
cell, measured without
"thermal/drivers/samsung: acpm-tmu: honour low if unpolled". That patch
never arms the falling comparator with the trips used here, so it does
not change these runs. Columns are TMU interrupts, peak temperature of
the big cluster zone and the throughput of a busy loop on the two
Cortex-X1 cores in million iterations per second.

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
index 6331bec60b43..c6dd81d529cb 100644
--- a/drivers/thermal/samsung/acpm-tmu.c
+++ b/drivers/thermal/samsung/acpm-tmu.c
@@ -80,9 +80,10 @@ struct acpm_tmu_sensor {
 	enum thermal_device_mode mode;
 	bool enabled;
 	int fall_low; /* -INT_MAX while FALL[0] is parked */
-	/* Last requested window, protected by the thermal zone lock */
+	/* Protected by the thermal zone lock */
 	int low;
 	int high;
+	int temp;
 };
 
 struct acpm_tmu_priv {
@@ -235,6 +236,26 @@ static int acpm_tmu_get_temp(struct thermal_zone_device *tz, int *temp)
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
@@ -444,6 +465,7 @@ static int acpm_tmu_change_mode(struct thermal_zone_device *tz,
 static const struct thermal_zone_device_ops acpm_tmu_sensor_ops = {
 	.change_mode = acpm_tmu_change_mode,
 	.get_temp = acpm_tmu_get_temp,
+	.get_trend = acpm_tmu_get_trend,
 	.set_trips = acpm_tmu_set_trips,
 	.set_trip_temp = acpm_tmu_set_trip_temp,
 };
@@ -624,6 +646,7 @@ static int acpm_tmu_probe(struct platform_device *pdev)
 		sensor->fall_low = -INT_MAX;
 		sensor->low = -INT_MAX;
 		sensor->high = INT_MAX;
+		sensor->temp = THERMAL_TEMP_INVALID;
 
 		tzd = devm_thermal_of_zone_register(dev, i, sensor,
 						    &acpm_tmu_sensor_ops);

-- 
2.56.1.915.g69d5ec7298-goog


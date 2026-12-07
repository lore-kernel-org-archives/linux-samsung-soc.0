Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796662394;
	b=vxtmsaE6qYIGubS0lcewQ8hNaq9U9pFe4D1ZAEsJT8j0YA1KdGmSx3wma9nU/v16jxLU
	 1mVOqljJuzJOQxGvVEfMKdLsrrdBao87PL45p3zQYdSC/HHwO+7dtl+PGRqp7vtdAO3Rl
	 LFDg14xw0kgeQ8MBzimvp9CBpbCAjEM8vtbuK6nYawa9O5Har7/AwYQiLXETlLv3A5hGM
	 DBNJee9AUXwJ+EBjOFmmco0nYeG6fOirMUqCqKW8664iegcEyIDwrUIS+zovm+pKI/Y7b
	 CQlmbUtcT0K7MtVc9HYpFvRPNzKm+4u2KLFLFz5zNO/CO1QwWvfs27/UQoHjlVBxcEw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796662394;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Y5sPyjrXRYRfdqUvdxFZm4YrjB6b04SXsoeAWYGOMho=;
	b=r3IecApeXvCuhaR4EfXlkGjnZmTbPaf8SL7A2KVsqc9rFnIG75nnc7KlvL1WDYWGsu66
	 X5fHoYuxytT0NgwiH1H3OUrPqB91tHnckG9zIj6rgfUgy4xPUQgFRaum1XuTgDYhiQPJ2
	 YXmlNnXCu4WEvONdszAuROTRb5mN9HGWp8BRsd2Tv0gU+G67RFgATOMmmXi3Q5WtruV0s
	 ZwXXHp3lGehjgUSwH/mmR8iPg9qS/+/wXGNGmsaY9X0DFQ735+4PML3lAjpAMqnIBy9xA
	 msiL4vuFklQl0+QsoJlVEvs+etSmIKpW9v3HND5xtXCu9gGwc7nIiSen2gWBplmhjZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=jVgOzlle;
	arc=none smtp.remote-ip=209.85.208.45
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com [209.85.208.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CB7B606A6B0
	for <linux-samsung-soc@vger.kernel.org>; Mon,  7 Dec 2026 16:53:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CB7B606A6B0
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=jVgOzlle
Received: by mail-ed1-f45.google.com with SMTP id 4fb4d7f45d1cf-6ba380cd8dbso138635a12.3
        for <linux-samsung-soc@vger.kernel.org>; Mon, 07 Dec 2026 08:53:14 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796662393; x=1797267193; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Y5sPyjrXRYRfdqUvdxFZm4YrjB6b04SXsoeAWYGOMho=;
        b=jVgOzlleY9W6T3nn8CNl0j1nRm50vOdnQ3DeNciagtdC72NPyxSZDGMulau72eUfZk
         1zC7+Eyj1xmfnELuCsYiMGaJEMJnVuCxm6NqoT0u5u38jGyJsxvJbVj2GKii82JzL6oU
         V1dAwFUska+A7GX2IHXAK4D1Ki85ypI35MocIKRmv+qhoGQMlNNzKwLWR6GhFD2cIam+
         gOh9yZB5NWhnj/ap9yWzwjO3nvMCUwJbiZSHEoeaoJtwvlPlJ1ixl0kUcDHFZwjQF2NX
         7DWhIm51uOAknvyizg56fsOBRhUH5VJLWG0bVV3iQy1PJP+Emw9cgQWGF1Ik3rl8j+R8
         YuGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796662393; x=1797267193;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Y5sPyjrXRYRfdqUvdxFZm4YrjB6b04SXsoeAWYGOMho=;
        b=Cy/woScbCHa3H/dz7M13Ot7eHgbLURikRe3SBgb7VhQjRKkMpsjxLLEOah9MpXK3jr
         1sjywcICRnf/6XOGLIFJ9SMKzQrNaMgpNChWbg7lTUl3gLbWTCivX/p+jsk22bsTWpW9
         J3Ps0d1sf22Go+0IjEM1sWBYsTsb52nW5Zw3vUVKy2HBY99m2AJB8tSTgpjdvFHYD9+B
         oED+AStPiFS1i8LiwBWBCrp90BEzChqjfVj6htLlQ0lFsO70x4Eg+Nlo9BYUptjC1B1V
         DIKhSUj9LvEWlyq+n70Y3G8UPquFsr4IO3xh/eVx+UDfHW4qmo1HUEGKvgNOc2KyqP/3
         DC4A==
X-Forwarded-Encrypted: i=1; AL+hErGqkPCTh1SnY4T7KgkVwAVZFiJt0+PErIzBrHRb57pbnldhpVJxVW4FxNK+50iN/XDOrMYWtZAANG+yIshBiEFFNQ==@vger.kernel.org
X-Gm-Message-State: AB4q+uG6wcCbXZwmeLIeCOWKDc/rGgdFHQSIB+Jqy/Gydgoe47jBGkws
	vdjaCSnj645wII1Yejafrkdo9F0VTzeU8oGQG4J0+7d0PaO4NRbSt22yJHH5AsHMG8csZyUOkCO
	+Pb8ygO/6PA==
X-Gm-Gg: AZFdTZcoUegQXNzNdLvhsvQeKX5wbXzXZciHg3H3yzu8WJ3UgS4PrjUWN103Bi79OOF
	Q/1dO8tk7pJHaqe6NRy/iTFalppr7QkZDQvJatgJEx0J07lbB4FaV3GR9F36E15fOuygjdOwrtT
	lzJCB0GMHVc8W4lu8ABwBYD9RboJChfHfzRGmzLtki/CZWxv17Enoee0WWpst0oTMZlooCzMmr3
	8ZMGuuNt3CrbTn0Y0zNZkKEMnUnN3GzOK5YXUA+qaKwDLYKQ18sSIhyqX4hnSA/+Q9QFX+5+Z7g
	KPh2ZOTgClEQBm0xy8uFNEa8avwkcWtZ3Y9Fx6vweL7NeYlNwNym9r9DjFZ73FWksunFhgruFVa
	bxB+IMwiYnhVTPvEh9FumddVo3XpqobsMKE1CV0Y0bN6y5wc+VfJgtNPb153t3zNeL778NEMffb
	JH0UOYgZwRahRdX8998DGEEI+PywUUq+63Wbvj1jVimZ4OqD7rKAFCg1ffgzzWu71wLwnE/5Mcz
	NjdIC2Zg0lvMdW06Esq5syMWVY3A77KDhjJ3vBw5ZNts9F3OPorNzqIvYWW/edt3LmmWEzHOKFM
	K/zw1rRkS7mZkaCxIHuqgDCZXTu2mHIIzyS9Iz602Z1a/YsDHgDHiIAn6m7N1X4WlX2eFRtO9zP
	GGEvAYj53aqRj2a4UTrw=
X-Received: by 2002:a05:6402:24a0:b0:6b7:cb04:7370 with SMTP id 4fb4d7f45d1cf-6bcc0c4d1d2mr6491316a12.12.1796662393127;
        Mon, 07 Dec 2026 08:53:13 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6bcbc00ed87sm3419771a12.34.2026.12.07.08.53.11
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 08:53:12 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Mon, 07 Dec 2026 16:53:04 +0000
Subject: [PATCH v3 4/7] thermal/drivers/samsung: acpm-tmu: OR pending bits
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
Message-Id: <20261207-b4-acpm-tmu-irq-storm-v3-4-cf7a288d17cb@linaro.org>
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
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>, 
 stable@vger.kernel.org
X-Mailer: b4 0.14.3

Each probe of a sensor group has its own pending register, so stopping
at the first non-zero probe in acpm_tmu_clear_pending_irq() prevents
the interrupt handler from seeing which comparators fired across the
group.

OR the pending registers of all probes of the group and return the
result. No functional change intended: the handler still clears the
interrupt and notifies the thermal core if any bit is pending.
"thermal/drivers/samsung: acpm-tmu: fix IRQ storm" uses the returned
bits to decide whether to notify the thermal core, so this is marked
for stable as well.

Cc: stable@vger.kernel.org
Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/thermal/samsung/acpm-tmu.c | 19 ++++++++-----------
 1 file changed, 8 insertions(+), 11 deletions(-)

diff --git a/drivers/thermal/samsung/acpm-tmu.c b/drivers/thermal/samsung/acpm-tmu.c
index 08856d713d5d..56f0b6c70519 100644
--- a/drivers/thermal/samsung/acpm-tmu.c
+++ b/drivers/thermal/samsung/acpm-tmu.c
@@ -393,12 +393,12 @@ static const struct thermal_zone_device_ops acpm_tmu_sensor_ops = {
 	.set_trip_temp = acpm_tmu_set_trip_temp,
 };
 
-static bool acpm_tmu_clear_pending_irq(struct acpm_tmu_sensor *sensor)
+static u32 acpm_tmu_clear_pending_irq(struct acpm_tmu_sensor *sensor)
 {
 	struct acpm_tmu_priv *priv = sensor->priv;
 	const struct acpm_tmu_ops *ops = &priv->handle->ops->tmu;
 	unsigned long mask = sensor->group->mask;
-	bool pending_irq = false;
+	u32 pending = 0;
 	int i, ret;
 	u32 val;
 
@@ -407,16 +407,13 @@ static bool acpm_tmu_clear_pending_irq(struct acpm_tmu_sensor *sensor)
 	for_each_set_bit(i, &mask, EXYNOS_TMU_SENSORS_MAX_COUNT) {
 		ret = regmap_field_read(priv->regmap_fields[i], &val);
 		if (ret)
-			return false;
+			return 0;
 
-		if (val) {
-			pending_irq = true;
-			break;
-		}
+		pending |= val;
 	}
 
-	if (!pending_irq)
-		return false;
+	if (!pending)
+		return 0;
 
 	ret = ops->clear_tz_irq(priv->handle, priv->mbox_chan_id,
 				sensor->group->id);
@@ -424,10 +421,10 @@ static bool acpm_tmu_clear_pending_irq(struct acpm_tmu_sensor *sensor)
 		dev_err_ratelimited(priv->dev,
 				    "Sensor %u: failed to clear IRQ (%d)\n",
 				    sensor->group->id, ret);
-		return false;
+		return 0;
 	}
 
-	return true;
+	return pending;
 }
 
 static irqreturn_t acpm_tmu_thread_fn(int irq, void *id)

-- 
2.56.1.915.g69d5ec7298-goog


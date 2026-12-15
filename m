Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797339456;
	b=HVefom5p0MyBFe7/6tLMT8vVHdKTnZZOJkXZYd1A0T+8tys76Hjmsmk99EjOB2BEhqjT
	 C8de/QfIZYn9c4kxXmsV+1aG8tf86NvQi9oFGGNX29Ddvh/WAnCJwr9mfpc/bvcmYpTgM
	 sT/yJ3DF5Fim2pLK5UGRWUS3RSozQaiw7Q6FnTkE26Q0J/xgGzSbEOV5EchHxijYSL/i3
	 FRnjLsBmzsf5RW++pNMRH1mgJG+Uiyxfp5awR4CorSXOxSDsClBvvaw1+zHOKjvrsTS+z
	 6c4mcSLOd4glo0XEIx9YuICL18pH1k6bcmJhXFvt793Egq2irjviWajugwJ0oN+AgXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797339456;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=wz6Xb0RR4+l4Bq4EhLoG9QL7dwVITCphIb7tutDEAos=;
	b=KvWMgoOmL2JEE1q0Nxrh6LFLHzIHzUMjleXpGPM9RO48exOUMRg7uSGqFhMyS5Ix1Nb1
	 YjHAK/Khp2UJrEUpEg0XpN0Od1vcfXyXq9btjjqSHZAT4XUPRRStj4p4T3Z7VAz1VpjOe
	 oPEw5ICRv0hYGgTmAlwVq002EwkU1/cANHvqDXnWEs6DrLRqFtBN9WT7H2ctub2BdxFZm
	 kB3qvR19uwRAEfRJAu3rbdPk5pgvJQjksQym3WK7y6cJjXZm5jxRBt3adyWVxvVqHgcO+
	 cn7uf2OSFhPyVBsZLOwSiHOvT/5/8fc4b0zX0Y+tIt0/I6OY7RQTLc/kXx7ybNU2/Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=dR8WtBdq;
	arc=none smtp.remote-ip=209.85.208.52
Received: from mail-ed1-f52.google.com (mail-ed1-f52.google.com [209.85.208.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53CDF606A6B4
	for <linux-samsung-soc@vger.kernel.org>; Tue, 15 Dec 2026 12:57:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53CDF606A6B4
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=dR8WtBdq
Received: by mail-ed1-f52.google.com with SMTP id 4fb4d7f45d1cf-6b47c1a3c74so796543a12.3
        for <linux-samsung-soc@vger.kernel.org>; Tue, 15 Dec 2026 04:57:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797339455; x=1797944255; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wz6Xb0RR4+l4Bq4EhLoG9QL7dwVITCphIb7tutDEAos=;
        b=dR8WtBdqC5WShi+2sZA5af5cPyT5w31XItBI7+dQZSCXdmlAAgsuJgT76sBZ2VnAET
         StXf4yRV0KiZU8DNyLDfJ86te6oiABwmDbqsYf7ZB70AxnxYVkuyuoAScWMGg5KR1kc/
         W0iuBOiAVtrGAJvASnOW11A7c8MCXkI8gbFFvQEtQ6urZvKvlwWvp3mipa7W+Q2AE5lT
         EV5F6j1xMk4thlrDmSuZ/NljQe3RPji3L6jbNGqLjnxLEjk2vHVfbTQoyYyrLd+iiyvP
         j5je+IeZphBqj9cYNrYGcAEHTc6IJJG9FxawQAN414UWTsNv/iraE8uP27FO1We1v5Ub
         vs1g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797339455; x=1797944255;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=wz6Xb0RR4+l4Bq4EhLoG9QL7dwVITCphIb7tutDEAos=;
        b=VOvHbMQQ44dydaMyBqDPK0m0ApuHdvRF92Y0hkDQCCb1tJOkT1y3XTFhP4Q7Pgteak
         5pcEjibpwcTxuXg84YC0MuL9PUBnZu1S1FERz2Kc0xjrWgs+TrIfHfkvFLFRP9BkzsEV
         rdd473iAGuUdgPKZ7Jv3BPlAiU2cL+oox+0soajWrdRuRFfa/CFY164Cf3rvAvG0dL5J
         L8M9GxK7MjjEZeEEWGzrI8C3cMGrNY9jSettN467xjLKVViUJCRP/G8IcI8/8pmgkTsS
         FO+zsKa6Aoga95Ru5kOWpkwm/JpA5jn8Ow7fJgRsS7hjOedKHyIBhdSP/BJxQlHCHGnn
         sEFQ==
X-Forwarded-Encrypted: i=1; AL+hErFndi7+K0O6arvXCeVWC3MwcnwgK9e5jLh7lxiEsqvZ7F0bL2TJdF2nYocuQhvwTmPyo6iQWlLI+RfQ9ZClVNx3jA==@vger.kernel.org
X-Gm-Message-State: AB4q+uEzUUj0IShJD8A+gNY9za6Oc0EO2N3qp3/UsuLR9WzxD48fRH67
	hsLp0j7z51VyUka97Z/QFNYHMK9/rluTOpEuvdtwE0Mdl2JHrVyoTRGUymDc0wI7C5Q=
X-Gm-Gg: AZFdTZfJbNOf/B1d3id3BZwouWzl+e2eVL7KlrhaefsgigBDW2YP3w0bmtSY1vVEfgh
	qYCrVxBp0cDJrQRg0H0aItBQF1qxehuN3/G3uvPHyUD395lPX1UpppJszGqPkY48Bzo5ylPLe++
	iICXCdu949ck6tAOENu0MHhVucW/NRVWuiOir9QKoyx0tqadUvBLrwXluN8WPesPHjtLh24IeuG
	Bmjd6ofB95rYpBtUwDjzIGlb5HACaK1wXIBgi/GXSFPwZFYdqfWhXQbUNgWRJcK0yDIFfOJUvW0
	jIJzRXXTQA/dsALKqIGJbZcqyCFB8IVYJ2/fceB8DpzIyTacGS6LVFAlbVL4hPYFyCQz7mkHorw
	mi2a4+Lav5ED0pEoT4rEP28VEzff3o0wFtdDmnml6dzK8qd+KZSLkZIRN6kx1Szqx3HPgwSYKt/
	TeFPWUBG/ol+4iFjCfLIMizcHwFSGi3uI/ivjWngOnd/fsGsU+C3ZjvWAdld7vvVX7fGJB/Mxfr
	M35MhUUICeKQn5+S1nk0SL2Uy/GgwVQWhmpDLq2jD1tltAdmyDrIIDubhzXcWSgCoI8AUoR+Dfr
	G6lkapFrWgIWy+YZ3Fs+C8i6u8/7qFsyKkfTQGU/YeZM08l3t1B54WvYQ39hWJAmfnWS2L+nKjd
	zWDP+cbOImGn9gfXr2tco+DazDrjDs6IY8+FPgh926ldg2qe9hMvhnvQP8vaF
X-Received: by 2002:a05:6402:ce52:10b0:6bb:1354:220f with SMTP id 4fb4d7f45d1cf-6c7fae8209cmr965433a12.36.1797339454471;
        Tue, 15 Dec 2026 04:57:34 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805650f89sm617405a12.12.2026.12.15.04.57.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:57:34 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Tue, 15 Dec 2026 12:57:30 +0000
Subject: [PATCH v4 5/7] thermal/drivers/samsung: acpm-tmu: OR pending bits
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
Message-Id: <20261215-b4-acpm-tmu-irq-storm-v4-5-46402d9fa4d8@linaro.org>
References: <20261215-b4-acpm-tmu-irq-storm-v4-0-46402d9fa4d8@linaro.org>
In-Reply-To: <20261215-b4-acpm-tmu-irq-storm-v4-0-46402d9fa4d8@linaro.org>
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
 Juan Yescas <jyescas@google.com>, kernel-team@android.com, 
 linux-samsung-soc@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 linux-pm@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.14.3

Each probe of a sensor group has its own pending register, so stopping
at the first non-zero probe in acpm_tmu_clear_pending_irq() prevents
the interrupt handler from seeing which comparators fired across the
group.

OR the pending registers of all probes of the group and return the
result. No functional change intended: the handler still clears the
interrupt and notifies the thermal core if any bit is pending.
"thermal/drivers/samsung: acpm-tmu: fix IRQ storm" uses the returned
bits to decide whether to notify the thermal core.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/thermal/samsung/acpm-tmu.c | 19 ++++++++-----------
 1 file changed, 8 insertions(+), 11 deletions(-)

diff --git a/drivers/thermal/samsung/acpm-tmu.c b/drivers/thermal/samsung/acpm-tmu.c
index 4490602fa182..00e43746945d 100644
--- a/drivers/thermal/samsung/acpm-tmu.c
+++ b/drivers/thermal/samsung/acpm-tmu.c
@@ -419,12 +419,12 @@ static const struct thermal_zone_device_ops acpm_tmu_sensor_ops = {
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
 
@@ -433,16 +433,13 @@ static bool acpm_tmu_clear_pending_irq(struct acpm_tmu_sensor *sensor)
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
@@ -450,10 +447,10 @@ static bool acpm_tmu_clear_pending_irq(struct acpm_tmu_sensor *sensor)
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
2.56.1.987.g2ec0ab4260-goog


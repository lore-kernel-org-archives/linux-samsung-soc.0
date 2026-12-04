Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796378730;
	b=HeScTNfGLOZXDQBlrmxkXQC0INyngbbv7D6lvsdiIW8WExF1TnLYDJb/qrTnKZ6EPA74
	 k+1b9r/giY7UgVerei6VyDffSEh8j1lqTFFh2la6O2N08P+uZskE5WWsiuburp6wfn8Ip
	 R6jXKT6LUMiTexyywgIa6iekCfXTbiVU5BrpyO3EAIic8pkh2Z5dzxAZaetxK8UtVQgdx
	 REwVIv9OyuLlkixjGPKPvGcFkmmqL7jXJfV//Dm9spOpNg7hhiVHBf2TDUgbmGYMB2f/s
	 qEo7MTANFnixbGyaAfncR1WD7ekGmYk65wbh4RWJmkaJgukpavAgTHtUB048d4QRmyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796378730;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Jj4zbigrIJUiqQJfCinejQiXmC4HvKrpHgRDl8tDuUM=;
	b=JqP86V4IJ4B9kWqgkShRlquYumPmEToi66O4Utxb4+OinN4sCp8NIDAwyHyZgFS/fFt3
	 5CpsyPHS9owjeLL4pUJ+vXhJ628DfC7sQanXVo9Vo2arsFpmRYrArxn0bkGDijY1N3Hqe
	 CRw+i063utfxUqyTjm4ul3qllyiZ49WxcEiYPOmqS7gTckoudSbmyiqeSxyFkIXXtFxpx
	 XIlsRT644EtDT3AAEUl1iO71jTmzYS9jsKWDpIgwA8S/qN/i+inDceS34hDi+jYaoNERy
	 QTBBoOVozMWryg1ITGxrsD90MgoM0RoGI06zSUCwYDfjEHkK62KDrUlUUANINgEZwsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=w7qdH78H;
	arc=none smtp.remote-ip=209.85.208.46
Received: from mail-ed1-f46.google.com (mail-ed1-f46.google.com [209.85.208.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A838606A336
	for <linux-samsung-soc@vger.kernel.org>; Fri,  4 Dec 2026 10:05:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A838606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=w7qdH78H
Received: by mail-ed1-f46.google.com with SMTP id 4fb4d7f45d1cf-6b47c1a3c74so910411a12.3
        for <linux-samsung-soc@vger.kernel.org>; Fri, 04 Dec 2026 02:05:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796378728; x=1796983528; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Jj4zbigrIJUiqQJfCinejQiXmC4HvKrpHgRDl8tDuUM=;
        b=w7qdH78HImvA7MyILWdE0dv7jGR4wm8XEBaNFzj/pAgfokKBx+IViAn9A5elWXv0wM
         3BdjPbYOCgbM/emYwOs3RslQ8hg4TO+fkKMnGFyLxQbv51icvSIPaJuax4MGT6DxHb4o
         4lnMvgylKehBuZTaUvX5J00m5agtW7btQD/RZTUP6CNx1ZTRzofcgwJKM8qZP01IfNv4
         hK0iwNCa4uQMmZd6hZVL5eduUQYHwBiWYGG8phihd1lEbjUgUtOIGa4xW+Ebwz3zBpwE
         j4SLjpnBAGiOYJqbHQDBIhwaO0k3OnEqAE4RRxDkqXAnQP2N8d4sNcapvG2JlFqdOJKc
         k50Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796378728; x=1796983528;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Jj4zbigrIJUiqQJfCinejQiXmC4HvKrpHgRDl8tDuUM=;
        b=dtqSwr+W9quCujlYhS5ZAay/oXFBWbzAhNGeywpLlk/1obweP/d+YeK4R8zp1MGOaf
         1I0AxjxVgqZ189e+/ZWMK+XCKrjNWeUc+7RNRJPVJjde87sd0Dc+qMs7LAzAQndJA6DA
         yZw/E1vgwWuMSiwNQEe9wwslkRnke7vGtX00mvkzXNyAHolKS+vGXF1gV0xOimSEz7bJ
         Y3VmOwVR6CM2P1TlUBbBBzy3MqKR3s7bO/db3SD8a150d3Ruv9fcQsW0BtFIHBtM+J8C
         S1sFzVqzwK23ybFrRxjFV4csdC6cFkL9woDfzFT+3QVPzZJH7/QNVBbvR4TmlI67ZM/T
         +ATg==
X-Forwarded-Encrypted: i=1; AL+hErGovs3fAmjGNK7LE+QuigbMvjmZNohm2ItHorMyeoo6xmC5CCzWENbl/81GYV9yjeVeqHL5/QjHkHzuJFN9vzkHuQ==@vger.kernel.org
X-Gm-Message-State: APuU4Z8w9IKhbCLU5O7buARCmDXi81Y0ud916F9MC07LBpl8o4PRKXeJ
	fKLD9HvopilBaP//PtpzdzttSNuObTtTLg9JtRFF8yPOpMncBb37sc4FTJVeLXftr/M=
X-Gm-Gg: AZFdTZcczOFDpzrnCWv62ZJoSvJYurlJvg3QtexhuxqafywmiJbqjvUiXzrjIc+R5FU
	ufgfpH1fpPz9EgKe2n9jjU+HeORVzlAlvkKU/wWSItzBDE98ldFI//jrfqcupeYRcJqLM0GhrzL
	zw9FyyrrYgJzoH/lQbQcdk8rKXaW6p5ZEsS19Wd87BbJqaj/hgzpp5wyFsDZZAbYDRGqowksQYP
	DuuzENMwLNWHKX0EdFZ8B2Md1WJDJ2VYrgbUf1gpslUC1JR2XpBk6kToksZ4wY88mVgZ/AxkWCd
	xTlILgn9kvTIeCrDuUOAHLEHNnlJGg9tkqI8FEbI6UX6k4P+MfxjqTB8aoHHZ+PfOHRuJcOVuUb
	+/Gyfc4krDs+pgyjV89CWUidlOFOJyu8Q+bVATUe1QjbSgRN3jJkjiBYn15vOytivSPNyrXypQa
	AII2Lb9/n24Lox9tTGKXeywWzE9ExuW5udW987tU3fJbaiLrFrKOIdNmCkVTpVykHCsH4HGtWb0
	D+jGZO7tvxy/vNziS99a5y5Ep19SsLLDVxaBeK4gZVwhMdFS+L0qE9jzy1JUcmrLA2MzU2kFC9J
	bRB1SgmLGV8rQgi/aNze7VFgzFkxrDj+bTkrn4TljkopS1u+tj5cTUF+YXpI+jIZIH5rdj7jegx
	mXCUHAGyOGJNfWAVRlg==
X-Received: by 2002:a17:907:a4cb:b0:c52:5bf1:f240 with SMTP id a640c23a62f3a-c5262544c41mr90376566b.31.1796378727949;
        Fri, 04 Dec 2026 02:05:27 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b42be89sm96229666b.59.2026.12.04.02.05.27
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:05:27 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Fri, 04 Dec 2026 10:05:26 +0000
Subject: [PATCH v2 4/6] thermal/drivers/samsung: acpm-tmu: OR pending bits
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
Message-Id: <20261204-b4-acpm-tmu-irq-storm-v2-4-614fe39140ce@linaro.org>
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


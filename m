Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796131191;
	b=El2pwrI/Lk30PmRLgUzTKXbJW7Lwy+oZNLvdTIwecHhHxyVp+H+C7EuD2OpPSDTN78qD
	 /lj1ml+VAx2cD4DX7JEOIXQOr4ljDWXtNa1b87fWor/ioxLFiddawS8i8UTusmgIbPPrP
	 9GP746ThRQd8LUM68RpsNkytjoiZYXD7fJIMd6tISxhae9ln5dJvwXxHxrLtn6QuEAAVi
	 WzULN2J1q1WqMS/emuhDTeo0z/BuZXuILbfXaeRFIsxa35M0KuNUFn7rr3jyiP6Hp3KlD
	 ICDdfdVxi2AMq5p9ErLo0SWYUyzl3uHi/9/d5c6MEhJjLMKQui0ugw+5aQBqgjGKk/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796131191;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=KDTnj7+Aw2W2F6tnDXtAGfUU0KSZQ9Oy9xwJ/nArbck=;
	b=aSLLkePvxZ+09aJKUC9hAxAfUg9R5i20kBZXhM8rBXQSosZUN5wJsSbv127JVvujTaKl
	 XNRcRPmDVL6p7ls/7QuyVxyzNLgtzOvcVRNAXeF+PR5zOrMZVxVbtMaTzTRfzldYDJ+MN
	 oiEIClhsVzWpVB1I6JMkr0KnB/TiTZuywsoWbjcvWw2X6zTRbcp0Wn0aeYqkU90pQTdyi
	 qHKyW+U5Ne5IThlP3bH4W2h3+M68VF7Ay5VCEg8fPhdmD09RKRcfmC6mgifgOtyeN1MYK
	 sghfDRPXuXSv80wc7hM/TZTu15FaH6vVNq4XbTckaemdTGfNYqfXB1wRaAOHjZb5FDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ITy0fqaF;
	arc=none smtp.remote-ip=209.85.218.41
Received: from mail-ej1-f41.google.com (mail-ej1-f41.google.com [209.85.218.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E8BD606A33A
	for <linux-samsung-soc@vger.kernel.org>; Tue,  1 Dec 2026 13:19:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3E8BD606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=ITy0fqaF
Received: by mail-ej1-f41.google.com with SMTP id a640c23a62f3a-c516a1623d0so1486842666b.2
        for <linux-samsung-soc@vger.kernel.org>; Tue, 01 Dec 2026 05:19:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796131189; x=1796735989; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=KDTnj7+Aw2W2F6tnDXtAGfUU0KSZQ9Oy9xwJ/nArbck=;
        b=ITy0fqaFc5PPqBfcTkVB6JpMBO6J4Qe52RuL9xGbALLM+urZuDkMBeuV19SbuNIWh3
         G3KL20gHfk/Dxj76cR9osQOFQhrkhwx8pLwdE6URViKGls1/1MDHfZ97C8yB+0x9AwrQ
         J98Hyf7Pvmy9YQaRxnb0SO5I/Ik3WCqjWQ16omHp5H7OsRJGLvYvLYspKwsWUJWkQ+2v
         RYar8jXOGTHpkihN+zJxvcP2GTKCUR3euaY23MnWRQnDSq6Gp6yR7+muaYunaKkSekmW
         gzrVeRGx8nIySg0Dk4GL/0SW3k/goDxzO2jZKQSsBG7nZlM23hTamBeOoEsXfsu0vY2S
         19ag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796131189; x=1796735989;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KDTnj7+Aw2W2F6tnDXtAGfUU0KSZQ9Oy9xwJ/nArbck=;
        b=OejB+kJ1rQwTVtn/9bGvfRdOLFlsQDl0B+h1tzQ3HZj2PcJuyIPa8EyZEdNrCi4XzG
         eyt72t1ZyinD2iXRlW99jXGsEPm8i2QsoOsyYvaeuMHW6jotMp//9DRI3Ufp1Y1aUNsB
         tcyX4ym3q3DtEIpPAsB+Hy2WqhVaITlQm7TlaSIU4B4n2ojMju6Rgw0FgyBmHxzGX3uf
         KqnxRqss70O0pjBxICjNkbysZYEY7US41h+bTHT0OHrt+Tl477N3ZhV3AHfFZ2Vo/jJo
         fM6L3avgnVllfGmyRpizB5GYhcMtNPCsGWVz4IOlxm7Qqh/Kz271xxlfcv5nPOBM8cnm
         N40A==
X-Forwarded-Encrypted: i=1; AL+hErHwS5Ju4zoubIp2pSM9fw4GmQCOzOiMF8CERywwcCIfngu0IRvymsiqRJVw+iNVirSWez3gI4ecN22Oeg4qKjO50Q==@vger.kernel.org
X-Gm-Message-State: APuU4Z9/ZdpZU0k2AP4hh433G+IHEKzmJ9ka6KvQmgtgqUKSQ0xFK0T1
	C/kYTInuyU4+tSGtNGyTdFRsYUcVVz7yZ15xL9AZn1ZnTVAlfU35oWwp1L4jZ8PpN94=
X-Gm-Gg: AZFdTZcRmejk/X7/5ZuhECe+5m7ul5vfxqF9rWzEJ5AmJlJBZPyKe+hZteJbY3B9dGt
	ulj3zTcGwYusK2oTC0XsronMreHrWPrV6dzXyzqKYGDhDsNacq9S9MKdOrCa1FKJJJsU3Ywi4qI
	p+NVjAZ/h3LWFP+4iCIR2jkMgB22C/ntB2/Ejn6am7NrrFLz0339lnY1DFo9hNaclFKgTdrSx8w
	Xy9eFonGMqK2ss/loC6wb1mUvh+NgZfCpOOrpisF3AeW2JPTi9UEXnoNW4npmSk0Qyhk58P1kEa
	TfuovAxrNuA2grxGIuqq4DqcYjFI5emd7zv1bpnNvVftThu5LyQleDSKLUUPFIe6L8E1HM0s0L0
	wk9KK0AuN1kmEejdjW37awp22ITcFKaOb5PB+DkoDRrGXSymeu1PTyAYD7CVabAkT8Uyn+hm2V9
	EWo5IMLlmWG/1AP+Q1BmiB/46ALnrTwnp6EL/NB5CcDKodm+ER/beajtEMf0JIM9uDk96Y3VPDx
	9ucJiy9zkimLL1rakhFt3cmG/6rJSU0PVggfeGxcnduNuSqsxFLGgAbIGVWgCTNIUuqUnrDn5nD
	BR8g+AqBoWkCgG3Pd6ENx99nmUZ3GbvyBVDbufKyRuU9ztWcRQsvkAx7UijC+Ns+WSL/wml9zmU
	/wDr+HV3V/QttGC7Gwf4H/64diYjZYkpCR+vWRnw=
X-Received: by 2002:a17:906:640d:b0:c50:6bfa:3235 with SMTP id a640c23a62f3a-c513aade1d2mr2430377966b.45.1796131188747;
        Tue, 01 Dec 2026 05:19:48 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c513afc6fb3sm1243292966b.62.2026.12.01.05.19.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 01 Dec 2026 05:19:48 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Tue, 01 Dec 2026 13:19:47 +0000
Subject: [PATCH 3/4] firmware: samsung: acpm: add TMU set_hysteresis op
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
Message-Id: <20261201-b4-acpm-tmu-irq-storm-v1-3-265039ee23d5@linaro.org>
References: <20261201-b4-acpm-tmu-irq-storm-v1-0-265039ee23d5@linaro.org>
In-Reply-To: <20261201-b4-acpm-tmu-irq-storm-v1-0-265039ee23d5@linaro.org>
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

The ACPM TMU protocol has no helper for the ACPM_TMU_HYSTERESIS (0x16)
command, so all eight threshold slots of a zone keep the firmware's
default hysteresis of 5 K.

When a zone is enabled, the firmware programs the falling comparator of
each slot to threshold - hysteresis. A client enabling a slot's
interrupt therefore always gets a falling interrupt 5 K below its
threshold and cannot adjust it.

Add acpm_tmu_set_hysteresis() and expose it through struct acpm_tmu_ops.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/firmware/samsung/exynos-acpm-tmu.c         | 29 +++++++++++++++++-----
 drivers/firmware/samsung/exynos-acpm-tmu.h         |  3 +++
 drivers/firmware/samsung/exynos-acpm.c             |  1 +
 .../linux/firmware/samsung/exynos-acpm-protocol.h  |  3 +++
 4 files changed, 30 insertions(+), 6 deletions(-)

diff --git a/drivers/firmware/samsung/exynos-acpm-tmu.c b/drivers/firmware/samsung/exynos-acpm-tmu.c
index c68d60b4c0b3..c92ab9a00e2a 100644
--- a/drivers/firmware/samsung/exynos-acpm-tmu.c
+++ b/drivers/firmware/samsung/exynos-acpm-tmu.c
@@ -26,6 +26,7 @@
 #define ACPM_TMU_INTEN		0x12
 #define ACPM_TMU_CONTROL	0x13
 #define ACPM_TMU_IRQ_CLEAR	0x14
+#define ACPM_TMU_HYSTERESIS	0x16
 
 #define ACPM_TMU_TX_DATA_LEN	8
 #define ACPM_TMU_RX_DATA_LEN	7
@@ -115,20 +116,20 @@ int acpm_tmu_read_temp(struct acpm_handle *handle, unsigned int acpm_chan_id,
 	return 0;
 }
 
-int acpm_tmu_set_threshold(struct acpm_handle *handle,
-			   unsigned int acpm_chan_id, u8 tz,
-			   const u8 temperature[8], size_t tlen)
+static int acpm_tmu_set_data(struct acpm_handle *handle,
+			     unsigned int acpm_chan_id, u8 type, u8 tz,
+			     const u8 *data, size_t len)
 {
 	union acpm_tmu_msg msg = {0};
 	struct acpm_xfer xfer;
 	int ret;
 
-	if (tlen > ACPM_TMU_TX_DATA_LEN)
+	if (len > ACPM_TMU_TX_DATA_LEN)
 		return -EINVAL;
 
-	msg.tx.type = ACPM_TMU_THRESHOLD;
+	msg.tx.type = type;
 	msg.tx.tzid = tz;
-	memcpy(msg.tx.data, temperature, tlen);
+	memcpy(msg.tx.data, data, len);
 
 	acpm_set_xfer(&xfer, msg.data, ARRAY_SIZE(msg.data), acpm_chan_id,
 		      true);
@@ -140,6 +141,22 @@ int acpm_tmu_set_threshold(struct acpm_handle *handle,
 	return acpm_tmu_to_linux_err(msg.rx.ret);
 }
 
+int acpm_tmu_set_threshold(struct acpm_handle *handle,
+			   unsigned int acpm_chan_id, u8 tz,
+			   const u8 temperature[8], size_t tlen)
+{
+	return acpm_tmu_set_data(handle, acpm_chan_id, ACPM_TMU_THRESHOLD,
+				 tz, temperature, tlen);
+}
+
+int acpm_tmu_set_hysteresis(struct acpm_handle *handle,
+			    unsigned int acpm_chan_id, u8 tz,
+			    const u8 hysteresis[8], size_t hlen)
+{
+	return acpm_tmu_set_data(handle, acpm_chan_id, ACPM_TMU_HYSTERESIS,
+				 tz, hysteresis, hlen);
+}
+
 int acpm_tmu_set_interrupt_enable(struct acpm_handle *handle,
 				  unsigned int acpm_chan_id, u8 tz, u8 inten)
 {
diff --git a/drivers/firmware/samsung/exynos-acpm-tmu.h b/drivers/firmware/samsung/exynos-acpm-tmu.h
index 8b89f29fda67..960bbc86afc8 100644
--- a/drivers/firmware/samsung/exynos-acpm-tmu.h
+++ b/drivers/firmware/samsung/exynos-acpm-tmu.h
@@ -17,6 +17,9 @@ int acpm_tmu_read_temp(struct acpm_handle *handle, unsigned int acpm_chan_id,
 int acpm_tmu_set_threshold(struct acpm_handle *handle,
 			   unsigned int acpm_chan_id, u8 tz,
 			   const u8 temperature[8], size_t tlen);
+int acpm_tmu_set_hysteresis(struct acpm_handle *handle,
+			    unsigned int acpm_chan_id, u8 tz,
+			    const u8 hysteresis[8], size_t hlen);
 int acpm_tmu_set_interrupt_enable(struct acpm_handle *handle,
 				  unsigned int acpm_chan_id, u8 tz, u8 inten);
 int acpm_tmu_tz_control(struct acpm_handle *handle, unsigned int acpm_chan_id,
diff --git a/drivers/firmware/samsung/exynos-acpm.c b/drivers/firmware/samsung/exynos-acpm.c
index a575caf871b9..2080f0267061 100644
--- a/drivers/firmware/samsung/exynos-acpm.c
+++ b/drivers/firmware/samsung/exynos-acpm.c
@@ -689,6 +689,7 @@ static const struct acpm_ops exynos_acpm_driver_ops = {
 		.init = acpm_tmu_init,
 		.read_temp = acpm_tmu_read_temp,
 		.set_threshold = acpm_tmu_set_threshold,
+		.set_hysteresis = acpm_tmu_set_hysteresis,
 		.set_interrupt_enable = acpm_tmu_set_interrupt_enable,
 		.tz_control = acpm_tmu_tz_control,
 		.clear_tz_irq = acpm_tmu_clear_tz_irq,
diff --git a/include/linux/firmware/samsung/exynos-acpm-protocol.h b/include/linux/firmware/samsung/exynos-acpm-protocol.h
index c6b35c0ff300..8d4d3f5a33a8 100644
--- a/include/linux/firmware/samsung/exynos-acpm-protocol.h
+++ b/include/linux/firmware/samsung/exynos-acpm-protocol.h
@@ -41,6 +41,9 @@ struct acpm_tmu_ops {
 	int (*set_threshold)(struct acpm_handle *handle,
 			     unsigned int acpm_chan_id, u8 tz,
 			     const u8 temperature[8], size_t tlen);
+	int (*set_hysteresis)(struct acpm_handle *handle,
+			      unsigned int acpm_chan_id, u8 tz,
+			      const u8 hysteresis[8], size_t hlen);
 	int (*set_interrupt_enable)(struct acpm_handle *handle,
 				    unsigned int acpm_chan_id, u8 tz, u8 inten);
 	int (*tz_control)(struct acpm_handle *handle, unsigned int acpm_chan_id,

-- 
2.56.1.839.g22a8290db9-goog


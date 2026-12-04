Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796378729;
	b=Btx6d7XBCV9PlO/LRp/bCo5rRPlc/16QQhHzmVrU9oxas5nhsoAsG8+He5GX99xRgW5Y
	 d35yX9z/LSWTtGCNa8GoGre6zH/FoCp8jwDT0D2cXe12u+A/StblKtEAsNEpB7qa7X1NN
	 0LDOa4Ne54cicjPHyu+xdWsZb5kJL46TD1U9kz+mSqfXx7evCX6Duda/iu267CPwBenTP
	 so5u0K4ywXYHV5TE3xAxUXT908+Y7ST9LAKQA/jGoVSWT7XePrCUwHwvw/LtKDVz4CZvx
	 JIBGLmuNIneYVL6mSpTj3IoWIFXBIPWUnUQLGDX687F8lH2+IMtlfAhjwYaIhFkw+Sg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796378729;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=kfS1ESzQwYUOfzQ1Cz+IVHAYy8Ld7cc1nY9KpExek+w=;
	b=YylWpFwtjTakw1BqQ7CM3lgsAHRq5Jkb5ONvs5pHc/P9O5ApxDG0fEKAxeAg4Zo3TNdY
	 Lq+lStmaA054jfbjsv0jdVpYhFHq4eg5k1jc9+JwHN19jpeyN87InMz9f6NCK+XRM9dWe
	 IR681TDGzPnPCEp+HHCfVZe2AcnqpcOmxENYBMHDyCruFRg7/nfPiAR9GQSDhEw66B6YD
	 HO3vwrOml2IOwVimFouzwHGbBo8GHrmnfoyNRW6dJMDwUalLY6HOKsJ4HtAtkqpVWynvp
	 miawDJc0uhoJ0USi7v5MbEtEt03hjsMTugxTHIcx4xcdLE3Qt5B1HMWUDuwBHkKrwpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Y39w3al5;
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E49F6606A695
	for <linux-samsung-soc@vger.kernel.org>; Fri,  4 Dec 2026 10:05:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E49F6606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=Y39w3al5
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c525b413cceso131460866b.1
        for <linux-samsung-soc@vger.kernel.org>; Fri, 04 Dec 2026 02:05:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1796378727; x=1796983527; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=kfS1ESzQwYUOfzQ1Cz+IVHAYy8Ld7cc1nY9KpExek+w=;
        b=Y39w3al5XKFveGOgpAeiRvE8BikiDf/S6ED7q5TtNfjM0WNtzEmOVHfRtwuVm6TOE5
         e+syqqRT0rFA5m+tafj8fy1ldQh+LlKr2FAF3s0WItyYbA/yWkDcEssCHHrCVR+XEDbI
         vjXe1PDzmiKFUR/QdWsQzd938joRuSJruWOKvb8mIWkZchaz4+J3/N4ddnQEcF3VX4Yp
         U0IQdHuk9TK0WqWZ6PmqkLxNCcjGcdhzyz/jvbK7ckm+zipfYDTU5o+/1z4B35qePkLs
         islPADk9fvT5epJijPC6+lH/uZmqu9KWuZKh8jKN4ktTkhxhiARSbM2szuUjLkUh95xF
         EbcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796378727; x=1796983527;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=kfS1ESzQwYUOfzQ1Cz+IVHAYy8Ld7cc1nY9KpExek+w=;
        b=hTJbKQa4dJXJw8dD7rgsuA5GEBup3SrBU4Ex5oVnYtJPCP+I8N2B0ciqK4CitQgFsW
         GY0JNeYpW7TMXYw+zvO/4hlv0wTsjyKqA7jMBDyPBaFqeqJg+qQT2mAG+ZAIejVYO0eV
         JJ3y6Juthi5JdE141dDjW8FIxujf3TareDJ+O37OQVTSFh1d0erLUA11nPh/egAmSGi5
         r4nOK80MYOV/hv2QKGdZCzu8T8ZR8GWiz7+KxFb3M09EGxtqbvFcHqCY2s+xRxlVNkZY
         saLICvsLwS55KLJCLWDsedgQKE6e3M8rFJyoS7aSBnS57sEMYc+oQn+tM7zjCofxTovN
         LltQ==
X-Forwarded-Encrypted: i=1; AL+hErHK/53JLvZ5D5F7WTR/f00pUIDPv/tav/tRqaIENgPIESXpb3Sb7KemKs9ZT2oLbSRpTEBAXG/dSLC97LTmbA1Edg==@vger.kernel.org
X-Gm-Message-State: APuU4Z+flhbnzCd69JNEklj972cB3kd9aISd4Vrdu9kF9JAqU8g9OTgq
	phQPpID8UKXqWKHLuFyDbb80N0IgBI+sZnNHcaASdkEq9/klvh9N3u5H/j6xxilDIkY=
X-Gm-Gg: AZFdTZewJjZQjBydK6mBWG/vti5+zwg4HNL09jDKq60ZA3zhpIu/HH8B47OpYUcJnhB
	onq6Gl16oEuF3HcOjdECOi/TsKu3PhkiUreJho70HKs8kh6u8gPnvpEqSwWZWTwCDOYSjyDXeoZ
	xLSI8xKzi6DX/hyoy7m8yi4M8emzSuXlYgSpqDI39WfEu/QI3VhL8BIDsny/hrdfSB+2Nmx+lBr
	b4E4gH3Vkyec+lI4kbNDtnYUKmBZNOP1mgEa/Y1qKhAMVWoCNQ9bi0AZQfXPA8LrcTX/QRbFLum
	aeHHDksrqiT8ivJmW2gNsKy0uAIBixR7lLKJXOzpDVRC0dNQPMuofisVi2XKFReTANfsWnY32eC
	mPsu0e/2uTip3nEvEPwOLDhJOai5+0hd2aAlJv6o6JwxQ3oeCWGu1KnXgEguCXDEphxGa+E0i4x
	emMLCUFP0Od5YxzpN8uND+xgftt8zRc5Tii1WKjzR5SKjLgvCkYm9e6ilCoS1VvHUsfAU9Fgjsd
	q6vtEc7asyZ8qqfgNEXBHOJySU53JxXda7iJhDRZa5IU4oKmP3qOh2UovYDxLA1MDQwF50FHDZq
	NQLtvWHjjRwZW4MWvAyXIZ9rQp35a36onkEWgtMQJmTY+itR9lTrd3zuJLT77qVSoFPT4WVPkf5
	tY5E5+So+TD/GhV0/c9b9b1Up2vdjkvFREBRzeMo=
X-Received: by 2002:a17:906:f5a2:b0:c2e:4292:d27e with SMTP id a640c23a62f3a-c5262546a01mr101250666b.22.1796378727362;
        Fri, 04 Dec 2026 02:05:27 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c525b42be89sm96229666b.59.2026.12.04.02.05.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 02:05:26 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Fri, 04 Dec 2026 10:05:25 +0000
Subject: [PATCH v2 3/6] firmware: samsung: acpm: add TMU set_hysteresis op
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
Message-Id: <20261204-b4-acpm-tmu-irq-storm-v2-3-614fe39140ce@linaro.org>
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
index 15d2f708b0c7..383b27235eb9 100644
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
2.56.1.915.g69d5ec7298-goog


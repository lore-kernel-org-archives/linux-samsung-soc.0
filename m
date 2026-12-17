Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797546859;
	b=hP56QX4hXVdtckjTiTtQjzw3Js7Ka1AIMsohTtdzt6ne1WRxxU6sQe0DkskxFdZxaNJN
	 vKuPTjavk6MUmt7KSRND0m2kKt3bV9ObT5fxT6e2C9RswKnurdi8f/MAuF5h9ZRRuoEo+
	 K1zDmFFXFxH7adQm7/WVHLbmO0IiHHWGGId/L/jR8Iz+qIptwNwtN2D6zTQYCNKUjBBaH
	 TmGGJ6lBRjCeIJFr954H/tFDCoZc0v7xiFaQvEjsHyvsSQ1qA6So5DjOwsHnygCMNQTbP
	 vqqHkG4hDUd4dUtkPfK7EJhfgZj6LCvSo6HAsKZYKIzWF0rdgO92wuXE/M1788TUBUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797546859;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=dv/TP/a/ZJIcEw6V+qLXvtsEAxobntDhRSYt4OnG5kU=;
	b=lTQAF2Hk/7r9Vy1zKmOo3rSwuV9f4Y15fG2/6bOfFBMuUom8ybhx0J8cI1TVglR+9JBe
	 YGJX5o4hxSK/ChhRa3goKOMJA79gNFm3IS+RmXfO5dZ1F0nwAZJ+raE6dDSA2YsQTtJiQ
	 z+5/ClV1bF4vI4vX95x+IUqVgYcPBvI60FKWwwCse2h3GRy0alKlNWEciGX8wvmGUn3wn
	 7rin2uWeg0rW30xqRMb/fwyxC0XHQoPVX1DxiAuRv0249tPforyOKingIHkOtf5XbeU01
	 m0gjMkIjwxp66qLCbzyYAMD5MCJbhlqc52Py26wVgx8nmcHko5L2nsJIKqohLFaj2CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=yDON9+sG;
	arc=none smtp.remote-ip=209.85.218.48
Received: from mail-ej1-f48.google.com (mail-ej1-f48.google.com [209.85.218.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0339E606A6AC
	for <linux-samsung-soc@vger.kernel.org>; Thu, 17 Dec 2026 22:34:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0339E606A6AC
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=yDON9+sG
Received: by mail-ej1-f48.google.com with SMTP id a640c23a62f3a-c55e785b41fso199348366b.2
        for <linux-samsung-soc@vger.kernel.org>; Thu, 17 Dec 2026 14:34:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797546857; x=1798151657; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=dv/TP/a/ZJIcEw6V+qLXvtsEAxobntDhRSYt4OnG5kU=;
        b=yDON9+sG+PT6DQXBQCPrhoHQ/OCJ2UMMTJ84bD++PWq198m+S7wx2V4YChajJCrm//
         E9RPSOLgN0RB89JdMGKeDv84fCFe067vZHJljtjfIvgCUvo6J3/gKO2US0uEoJdm5LKo
         xMxTSrSX+mI09P01rLuK9W65iP2GiO3edBagaNRGYUExQm5aimKW2elN+upG4Fzi9F8C
         zIKtEFPjTt31idc4wArn8JIhhadp2mXca8hjk+5j7zdeM+h4FwQmCNHqqUkszfqGZQN8
         OukYFzzFflEu2CDJI65w1k7gx7D283nWSApLvUQs1FbOHo8oUldj31lIy30z69gKSrvk
         T5Xw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546857; x=1798151657;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dv/TP/a/ZJIcEw6V+qLXvtsEAxobntDhRSYt4OnG5kU=;
        b=UY/8Sg09vCRbChaddqV8DF17hBc6zd+4q7mrSqYOgFX6+hA4YhzrSLaX7cLIGUGejT
         yVTxc/kErDtPtmNx5k3y/TUThAe+dcaxreitacjxk9VdRGvgGMeE5AnIZsPSL+beojVX
         mKDO0Qm91eMqbU70IFRIbExhXNqQcRZ1O2lkxRuqm++Z6diNNLNNGkP8Ej/K/yCRL8Zw
         aF08KG7r2WeF0rm7h6zh1a1u5CcQ0jN7EZMIvhJk/Nmco1JyZU3TJ82IkPrU7qoEr24A
         UtEuf52nMo8NJQqG+YE7YfRA05NMoGIfiB1aapqaBQcfxFR09KfKdSZNXhq0aBYjRmSc
         Frow==
X-Forwarded-Encrypted: i=1; AL+hErE2JIGDbA764DC7S7p5c6OIar8SZ4FxOIz3rnU3zAEF5Li8p966I/M8LYZUELRfYyAeeK/PwQLCxsMN+88stnliZA==@vger.kernel.org
X-Gm-Message-State: AB4q+uFQVw/d4TogiyotB1BBZlcXmMbLDeyea3YSKzZAXYbixkPujbYk
	GImHPdosvY6BJx9jiiohWuReh1AYMyaKjWxuLVVf1NDkdAsH35pHtSSNrOSr5dTXy98=
X-Gm-Gg: AZFdTZdBzpW8GOy5id4dY9x4E27/EOrqcmxrtPA4CIbVfngS31Hq8edSm3Vdfy/ij/m
	qJqkySIGQ3h/cl7NfiPrOuEkyWQt4DWNraWn2eP9F/gxQ213K3h6cSeU4xpD1jT27NY9N2OZea4
	n5Lgu8zOtARpKC6w4ORo1rjtj4aFU2jHC7ago0n2SPrZJ+lX0dvq2rN3rFo+sWsHCtbza8sww1x
	3/n1NO+9UOaAiE9OqseTjZe3iuo7ge331zampz8PbVnp3LphRhBDRuiMXXLq6AwwQk59CVWNTkz
	sc8XVU0gd/9fIyT/7ZvjZzINTKMQSQ+hS9nW60fRKYOfyJe6FOLiWs1oqFbryIL/m4BCOJXdWE6
	l73lXtVUlePrZf67+cr+bGCpw1S0W5E6qudlDLLiK2nGnNbi2oP86Ksr30y5BgmtAjjeHwpbxxk
	sjd5mRZ3SsniPcUx/jLMWrxCnBTjQn9g7FTcz0LkXNryLB5M+pfFD5kXeH74kfYoR+z8Mgor2ji
	2C/8/plmyW9V3SYP8I8+cEAFU2LlYum11adW1wttFlnKG9mpvSyYfEZhZvSIih9mGd7fBXQ+9Wo
	apBV1hKbVcWwD3zRIvTOwe+cvTrCJLClWOdYX/dzD5hQe5+S/TISZaA0UD7xH5CdLq2BLKxe5YG
	BJgcODgH1xa8fa9eXDvR6HT2QRQoKXrqzRXPKRoU=
X-Received: by 2002:a17:907:7906:b0:c55:a19e:e2b8 with SMTP id a640c23a62f3a-c56a3762689mr232303166b.40.1797546857438;
        Thu, 17 Dec 2026 14:34:17 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cada4esm219559566b.4.2026.12.17.14.34.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:34:16 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Thu, 17 Dec 2026 22:34:13 +0000
Subject: [PATCH v2 12/18] iio: adc: s2mpg10-meter: add suspend and resume
 support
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
Message-Id: <20261217-s2mpg1x-odpm-v2-12-662d53412758@linaro.org>
References: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
In-Reply-To: <20261217-s2mpg1x-odpm-v2-0-662d53412758@linaro.org>
To: Lee Jones <lee@kernel.org>, Jonathan Cameron <jic23@kernel.org>, 
 David Lechner <dlechner@baylibre.com>, 
 =?utf-8?q?Nuno_S=C3=A1?= <nuno.sa@analog.com>, 
 Andy Shevchenko <andy@kernel.org>, Rob Herring <robh@kernel.org>, 
 Krzysztof Kozlowski <krzk+dt@kernel.org>, 
 Conor Dooley <conor+dt@kernel.org>, 
 Peter Griffin <peter.griffin@linaro.org>, 
 Tudor Ambarus <tudor.ambarus@linaro.org>, 
 Alim Akhtar <alim.akhtar@samsung.com>
Cc: Joshua Crofts <crofts@kernel.org>, Juan Yescas <jyescas@google.com>, 
 Vincent Guittot <vincent.guittot@linaro.org>, kernel-team@android.com, 
 linux-samsung-soc@vger.kernel.org, mfd@lists.linux.dev, 
 linux-iio@vger.kernel.org, devicetree@vger.kernel.org, 
 linux-kernel@vger.kernel.org, linux-arm-kernel@lists.infradead.org, 
 =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
X-Mailer: b4 0.15.2

Stop the power meter during system suspend if a buffer is active,
latching the hardware accumulators first since they cannot be read
while suspended. Energy consumed during suspend is not counted.

On resume, re-enable the meter and wait for settling asynchronously via
a delayed work so system resume is not stalled. Triggers arriving while
settling is in progress are skipped via st->running so shared triggers
and task freezing are not stalled, and the delayed work reschedules
itself on transient initialization, bus, or latch errors so an active
buffer does not stall.

For hibernation, restore the DSM trim offset on freeze and poweroff
(propagating errors) and invalidate the regmap cache before re-running
hardware initialization on thaw and restore so the offset is not applied
twice or lost across power loss.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/iio/adc/s2mpg10-meter.c | 353 ++++++++++++++++++++++++++++++++++++----
 1 file changed, 324 insertions(+), 29 deletions(-)

diff --git a/drivers/iio/adc/s2mpg10-meter.c b/drivers/iio/adc/s2mpg10-meter.c
index 0c4624e4f1cc..0a3fc465315f 100644
--- a/drivers/iio/adc/s2mpg10-meter.c
+++ b/drivers/iio/adc/s2mpg10-meter.c
@@ -32,6 +32,7 @@
 #include <linux/module.h>
 #include <linux/mutex.h>
 #include <linux/platform_device.h>
+#include <linux/pm.h>
 #include <linux/property.h>
 #include <linux/regmap.h>
 #include <linux/string.h>
@@ -177,6 +178,7 @@ struct s2mpg10_meter {
 	struct s2mpg10_meter_volt volts[S2MPG10_METER_MAX_VOLTS];
 	unsigned int num_volts;
 	struct delayed_work refresh_work;
+	struct delayed_work resume_work;
 	/*
 	 * Protects the hardware sequences and all members below.
 	 * Lock order vs IIO core: info_exist_lock -> mlock -> st->lock.
@@ -195,9 +197,12 @@ struct s2mpg10_meter {
 	u64 latch_ns;
 	bool buffered;
 	bool running;	/* Written under @lock; read via READ_ONCE() */
+	bool hw_enabled;
+	bool needs_hw_init;
 	bool shutdown;
 	bool dsm_trim_applied;
 	u8 dsm_trim_orig;
+	u8 dsm_trim_adjusted;
 	u8 int_rate;	/* Written under @lock; read via READ_ONCE() */
 	u8 ext_rate;	/* Written under @lock; read via READ_ONCE() */
 	u8 hw_int_rate;
@@ -400,6 +405,8 @@ static int s2mpg10_meter_stop(struct s2mpg10_meter *st)
 
 	lockdep_assert_held(&st->lock);
 
+	st->hw_enabled = false;
+
 	ret = regmap_clear_bits(st->regmap, S2MPG10_METER_CTRL1,
 				S2MPG10_METER_CTRL1_METER_EN |
 				S2MPG10_METER_CTRL1_EXT_METER_EN);
@@ -418,14 +425,14 @@ static int s2mpg10_meter_stop(struct s2mpg10_meter *st)
 	return ret;
 }
 
-static int s2mpg10_meter_start(struct s2mpg10_meter *st,
-			       const struct s2mpg10_meter_slot *slots,
-			       unsigned int num_slots)
+static int s2mpg10_meter_enable_hw(struct s2mpg10_meter *st,
+				   const struct s2mpg10_meter_slot *slots,
+				   unsigned int num_slots,
+				   unsigned long *settle_us)
 {
 	const int *int_freq = s2mpg10_meter_int_freqs[st->int_rate];
 	u8 mux[S2MPG10_METER_NUM_SLOTS] = { };
 	u8 lpf_mode = 0, ext_en = 0;
-	unsigned long settle_us;
 	unsigned int ctrl1;
 	__le16 bucken_le;
 	u16 bucken = 0;
@@ -500,21 +507,22 @@ static int s2mpg10_meter_start(struct s2mpg10_meter *st,
 	 * periods, plus 140 ms after a rate increase. For the external rails,
 	 * 150 ms + 6 periods cover startup and rate increases.
 	 */
-	settle_us = S2MPG10_METER_INT_SETTLE_PERIODS *
-		    s2mpg10_meter_period_us(int_freq);
+	*settle_us = S2MPG10_METER_INT_SETTLE_PERIODS *
+		     s2mpg10_meter_period_us(int_freq);
 	if (st->int_rate > st->hw_int_rate)
-		settle_us += S2MPG10_METER_INT_RATE_INC_SETTLE_US;
+		*settle_us += S2MPG10_METER_INT_RATE_INC_SETTLE_US;
 	if (ext_en) {
 		const int *ext_freq = s2mpg10_meter_ext_freqs[st->ext_rate];
 
-		settle_us = max(settle_us,
-				S2MPG10_METER_EXT_SETTLE_BASE_US +
-				S2MPG10_METER_EXT_SETTLE_PERIODS *
-				s2mpg10_meter_period_us(ext_freq));
+		*settle_us = max(*settle_us,
+				 S2MPG10_METER_EXT_SETTLE_BASE_US +
+				 S2MPG10_METER_EXT_SETTLE_PERIODS *
+				 s2mpg10_meter_period_us(ext_freq));
 	}
+	if (st->int_rate < st->hw_int_rate)
+		st->hw_int_rate = st->int_rate;
 
-	fsleep(settle_us);
-	st->hw_int_rate = st->int_rate;
+	st->hw_enabled = true;
 	return 0;
 
 err_stop:
@@ -522,6 +530,45 @@ static int s2mpg10_meter_start(struct s2mpg10_meter *st,
 	return ret;
 }
 
+static int s2mpg10_meter_start(struct s2mpg10_meter *st,
+			       const struct s2mpg10_meter_slot *slots,
+			       unsigned int num_slots)
+{
+	unsigned long settle_us;
+	int ret;
+
+	ret = s2mpg10_meter_enable_hw(st, slots, num_slots, &settle_us);
+	if (ret)
+		return ret;
+
+	fsleep(settle_us);
+	st->hw_int_rate = st->int_rate;
+	return 0;
+}
+
+static int s2mpg10_meter_dsm_trim_write(struct s2mpg10_meter *st, u8 val,
+					u8 rollback)
+{
+	int ret;
+
+	lockdep_assert_held(&st->lock);
+
+	ret = regmap_update_bits(st->regmap, S2MPG10_METER_DSM_TRIM_OFFSET,
+				 S2MPG10_METER_DSM_TRIM_LOW, val);
+	if (ret)
+		return ret;
+
+	ret = regmap_update_bits(st->regmap, S2MPG10_METER_BUCK_METER_TRIM3,
+				 S2MPG10_METER_DSM_TRIM_HIGH, val);
+	if (ret) {
+		regmap_update_bits(st->regmap, S2MPG10_METER_DSM_TRIM_OFFSET,
+				   S2MPG10_METER_DSM_TRIM_LOW, rollback);
+		return ret;
+	}
+
+	return 0;
+}
+
 static int s2mpg10_meter_dsm_trim_init(struct s2mpg10_meter *st)
 {
 	unsigned int lo, hi;
@@ -531,6 +578,9 @@ static int s2mpg10_meter_dsm_trim_init(struct s2mpg10_meter *st)
 
 	lockdep_assert_held(&st->lock);
 
+	if (st->dsm_trim_applied)
+		return 0;
+
 	ret = regmap_read(st->regmap, S2MPG10_METER_DSM_TRIM_OFFSET, &lo);
 	if (ret)
 		return ret;
@@ -544,36 +594,32 @@ static int s2mpg10_meter_dsm_trim_init(struct s2mpg10_meter *st)
 	trim = orig;
 	adjusted = min(trim + S2MPG10_METER_DSM_TRIM_OFFSET_WA, S8_MAX);
 
-	ret = regmap_update_bits(st->regmap, S2MPG10_METER_DSM_TRIM_OFFSET,
-				 S2MPG10_METER_DSM_TRIM_LOW, adjusted);
+	ret = s2mpg10_meter_dsm_trim_write(st, adjusted, orig);
 	if (ret)
 		return ret;
 
-	ret = regmap_update_bits(st->regmap, S2MPG10_METER_BUCK_METER_TRIM3,
-				 S2MPG10_METER_DSM_TRIM_HIGH, adjusted);
-	if (ret) {
-		regmap_update_bits(st->regmap, S2MPG10_METER_DSM_TRIM_OFFSET,
-				   S2MPG10_METER_DSM_TRIM_LOW, orig);
-		return ret;
-	}
-
 	st->dsm_trim_orig = orig;
+	st->dsm_trim_adjusted = adjusted;
 	st->dsm_trim_applied = true;
 	return 0;
 }
 
-static void s2mpg10_meter_dsm_trim_restore(struct s2mpg10_meter *st)
+static int s2mpg10_meter_dsm_trim_restore(struct s2mpg10_meter *st)
 {
+	int ret;
+
 	lockdep_assert_held(&st->lock);
 
 	if (!st->dsm_trim_applied)
-		return;
+		return 0;
+
+	ret = s2mpg10_meter_dsm_trim_write(st, st->dsm_trim_orig,
+					   st->dsm_trim_adjusted);
+	if (ret)
+		return ret;
 
-	regmap_update_bits(st->regmap, S2MPG10_METER_DSM_TRIM_OFFSET,
-			   S2MPG10_METER_DSM_TRIM_LOW, st->dsm_trim_orig);
-	regmap_update_bits(st->regmap, S2MPG10_METER_BUCK_METER_TRIM3,
-			   S2MPG10_METER_DSM_TRIM_HIGH, st->dsm_trim_orig);
 	st->dsm_trim_applied = false;
+	return 0;
 }
 
 static void s2mpg10_meter_stop_action(void *data)
@@ -617,6 +663,30 @@ static int s2mpg10_meter_hw_init(struct s2mpg10_meter *st)
 	return s2mpg10_meter_dsm_trim_init(st);
 }
 
+static int s2mpg10_meter_ensure_hw_init(struct s2mpg10_meter *st)
+{
+	int max_reg, ret;
+
+	lockdep_assert_held(&st->lock);
+
+	if (!st->needs_hw_init)
+		return 0;
+
+	max_reg = regmap_get_max_register(st->regmap);
+	if (max_reg >= 0) {
+		ret = regcache_drop_region(st->regmap, 0, max_reg);
+		if (ret)
+			return ret;
+	}
+
+	ret = s2mpg10_meter_hw_init(st);
+	if (ret)
+		return ret;
+
+	st->needs_hw_init = false;
+	return 0;
+}
+
 static void s2mpg10_meter_refresh_work(struct work_struct *work)
 {
 	struct s2mpg10_meter *st = container_of(work, struct s2mpg10_meter,
@@ -642,6 +712,57 @@ static void s2mpg10_meter_refresh_work(struct work_struct *work)
 	schedule_delayed_work(&st->refresh_work, delay);
 }
 
+static void s2mpg10_meter_resume_work(struct work_struct *work)
+{
+	struct s2mpg10_meter *st = container_of(work, struct s2mpg10_meter,
+						resume_work.work);
+	unsigned long settle_us;
+	int ret;
+
+	guard(mutex)(&st->lock);
+
+	if (!st->buffered || st->shutdown)
+		return;
+
+	if (!st->hw_enabled) {
+		ret = s2mpg10_meter_ensure_hw_init(st);
+		if (!ret)
+			ret = s2mpg10_meter_enable_hw(st, st->slots,
+						      st->num_slots,
+						      &settle_us);
+		if (ret) {
+			dev_err_ratelimited(st->dev,
+					    "failed to restart meter: %d\n",
+					    ret);
+			schedule_delayed_work(&st->resume_work, HZ);
+			return;
+		}
+
+		schedule_delayed_work(&st->resume_work,
+				      usecs_to_jiffies(settle_us) + 1);
+		return;
+	}
+
+	if (st->num_energy_slots) {
+		ret = s2mpg10_meter_latch(st, true);
+		if (ret) {
+			s2mpg10_meter_stop(st);
+			dev_err_ratelimited(st->dev,
+					    "failed to latch meter on resume: %d\n",
+					    ret);
+			schedule_delayed_work(&st->resume_work, HZ);
+			return;
+		}
+	}
+
+	st->hw_int_rate = st->int_rate;
+	WRITE_ONCE(st->running, true);
+
+	if (st->num_energy_slots)
+		schedule_delayed_work(&st->refresh_work,
+				      s2mpg10_meter_refresh_delay(st));
+}
+
 static int s2mpg10_meter_read_single(struct s2mpg10_meter *st,
 				     struct iio_chan_spec const *chan, int *val)
 {
@@ -659,6 +780,10 @@ static int s2mpg10_meter_read_single(struct s2mpg10_meter *st,
 	if (st->shutdown)
 		return -ESHUTDOWN;
 
+	ret = s2mpg10_meter_ensure_hw_init(st);
+	if (ret)
+		return ret;
+
 	ret = s2mpg10_meter_start(st, &slot, 1);
 	if (ret)
 		return ret;
@@ -1060,6 +1185,10 @@ static int s2mpg10_meter_postenable(struct iio_dev *indio_dev)
 	if (st->shutdown)
 		return -ESHUTDOWN;
 
+	ret = s2mpg10_meter_ensure_hw_init(st);
+	if (ret)
+		return ret;
+
 	ret = s2mpg10_meter_start(st, st->slots, st->num_slots);
 	if (ret)
 		return ret;
@@ -1087,6 +1216,7 @@ static int s2mpg10_meter_predisable(struct iio_dev *indio_dev)
 {
 	struct s2mpg10_meter *st = iio_priv(indio_dev);
 
+	cancel_delayed_work_sync(&st->resume_work);
 	cancel_delayed_work_sync(&st->refresh_work);
 
 	guard(mutex)(&st->lock);
@@ -1181,6 +1311,10 @@ static irqreturn_t s2mpg10_meter_trigger_handler(int irq, void *p)
 	struct iio_dev *indio_dev = pf->indio_dev;
 	struct s2mpg10_meter *st = iio_priv(indio_dev);
 
+	/*
+	 * Skip triggers during asynchronous post-resume settling rather than
+	 * blocking here and stalling shared triggers or task freezing.
+	 */
 	if (READ_ONCE(st->running))
 		s2mpg10_meter_capture_sample(st, indio_dev);
 
@@ -1472,6 +1606,11 @@ static int s2mpg10_meter_probe(struct platform_device *pdev)
 	if (ret)
 		return ret;
 
+	ret = devm_delayed_work_autocancel(dev, &st->resume_work,
+					   s2mpg10_meter_resume_work);
+	if (ret)
+		return ret;
+
 	ret = s2mpg10_meter_build_channels(st, indio_dev);
 	if (ret)
 		return ret;
@@ -1491,6 +1630,151 @@ static int s2mpg10_meter_probe(struct platform_device *pdev)
 	return devm_iio_device_register(dev, indio_dev);
 }
 
+static int s2mpg10_meter_restart_async(struct s2mpg10_meter *st)
+{
+	unsigned long settle_us;
+	int ret;
+
+	lockdep_assert_held(&st->lock);
+
+	ret = s2mpg10_meter_ensure_hw_init(st);
+	if (!ret)
+		ret = s2mpg10_meter_enable_hw(st, st->slots, st->num_slots,
+					      &settle_us);
+	if (ret) {
+		/* Retry until the bus recovers so the buffer does not stall */
+		schedule_delayed_work(&st->resume_work, HZ);
+		return ret;
+	}
+
+	schedule_delayed_work(&st->resume_work,
+			      usecs_to_jiffies(settle_us) + 1);
+	return 0;
+}
+
+static int s2mpg10_meter_suspend(struct device *dev)
+{
+	struct s2mpg10_meter *st = dev_get_drvdata(dev);
+	int ret, restart_ret;
+
+	cancel_delayed_work_sync(&st->resume_work);
+	cancel_delayed_work_sync(&st->refresh_work);
+
+	guard(mutex)(&st->lock);
+
+	if (!st->buffered)
+		return 0;
+
+	if (st->running) {
+		if (st->num_energy_slots) {
+			ret = s2mpg10_meter_latch(st, false);
+			if (ret)
+				dev_warn(dev,
+					 "failed to latch accumulators on suspend: %d\n",
+					 ret);
+		}
+
+		WRITE_ONCE(st->running, false);
+	}
+
+	ret = s2mpg10_meter_stop(st);
+	if (ret) {
+		/*
+		 * s2mpg10_meter_stop() may have cleared METER_EN before
+		 * failing; restart the meter if the bus recovers.
+		 */
+		restart_ret = s2mpg10_meter_restart_async(st);
+		if (restart_ret)
+			dev_err(dev,
+				"failed to restart meter after suspend error: %d\n",
+				restart_ret);
+		return ret;
+	}
+
+	return 0;
+}
+
+static int s2mpg10_meter_resume(struct device *dev)
+{
+	struct s2mpg10_meter *st = dev_get_drvdata(dev);
+	int ret;
+
+	guard(mutex)(&st->lock);
+
+	if (!st->buffered)
+		return 0;
+
+	ret = s2mpg10_meter_restart_async(st);
+	if (ret) {
+		dev_err(dev, "failed to restart meter on resume: %d\n", ret);
+		return ret;
+	}
+
+	return 0;
+}
+
+static int s2mpg10_meter_poweroff(struct device *dev)
+{
+	struct s2mpg10_meter *st = dev_get_drvdata(dev);
+	int ret, restart_ret;
+
+	ret = s2mpg10_meter_suspend(dev);
+	if (ret)
+		return ret;
+
+	guard(mutex)(&st->lock);
+
+	ret = s2mpg10_meter_dsm_trim_restore(st);
+	if (ret) {
+		dev_err(dev, "failed to restore DSM trim on poweroff: %d\n",
+			ret);
+		if (st->buffered) {
+			restart_ret = s2mpg10_meter_restart_async(st);
+			if (restart_ret)
+				dev_err(dev,
+					"failed to restart meter after poweroff error: %d\n",
+					restart_ret);
+		}
+		return ret;
+	}
+
+	return 0;
+}
+
+static int s2mpg10_meter_restore(struct device *dev)
+{
+	struct s2mpg10_meter *st = dev_get_drvdata(dev);
+	int ret;
+
+	guard(mutex)(&st->lock);
+
+	/*
+	 * The boot kernel or a power-off cycle may have changed or reset the
+	 * PMIC registers; clear dsm_trim_applied so hw_init() reads fresh.
+	 */
+	st->dsm_trim_applied = false;
+	st->needs_hw_init = true;
+	ret = s2mpg10_meter_ensure_hw_init(st);
+	if (ret) {
+		dev_err(dev, "failed to reinitialize meter on restore: %d\n",
+			ret);
+		if (st->buffered)
+			schedule_delayed_work(&st->resume_work, HZ);
+		return ret;
+	}
+
+	if (!st->buffered)
+		return 0;
+
+	ret = s2mpg10_meter_restart_async(st);
+	if (ret) {
+		dev_err(dev, "failed to restart meter on restore: %d\n", ret);
+		return ret;
+	}
+
+	return 0;
+}
+
 static void s2mpg10_meter_shutdown(struct platform_device *pdev)
 {
 	struct s2mpg10_meter *st = platform_get_drvdata(pdev);
@@ -1503,9 +1787,19 @@ static void s2mpg10_meter_shutdown(struct platform_device *pdev)
 		s2mpg10_meter_dsm_trim_restore(st);
 	}
 
+	disable_delayed_work_sync(&st->resume_work);
 	disable_delayed_work_sync(&st->refresh_work);
 }
 
+static const struct dev_pm_ops s2mpg10_meter_pm_ops = {
+	.suspend = s2mpg10_meter_suspend,
+	.resume = s2mpg10_meter_resume,
+	.freeze = s2mpg10_meter_poweroff,
+	.thaw = s2mpg10_meter_restore,
+	.poweroff = s2mpg10_meter_poweroff,
+	.restore = s2mpg10_meter_restore,
+};
+
 static const struct of_device_id s2mpg10_meter_of_match[] = {
 	{ .compatible = "samsung,s2mpg10-meter" },
 	{ }
@@ -1522,6 +1816,7 @@ static struct platform_driver s2mpg10_meter_driver = {
 	.driver = {
 		.name = "s2mpg10-meter",
 		.of_match_table = s2mpg10_meter_of_match,
+		.pm = pm_sleep_ptr(&s2mpg10_meter_pm_ops),
 	},
 	.probe = s2mpg10_meter_probe,
 	.shutdown = s2mpg10_meter_shutdown,

-- 
2.98.0.rc1.299.g237ac43ce3-goog


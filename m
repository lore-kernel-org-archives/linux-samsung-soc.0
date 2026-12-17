Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797546857;
	b=1UytrdVUHpbRwVg26FQwYKgWd2LmnPPm/W6BoNL/WxbYUJa5+gWYdMsBXAS6NwqDxrz+
	 vMdJ3dbnZYOyZqmtOyXv5Dkl9fMd+ASetOjlPmcHMxVfzJFbiij4/30jaaxcBsEkefa+w
	 5a2oKCAxCWUeguGbwL1glkV0QMbB/b0G66+mZ8/XydD9jZhuhBbyDi/smKHG1SeTQugax
	 eJngOxlKRrJs9ex8rWKOewQG4TA/+G1lKM4y7CVwuNngwyZesKE7SErydq21vbtypq4K+
	 FfjGGqBhF1EZoOp2JQxC6GiM+tjleumcFCV+eE8HjA+0QFXEVjHVMlm/eXzcqXrs+ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797546857;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=XAaysNUJAWh7uS5JS6ZGtOCKDi+8IowTruVYUjIY0KA=;
	b=poxZPhKkijo7H/5LCIdjnmInPcHUQ4CJIt1t22hPPwkgqIWx9fnm/9etxhOIy3BCtrd4
	 4c698XjK83ui217+nw7TqYOMT7/P1fLFjPlSQXy6ccwsA93SynoS32qbLfCyd2bq2qJyj
	 avv3lNomPDNUmHxLfIblYe7Ybelwp4xX/shF9Q1op7LhhUYLtmRg3n8xiZKM0qYywOjUL
	 bL4hFRv3prq65YlgLEHxR45XXFRd3ouPt5JJrGnmJiTz1hJrkRtZM+EDo9y/QgILErBgm
	 dHePnu892oFua3Np1wdbLF+W0kbswNc5YSWu1jU4eAh88s2/k7cFkzaCoyQYEzWqvrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b="qqPW/6Oa";
	arc=none smtp.remote-ip=209.85.218.42
Received: from mail-ej1-f42.google.com (mail-ej1-f42.google.com [209.85.218.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7FF1E60A2621
	for <linux-samsung-soc@vger.kernel.org>; Thu, 17 Dec 2026 22:34:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7FF1E60A2621
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=qqPW/6Oa
Received: by mail-ej1-f42.google.com with SMTP id a640c23a62f3a-c5258ab8cf2so235253966b.1
        for <linux-samsung-soc@vger.kernel.org>; Thu, 17 Dec 2026 14:34:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797546855; x=1798151655; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=XAaysNUJAWh7uS5JS6ZGtOCKDi+8IowTruVYUjIY0KA=;
        b=qqPW/6Oa3xLi8OTf3YvRypTc74H/O7+l1AUdOWlAIBP9KXrRu5x+lkqctpmBAX0Sqo
         gquY4IP5GxhI8MdOzY7PXU0D9jHlUF6OxYJFhxDnSs+z3Y6XW8BcnSBWg5JbH2LUeI70
         T4dfpvQimtOdoFJP9aF/dBMA59jZq/2Sk9AaU5gcZhxYYVZmCKDePlZLqLzFOvYYbocz
         NikghBoKZYW5nyN+HN+nm0cXpWy7igC5A27W3JcRyprtXKGkQG+dzTqAxR1bHsunIuAH
         l/QHaDD4NHzbnDYTpyaOFA7HAoSryvGdTN5GoNbQUAOl4vrRapSQh9wm7+JGnNFoAMCz
         htAA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546855; x=1798151655;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=XAaysNUJAWh7uS5JS6ZGtOCKDi+8IowTruVYUjIY0KA=;
        b=2qgel9xPUiSprevqnLYccd5toZiWOCd/9VW8/zN9b3AgS4IB41XKK9qwVNNS2B+3hm
         z4X370+neNKWPcmUlJIvAgi/uHp0Y60lqdkmTY21krujMYyd1CuzW58r7QPCOPe+8QMk
         u9I3kxVUf235MVInnKlj6AgRKHBmiuJv/reDKrC15jHuJ3n1nzp9PwrEMlhCxYzcuJoN
         x2hzFXH9fl3Jtzkhkqt9rn+kJEGPmjL7a4BTEJIRLSQn4sLm8Tw/cC8+W2xaIoB1svvU
         zX3Wih2lx5U7Hp2DXeKSPKTaBOu8Ovo8PMnp1zW6GrFVCOVmz4j9h3QR/dd0WWUy3pcl
         ubzg==
X-Forwarded-Encrypted: i=1; AL+hErGpckjeplIICJhJSjMz2CSgeAD7u9mWGJ+zjCr+TFeI8GnLW8O3fLHgEamgFjqTqPqTIqPl/FbuBO17rmA0HIHn8A==@vger.kernel.org
X-Gm-Message-State: AB4q+uFTiZAyPATSHbbn84/WOML2lpqXlxIRww34+gzKMoimFAdMCZ8J
	4zfMJiXog2IV3G0tUHD6WGAoLTWvVVOk4YQ/zweTIvRgHT1rLrK54om8VKDzDVm9bzE=
X-Gm-Gg: AZFdTZepE740eqT1YwxHHtK1XasQ/f4ugJQJMRo9SOTH6e5vrOWIiKALUTyYeINvB1V
	Nm4V3g9d6Piit3GdOnEpkfUQHFc2ZPabLNuPciOtdH9IBAJEXAv2M4uXHQ208dVLl/wXW1zPx5M
	7O36/OS4DynJwNVsb7ZzK4pZU84SkUyIw1sQDCHmE96g29bTkka+IPu+lK0+SnDGKWbPT1Mdl4v
	O9eNtbMh4yKsNwFeMOUy+zYI3AotVL+iKfYxTsx6s1WjDMIyMHHiDq/Hi+Rf/vmzgQ8b5K0kSB3
	W4ISGxZOcuYzxSgYA4uCbz+VwJTPJLWUWcEAnK4HqOI7KvpeMEU66RpCz6096rCkeUMXb07qfFC
	XlnPvRq52iuOqbdtBLjytCw3Fy02UouAUbgOMMxy47kUBOZsL54+ULhjbAOoDDgWhen9Z/xwQpe
	mMIIjlSJsApzIqaz5qSKfAmdPmh0zi9AfdSbm1IS2SsCC9WPyRhE5r/j4/ISeoogN/5dVVg2zMT
	J9Ot5fqcr6dW+jtKbiErvab1DOKXM9Up1AgrOyU/X78ETj1HeY6ISfHssOikNmDo/oxaoEtqYEy
	f2VnrDZ15gtgfhiCATcHoR9xd2zUFvCej0eGYSiAMTZBqQk7ax56Bcus8n3JkttT30AVTRtwWtR
	ItgJN+RJfJxO464xqZokQmG2lACetJ85RyWpk71w=
X-Received: by 2002:a17:906:a48f:b0:c51:5f6:cf70 with SMTP id a640c23a62f3a-c56bf446014mr15426666b.1.1797546854980;
        Thu, 17 Dec 2026 14:34:14 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cada4esm219559566b.4.2026.12.17.14.34.14
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:34:14 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Thu, 17 Dec 2026 22:34:11 +0000
Subject: [PATCH v2 10/18] iio: adc: s2mpg10-meter: add triggered buffer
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
Message-Id: <20261217-s2mpg1x-odpm-v2-10-662d53412758@linaro.org>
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

Add triggered buffer capture for up to eight simultaneous power,
current or voltage inputs, using a triggered buffer because the PMIC
has no data-ready interrupt.

Power and current of the same rail are mutually exclusive because one
hardware slot reports only one of the two. Direct reads and sampling
frequency writes are rejected with -EBUSY while the buffer is active.
Timestamps are captured in the trigger handler after acquiring the lock
and checking that the meter is running, right before the LPF bus reads
(a top half such as iio_pollfunc_store_time() does not run for nested
triggers).

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/iio/adc/Kconfig         |   2 +
 drivers/iio/adc/s2mpg10-meter.c | 292 +++++++++++++++++++++++++++++++++++++++-
 2 files changed, 289 insertions(+), 5 deletions(-)

diff --git a/drivers/iio/adc/Kconfig b/drivers/iio/adc/Kconfig
index 3aec7bf9c8e6..704b5b892736 100644
--- a/drivers/iio/adc/Kconfig
+++ b/drivers/iio/adc/Kconfig
@@ -1671,6 +1671,8 @@ config RZT2H_ADC
 config S2MPG10_METER
 	tristate "Samsung S2MPG10 PMIC power meter"
 	depends on MFD_SEC_CORE || COMPILE_TEST
+	select IIO_BUFFER
+	select IIO_TRIGGERED_BUFFER
 	help
 	  Say yes here to build support for the power meter of the Samsung
 	  S2MPG10 PMIC. It measures the current and power of the PMIC's
diff --git a/drivers/iio/adc/s2mpg10-meter.c b/drivers/iio/adc/s2mpg10-meter.c
index 1bed1bf27f90..eb75d273d805 100644
--- a/drivers/iio/adc/s2mpg10-meter.c
+++ b/drivers/iio/adc/s2mpg10-meter.c
@@ -10,6 +10,7 @@
 
 #include <linux/array_size.h>
 #include <linux/bitfield.h>
+#include <linux/bitops.h>
 #include <linux/bits.h>
 #include <linux/build_bug.h>
 #include <linux/cleanup.h>
@@ -18,6 +19,7 @@
 #include <linux/device.h>
 #include <linux/device-id/of.h>
 #include <linux/errno.h>
+#include <linux/irqreturn.h>
 #include <linux/limits.h>
 #include <linux/lockdep.h>
 #include <linux/math64.h>
@@ -37,7 +39,10 @@
 
 #include <asm/byteorder.h>
 
+#include <linux/iio/buffer.h>
 #include <linux/iio/iio.h>
+#include <linux/iio/trigger_consumer.h>
+#include <linux/iio/triggered_buffer.h>
 
 #include <dt-bindings/iio/adc/samsung,s2mpg10-meter.h>
 
@@ -55,6 +60,11 @@
 #define S2MPG10_METER_NUM_SLOTS			8
 #define S2MPG10_METER_LPF_BYTES			3
 #define S2MPG10_METER_LPF_MASK			GENMASK(20, 0)
+/*
+ * The LPF registers are not latched, and the regmap bus transfers at most 8
+ * bytes at a time. Read whole samples per transfer, so that none is split.
+ */
+#define S2MPG10_METER_LPF_SLOTS_PER_READ	2
 
 /* Hardware MUXSEL register values */
 #define S2MPG10_METER_MUXSEL_BUCK_FIRST		0x01
@@ -126,16 +136,21 @@ struct s2mpg10_meter_rail {
 	u64 power_lsb_pw;
 	u8 id;
 	u8 muxsel;
+	s8 slot;
 };
 
 struct s2mpg10_meter_volt {
 	const char *label;
 	u8 muxsel;
 	u8 channel;
+	s8 slot;
 };
 
 struct s2mpg10_meter_slot {
 	u8 muxsel;
+	/* Index into s2mpg10_meter::volts if @volt, else into ::rails */
+	u8 idx;
+	bool volt;
 	bool lpf_current;
 };
 
@@ -146,14 +161,22 @@ struct s2mpg10_meter {
 	unsigned int num_rails;
 	struct s2mpg10_meter_volt volts[S2MPG10_METER_MAX_VOLTS];
 	unsigned int num_volts;
-	/* Protects hardware register sequences and state below */
+	/*
+	 * Protects the hardware sequences and all members below.
+	 * Lock order vs IIO core: info_exist_lock -> mlock -> st->lock.
+	 */
 	struct mutex lock;
+	struct s2mpg10_meter_slot slots[S2MPG10_METER_NUM_SLOTS];
+	unsigned int num_slots;
+	bool buffered;
+	bool running;	/* Written under @lock; read via READ_ONCE() */
 	bool shutdown;
 	bool dsm_trim_applied;
 	u8 dsm_trim_orig;
 	u8 int_rate;	/* Written under @lock; read via READ_ONCE() */
 	u8 ext_rate;	/* Written under @lock; read via READ_ONCE() */
 	u8 hw_int_rate;
+	IIO_DECLARE_BUFFER_WITH_TS(u32, scan, S2MPG10_METER_NUM_SLOTS);
 };
 
 #define S2MPG10_METER_CMS_BUCK \
@@ -534,9 +557,14 @@ static int s2mpg10_meter_read_raw(struct iio_dev *indio_dev,
 	int ret;
 
 	switch (mask) {
-	case IIO_CHAN_INFO_RAW:
+	case IIO_CHAN_INFO_RAW: {
+		IIO_DEV_ACQUIRE_DIRECT_MODE(indio_dev, claim);
+		if (IIO_DEV_ACQUIRE_FAILED(claim))
+			return -EBUSY;
+
 		ret = s2mpg10_meter_read_single(st, chan, val);
 		return ret ?: IIO_VAL_INT;
+	}
 	case IIO_CHAN_INFO_SCALE:
 		switch (chan->type) {
 		case IIO_VOLTAGE:
@@ -616,6 +644,10 @@ static int s2mpg10_meter_write_raw(struct iio_dev *indio_dev,
 	if (idx < 0)
 		return idx;
 
+	IIO_DEV_ACQUIRE_DIRECT_MODE(indio_dev, claim);
+	if (IIO_DEV_ACQUIRE_FAILED(claim))
+		return -EBUSY;
+
 	guard(mutex)(&st->lock);
 
 	if (ext)
@@ -669,6 +701,115 @@ static int s2mpg10_meter_read_label(struct iio_dev *indio_dev,
 	return sysfs_emit(label, "%s\n", st->rails[chan->address].label);
 }
 
+/*
+ * Scan layout, scan_index == channel array index: power of all rails, current
+ * of all rails, all voltages, timestamp.
+ */
+static unsigned int s2mpg10_meter_cur_base(const struct s2mpg10_meter *st)
+{
+	return st->num_rails;
+}
+
+static unsigned int s2mpg10_meter_volt_base(const struct s2mpg10_meter *st)
+{
+	return 2 * st->num_rails;
+}
+
+/* Returns the number of slots needed, or -EINVAL. @slots may be NULL. */
+static int s2mpg10_meter_assign_slots(const struct s2mpg10_meter *st,
+				      const unsigned long *mask,
+				      struct s2mpg10_meter_slot *slots)
+{
+	unsigned int vbase = s2mpg10_meter_volt_base(st);
+	unsigned int cbase = s2mpg10_meter_cur_base(st);
+	unsigned int num = 0;
+
+	for (unsigned int rail = 0; rail < st->num_rails; rail++) {
+		bool cur = test_bit(cbase + rail, mask);
+		bool power = test_bit(rail, mask);
+
+		if (!power && !cur)
+			continue;
+
+		/* One slot reports either the power or the current of a rail */
+		if (power && cur)
+			return -EINVAL;
+
+		if (num == S2MPG10_METER_NUM_SLOTS)
+			return -EINVAL;
+
+		if (slots)
+			slots[num] = (struct s2mpg10_meter_slot) {
+				.muxsel = st->rails[rail].muxsel,
+				.idx = rail,
+				.lpf_current = cur,
+			};
+		num++;
+	}
+
+	for (unsigned int v = 0; v < st->num_volts; v++) {
+		if (!test_bit(vbase + v, mask))
+			continue;
+
+		if (num == S2MPG10_METER_NUM_SLOTS)
+			return -EINVAL;
+
+		if (slots)
+			slots[num] = (struct s2mpg10_meter_slot) {
+				.muxsel = st->volts[v].muxsel,
+				.idx = v,
+				.volt = true,
+				.lpf_current = true,
+			};
+		num++;
+	}
+
+	return num;
+}
+
+static bool s2mpg10_meter_validate_scan_mask(struct iio_dev *indio_dev,
+					     const unsigned long *mask)
+{
+	struct s2mpg10_meter *st = iio_priv(indio_dev);
+
+	return s2mpg10_meter_assign_slots(st, mask, NULL) >= 0;
+}
+
+static int s2mpg10_meter_update_scan_mode(struct iio_dev *indio_dev,
+					  const unsigned long *scan_mask)
+{
+	struct s2mpg10_meter_slot slots[S2MPG10_METER_NUM_SLOTS];
+	struct s2mpg10_meter *st = iio_priv(indio_dev);
+	int num;
+
+	/* The IIO core does not call validate_scan_mask on compound masks */
+	num = s2mpg10_meter_assign_slots(st, scan_mask, slots);
+	if (num < 0)
+		return num;
+
+	guard(mutex)(&st->lock);
+
+	memcpy(st->slots, slots, num * sizeof(*slots));
+	st->num_slots = num;
+
+	for (unsigned int i = 0; i < st->num_rails; i++)
+		st->rails[i].slot = -1;
+
+	for (unsigned int v = 0; v < st->num_volts; v++)
+		st->volts[v].slot = -1;
+
+	for (unsigned int s = 0; s < st->num_slots; s++) {
+		const struct s2mpg10_meter_slot *slot = &st->slots[s];
+
+		if (slot->volt)
+			st->volts[slot->idx].slot = s;
+		else
+			st->rails[slot->idx].slot = s;
+	}
+
+	return 0;
+}
+
 static int s2mpg10_meter_fwnode_xlate(struct iio_dev *indio_dev,
 				      const struct fwnode_reference_args *iiospec)
 {
@@ -708,9 +849,114 @@ static const struct iio_info s2mpg10_meter_iio_info = {
 	.write_raw_get_fmt = s2mpg10_meter_write_raw_get_fmt,
 	.read_avail = s2mpg10_meter_read_avail,
 	.read_label = s2mpg10_meter_read_label,
+	.update_scan_mode = s2mpg10_meter_update_scan_mode,
 	.fwnode_xlate = s2mpg10_meter_fwnode_xlate,
 };
 
+static int s2mpg10_meter_postenable(struct iio_dev *indio_dev)
+{
+	struct s2mpg10_meter *st = iio_priv(indio_dev);
+	int ret;
+
+	guard(mutex)(&st->lock);
+
+	if (st->shutdown)
+		return -ESHUTDOWN;
+
+	ret = s2mpg10_meter_start(st, st->slots, st->num_slots);
+	if (ret)
+		return ret;
+
+	st->buffered = true;
+	WRITE_ONCE(st->running, true);
+	return 0;
+}
+
+static int s2mpg10_meter_predisable(struct iio_dev *indio_dev)
+{
+	struct s2mpg10_meter *st = iio_priv(indio_dev);
+
+	guard(mutex)(&st->lock);
+
+	if (st->shutdown)
+		return 0;
+
+	st->buffered = false;
+	WRITE_ONCE(st->running, false);
+	return s2mpg10_meter_stop(st);
+}
+
+static const struct iio_buffer_setup_ops s2mpg10_meter_buffer_ops = {
+	.postenable = s2mpg10_meter_postenable,
+	.predisable = s2mpg10_meter_predisable,
+	.validate_scan_mask = s2mpg10_meter_validate_scan_mask,
+};
+
+static void s2mpg10_meter_capture_sample(struct s2mpg10_meter *st,
+					 struct iio_dev *indio_dev)
+{
+	u8 lpf[S2MPG10_METER_NUM_SLOTS * S2MPG10_METER_LPF_BYTES];
+	unsigned int bit, w = 0;
+	int ret;
+	s64 ts;
+
+	guard(mutex)(&st->lock);
+
+	if (!st->running)
+		return;
+
+	/*
+	 * Capture right before the LPF reads so the timestamp aligns with the
+	 * bus read without lock-wait or transfer jitter.
+	 */
+	ts = iio_get_time_ns(indio_dev);
+
+	for (unsigned int slot = 0; slot < st->num_slots;
+	     slot += S2MPG10_METER_LPF_SLOTS_PER_READ) {
+		unsigned int n = min(st->num_slots - slot,
+				     S2MPG10_METER_LPF_SLOTS_PER_READ);
+
+		ret = regmap_bulk_read(st->regmap,
+				       S2MPG10_METER_LPF_DATA_CH0_1 +
+				       slot * S2MPG10_METER_LPF_BYTES,
+				       &lpf[slot * S2MPG10_METER_LPF_BYTES],
+				       n * S2MPG10_METER_LPF_BYTES);
+		if (ret) {
+			dev_err_ratelimited(st->dev,
+					    "failed to read slot %u: %d\n",
+					    slot, ret);
+			return;
+		}
+	}
+
+	memset(st->scan, 0, sizeof(st->scan));
+	iio_for_each_active_channel(indio_dev, bit) {
+		/* Array index == scan_index, see build_channels() */
+		const struct iio_chan_spec *chan = &indio_dev->channels[bit];
+		unsigned int slot = chan->type == IIO_VOLTAGE ?
+				    st->volts[chan->address].slot :
+				    st->rails[chan->address].slot;
+		const u8 *p = &lpf[slot * S2MPG10_METER_LPF_BYTES];
+
+		st->scan[w++] = get_unaligned_le24(p) & S2MPG10_METER_LPF_MASK;
+	}
+
+	iio_push_to_buffers_with_ts(indio_dev, st->scan, sizeof(st->scan), ts);
+}
+
+static irqreturn_t s2mpg10_meter_trigger_handler(int irq, void *p)
+{
+	struct iio_poll_func *pf = p;
+	struct iio_dev *indio_dev = pf->indio_dev;
+	struct s2mpg10_meter *st = iio_priv(indio_dev);
+
+	if (READ_ONCE(st->running))
+		s2mpg10_meter_capture_sample(st, indio_dev);
+
+	iio_trigger_notify_done(indio_dev->trig);
+	return IRQ_HANDLED;
+}
+
 static int s2mpg10_meter_find_input_idx(u32 reg)
 {
 	for (unsigned int i = 0; i < ARRAY_SIZE(s2mpg10_meter_inputs); i++) {
@@ -748,6 +994,7 @@ static int s2mpg10_meter_init_ext_rail(struct s2mpg10_meter *st,
 
 	r->id = reg;
 	r->muxsel = S2MPG10_METER_MUXSEL_EXT_FIRST + idx;
+	r->slot = -1;
 	r->label = s2mpg10_meter_ext_names[idx];
 
 	return 0;
@@ -772,6 +1019,7 @@ static int s2mpg10_meter_parse_dt(struct s2mpg10_meter *st)
 			.power_lsb_pw = s2mpg10_meter_inputs[i].power_lsb_pw,
 			.id = s2mpg10_meter_inputs[i].id,
 			.muxsel = s2mpg10_meter_inputs[i].muxsel,
+			.slot = -1,
 		};
 	}
 	st->num_rails = ARRAY_SIZE(s2mpg10_meter_inputs);
@@ -830,6 +1078,7 @@ static int s2mpg10_meter_parse_dt(struct s2mpg10_meter *st)
 		.label = "vbat",
 		.muxsel = S2MPG10_METER_MUXSEL_VBAT,
 		.channel = S2MPG10_METER_VBAT,
+		.slot = -1,
 	};
 
 	for (unsigned int i = 0; i < S2MPG10_METER_NUM_EXT; i++) {
@@ -841,6 +1090,7 @@ static int s2mpg10_meter_parse_dt(struct s2mpg10_meter *st)
 			.label = ext[i].label,
 			.muxsel = S2MPG10_METER_MUXSEL_VSENP_FIRST + i,
 			.channel = ext[i].id,
+			.slot = -1,
 		};
 		st->rails[st->num_rails++] = ext[i];
 	}
@@ -853,17 +1103,18 @@ static int s2mpg10_meter_build_channels(struct s2mpg10_meter *st,
 {
 	long lpf_sep = BIT(IIO_CHAN_INFO_RAW) | BIT(IIO_CHAN_INFO_SCALE) |
 		       BIT(IIO_CHAN_INFO_SAMP_FREQ);
+	unsigned int vbase = s2mpg10_meter_volt_base(st);
+	unsigned int cbase = s2mpg10_meter_cur_base(st);
 	long freq_avail = BIT(IIO_CHAN_INFO_SAMP_FREQ);
-	unsigned int vbase = 2 * st->num_rails;
-	unsigned int cbase = st->num_rails;
 	struct iio_chan_spec *chans;
 	unsigned int num_chans;
 
-	num_chans = vbase + st->num_volts;
+	num_chans = vbase + st->num_volts + 1;
 	chans = devm_kzalloc_objs(st->dev, *chans, num_chans);
 	if (!chans)
 		return -ENOMEM;
 
+	/* See s2mpg10_meter_cur_base() for the layout */
 	for (unsigned int i = 0; i < st->num_rails; i++) {
 		const struct s2mpg10_meter_rail *r = &st->rails[i];
 		bool ext = r->muxsel >= S2MPG10_METER_MUXSEL_EXT_FIRST;
@@ -873,6 +1124,13 @@ static int s2mpg10_meter_build_channels(struct s2mpg10_meter *st,
 			.indexed = 1,
 			.channel = r->id,
 			.address = i,
+			.scan_index = i,
+			.scan_type = {
+				.sign = 'u',
+				.realbits = 21,
+				.storagebits = 32,
+				.endianness = IIO_CPU,
+			},
 			.info_mask_separate = lpf_sep,
 			.info_mask_separate_available = ext ? 0 : freq_avail,
 		};
@@ -882,6 +1140,13 @@ static int s2mpg10_meter_build_channels(struct s2mpg10_meter *st,
 			.indexed = 1,
 			.channel = r->id,
 			.address = i,
+			.scan_index = cbase + i,
+			.scan_type = {
+				.sign = 'u',
+				.realbits = 12,
+				.storagebits = 32,
+				.endianness = IIO_CPU,
+			},
 			.info_mask_separate = lpf_sep,
 			.info_mask_separate_available = freq_avail,
 		};
@@ -893,11 +1158,20 @@ static int s2mpg10_meter_build_channels(struct s2mpg10_meter *st,
 			.indexed = 1,
 			.channel = st->volts[v].channel,
 			.address = v,
+			.scan_index = vbase + v,
+			.scan_type = {
+				.sign = 'u',
+				.realbits = 12,
+				.storagebits = 32,
+				.endianness = IIO_CPU,
+			},
 			.info_mask_separate = lpf_sep,
 			.info_mask_separate_available = freq_avail,
 		};
 	}
 
+	chans[num_chans - 1] = IIO_CHAN_SOFT_TIMESTAMP(num_chans - 1);
+
 	indio_dev->channels = chans;
 	indio_dev->num_channels = num_chans;
 
@@ -954,6 +1228,12 @@ static int s2mpg10_meter_probe(struct platform_device *pdev)
 	indio_dev->info = &s2mpg10_meter_iio_info;
 	indio_dev->modes = INDIO_DIRECT_MODE;
 
+	ret = devm_iio_triggered_buffer_setup(dev, indio_dev, NULL,
+					      s2mpg10_meter_trigger_handler,
+					      &s2mpg10_meter_buffer_ops);
+	if (ret)
+		return ret;
+
 	platform_set_drvdata(pdev, st);
 
 	return devm_iio_device_register(dev, indio_dev);
@@ -966,6 +1246,8 @@ static void s2mpg10_meter_shutdown(struct platform_device *pdev)
 	guard(mutex)(&st->lock);
 
 	st->shutdown = true;
+	st->buffered = false;
+	WRITE_ONCE(st->running, false);
 	s2mpg10_meter_stop(st);
 	s2mpg10_meter_dsm_trim_restore(st);
 }

-- 
2.98.0.rc1.299.g237ac43ce3-goog


Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797339455;
	b=Hlia2YuKyyis7vbfrDocPAWbKGgeCg5Q3982gG/tRyLYcghWXZ9rxmFf8IYOPmWuIl8C
	 gSo9DSU3GTs1S0rkq6sRNfVD5hBeHAo7d0uTNuZJOc/zjcUCghmOZT3dJcj3mbJBUfaRT
	 P6cxaNB4j0IfnN8vE7bD94FRCTySzfk6SHbZkT3HLvOvALbrKEGTcn263cD7lA6FgrhDM
	 BT8eGdf2G3Ma8HfQClE/dqPqlTX5e60Po/8DbsgbZCv4hofng4ryAOh+j0zZLeeOlERVi
	 GPqnVzTx6dCkE34HDLFiz3FgzLX+3pS8oqtWPK4Jg/kXVZJhN77Tu69gzgCSA9OiwqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797339455;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=Jjrbwkse/AjNdF4JJVPOED6ouZv612Inr56dijfIOuA=;
	b=wKvADSOz2pMwEW2CuTssRG2fOaIZuFRDzjd7bZtI5BPaJ+DjynxAhQFnc2q89qwHWIXq
	 szWvET5yXmfvnIb4j2k7ZTphCuKP9dWaX+4SJX+82l3BQuXlhtnEjINt4ho4AGuCClCMS
	 LMnMaxQEtTWDew8kcseYAxS+WubNZpCWo0NqaqO4OhAzkdv4KSUxsS+KHAvcyO7vlMUNw
	 vlcaTatdHMOvWQNT7ZXTNrtVXKsVMH6qYrvdY8Ii4W5qLS607fxhuyxyg5ZXFXitqKPMa
	 62hi5HfYKcoI6o/VUNi8pFhXuFulRp/ItD/SLAv13TeC7zpC1pHwOQzkKPMctWLyUVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=dPPOt7B5;
	arc=none smtp.remote-ip=209.85.208.51
Received: from mail-ed1-f51.google.com (mail-ed1-f51.google.com [209.85.208.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 742FC606A33A
	for <linux-samsung-soc@vger.kernel.org>; Tue, 15 Dec 2026 12:57:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 742FC606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=dPPOt7B5
Received: by mail-ed1-f51.google.com with SMTP id 4fb4d7f45d1cf-6b87408c797so913452a12.1
        for <linux-samsung-soc@vger.kernel.org>; Tue, 15 Dec 2026 04:57:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797339453; x=1797944253; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Jjrbwkse/AjNdF4JJVPOED6ouZv612Inr56dijfIOuA=;
        b=dPPOt7B5LyYf5z3556sO2qcU4RQYgkANfhSFl5Bk3fIvqSz2UXpXRkNDtgkWlJQEQi
         qrHMCY98u8Nf5njjkaC9H56g7ElCl/+gIT4fNztRdDAzgIM4bpqfASFwml62cOlSHIYb
         8ezF0EcaKlmQc082z1cKqj+TMBe+s88nuJBKABgtsrSkjopmgJkjr+OqPV4U5giqcyfr
         J4aU8zDXKOpIsoZ9Bw0v6nWGgo5IMNXSKX4wWl23SDP6/w0h1q223RbFM835dlxAIBRT
         WnLc3oZ/ut//94Ok5lOlwbMRTo0T4jL/vRjPPoKD0Vq+ZUtLxo0WSblArqgqa9++Ize3
         TZxw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797339453; x=1797944253;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Jjrbwkse/AjNdF4JJVPOED6ouZv612Inr56dijfIOuA=;
        b=YqRpGiNKctpQvsN1lFc8Ft8cTJlmchqgF+XDv8vWPlt2rzd4uJpAvgv9eIcrTRwNYv
         wTMom3TLmIbq9qc/lm5jSsJsklW67BXXL4jhI9mbGavzmiMjPp1pgjSFTWmn3d0jkL53
         jeo/sVbYKzIRj1RQe0HK/w3M6uVhh7LXWaKbpaHS0BrPQ1qdtkZscSP5iYvqhMie4aR9
         Nm7TIy9VfKWyzW42nv1wGMFSK/cd8olD4PI1bTAuR1D40t2gkclKabD2Ysqoys2erfxD
         13BwhztR4aLSRuirtrC3y8lpW/dPvkh7c0++aUEzfWhSNEWoRVbVt7p/sqPsb8fV8Gwt
         hT2Q==
X-Forwarded-Encrypted: i=1; AL+hErEpZpnk9K/QH3ksiOQRgRuioyxine2guMMJ7p0rp1KKnGvcs5X6GIY0vn+78Uj6h8qJPPifqjHzv/rc759Nc9sG1A==@vger.kernel.org
X-Gm-Message-State: AB4q+uFqURTPqPoFq9ms2kEAR1b8tr3jWgVroXA6e0hKzrZ5Mwfu723T
	M1yQwnQSyI/kx/E3jNdevMi2ovMEtKU2zVDtppih3K+SICDC1hGSOMzXoa38UVoBdpQ=
X-Gm-Gg: AZFdTZfLElqk7wLKLYJL/h9tyTYhEjK9s95kinySxWuU/AJD8T/3YKJAJFDm2hJVBTN
	MmppvwBGyrYY/8hi50upaAVrc6Bd48GQgotjzCaBnJFG8ip14Ckh3JhQTfnPhjl+UlgZfa6Fwzh
	JwL+r9VqTZPuy1uDc1bbTtXFR9JxnEVtCmwUAIncyfIF7nmFHsGc3z3yFsN6q+ATKitaP1lhH3V
	8ywopRVDFPH50ub5ocbz87PozB993D0thuvQvf9WTAp3VNmCumu3Kryb2Q/ippPoM5BmGSPllrT
	F5Rkfa4r7kXWxmkldmX1zCxZOd+L8j8QmLIOoV3A4tKpFfsjr7g7KQ50qFipawO8W10u6XpERrG
	KLH1g8l30gjiH8TRQKevXoeK+X7HUtmq3n6wkBRKoX4RblehnpufxsdH0IUvkHFrLObhszwKEzJ
	93T8RyJfDA5jFFAlfZuZjY8Shcieuyj/J4YqfnzvNZYxI8zCZkxh8W0yeaUXz2vyDrPhMQ+eoSx
	RXRvpMnvTRtXTUdfQuKCmg+PtyF+nCAhZJ++TfBq1s05JilL7vInu6hfpVqCgf7e82fIe7lu7vG
	3esI2ZJNCMKpvpK6sIrjlKO6Rt8dD/UfKp7iTrE8fD+hw/f30Cf4BaiAZE4J3fCw/I4BimykZZl
	qPh2VRmJsG+7zzq+3XzKvOaLgfTxaGH3TrSqyDXg1
X-Received: by 2002:a05:6402:2812:b0:6b7:1c:eae6 with SMTP id 4fb4d7f45d1cf-6c7f9ec0f09mr1158346a12.10.1797339452659;
        Tue, 15 Dec 2026 04:57:32 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6c805650f89sm617405a12.12.2026.12.15.04.57.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 04:57:31 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Tue, 15 Dec 2026 12:57:28 +0000
Subject: [PATCH v4 3/7] thermal: core: track polling state and expose
 thermal_zone_is_polled()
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
Message-Id: <20261215-b4-acpm-tmu-irq-storm-v4-3-46402d9fa4d8@linaro.org>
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

Drivers that implement .set_trips() may handle boundaries differently
depending on whether the thermal core keeps polling the zone, such as
omitting or suppressing lower-bound hardware interrupts while passive
or regular polling detects cooling.

The core already tracks the current polling condition in
monitor_thermal_zone(), but struct thermal_zone_device and its polling
fields are private to drivers/thermal/thermal_core.h. In addition,
thermal_zone_set_trips() skips invoking .set_trips() whenever low and
high match tz->prev_low_trip and tz->prev_high_trip, which misses a
transition between polled and unpolled when a passive trip crosses with
[low, high] held unchanged by another trip or user-space threshold.

Expose thermal_zone_is_polled() (asserting @tz->lock, with a
!CONFIG_THERMAL stub) returning whether monitor_thermal_zone() schedules
polling for @tz, and record tz->prev_polled in
thermal_zone_device_init() (initialized to !!tz->polling_delay_jiffies
so tripless polled zones keep skipping .set_trips(-INT_MAX, INT_MAX) on
init and resume) and thermal_zone_set_trips() so .set_trips() is called
whenever the polling state changes.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/thermal/thermal_core.c | 21 +++++++++++++++++++++
 drivers/thermal/thermal_core.h |  2 ++
 drivers/thermal/thermal_trip.c |  7 ++++++-
 include/linux/thermal.h        |  3 +++
 4 files changed, 32 insertions(+), 1 deletion(-)

diff --git a/drivers/thermal/thermal_core.c b/drivers/thermal/thermal_core.c
index e8d4da0aeac3..79bbd9531c5c 100644
--- a/drivers/thermal/thermal_core.c
+++ b/drivers/thermal/thermal_core.c
@@ -294,6 +294,26 @@ static void monitor_thermal_zone(struct thermal_zone_device *tz)
 		thermal_zone_device_set_polling(tz, tz->polling_delay_jiffies);
 }
 
+/**
+ * thermal_zone_is_polled - check if a thermal zone is currently polled
+ * @tz: thermal zone device to check
+ *
+ * Check whether the thermal core will keep polling @tz based on its configured
+ * polling and passive delays and currently active passive trips, matching
+ * monitor_thermal_zone(). Must be called with @tz->lock held (for example
+ * from .set_trips() or .set_trip_temp() callbacks).
+ *
+ * Return: true if polling is scheduled for @tz, false otherwise.
+ */
+bool thermal_zone_is_polled(struct thermal_zone_device *tz)
+{
+	lockdep_assert_held(&tz->lock);
+
+	return (tz->passive > 0 && tz->passive_delay_jiffies) ||
+	       tz->polling_delay_jiffies;
+}
+EXPORT_SYMBOL_GPL(thermal_zone_is_polled);
+
 static struct thermal_governor *thermal_get_tz_governor(struct thermal_zone_device *tz)
 {
 	if (tz->governor)
@@ -1310,6 +1330,7 @@ static void thermal_zone_device_init(struct thermal_zone_device *tz)
 	tz->passive = 0;
 	tz->prev_low_trip = -INT_MAX;
 	tz->prev_high_trip = INT_MAX;
+	tz->prev_polled = !!tz->polling_delay_jiffies;
 	for_each_trip_desc(tz, td) {
 		struct thermal_instance *instance;
 
diff --git a/drivers/thermal/thermal_core.h b/drivers/thermal/thermal_core.h
index 7ef7c6cab437..9a85b9eca2bc 100644
--- a/drivers/thermal/thermal_core.h
+++ b/drivers/thermal/thermal_core.h
@@ -101,6 +101,7 @@ struct thermal_governor {
  *			trip point.
  * @prev_high_trip:	the above current temperature if you've crossed a
  *			passive trip point.
+ * @prev_polled:	whether polling was active on the previous update.
  * @ops:	operations this &thermal_zone_device supports
  * @tzp:	thermal zone parameters
  * @governor:	pointer to the governor for this thermal zone
@@ -138,6 +139,7 @@ struct thermal_zone_device {
 	int passive;
 	int prev_low_trip;
 	int prev_high_trip;
+	bool prev_polled;
 	struct thermal_zone_device_ops ops;
 	struct thermal_zone_params *tzp;
 	struct thermal_governor *governor;
diff --git a/drivers/thermal/thermal_trip.c b/drivers/thermal/thermal_trip.c
index 4b8238468b53..65501c695f37 100644
--- a/drivers/thermal/thermal_trip.c
+++ b/drivers/thermal/thermal_trip.c
@@ -53,6 +53,7 @@ EXPORT_SYMBOL_GPL(thermal_zone_for_each_trip);
 
 void thermal_zone_set_trips(struct thermal_zone_device *tz, int low, int high)
 {
+	bool polled;
 	int ret;
 
 	lockdep_assert_held(&tz->lock);
@@ -60,12 +61,16 @@ void thermal_zone_set_trips(struct thermal_zone_device *tz, int low, int high)
 	if (!tz->ops.set_trips)
 		return;
 
+	polled = thermal_zone_is_polled(tz);
+
 	/* No need to change trip points */
-	if (tz->prev_low_trip == low && tz->prev_high_trip == high)
+	if (tz->prev_low_trip == low && tz->prev_high_trip == high &&
+	    tz->prev_polled == polled)
 		return;
 
 	tz->prev_low_trip = low;
 	tz->prev_high_trip = high;
+	tz->prev_polled = polled;
 
 	dev_dbg(&tz->device,
 		"new temperature boundaries: %d < x < %d\n", low, high);
diff --git a/include/linux/thermal.h b/include/linux/thermal.h
index 306ad17aed89..b6f094bc462f 100644
--- a/include/linux/thermal.h
+++ b/include/linux/thermal.h
@@ -307,6 +307,7 @@ struct thermal_zone_device *thermal_zone_get_zone_by_name(const char *name);
 int thermal_zone_get_temp(struct thermal_zone_device *tz, int *temp);
 int thermal_zone_get_slope(struct thermal_zone_device *tz);
 int thermal_zone_get_offset(struct thermal_zone_device *tz);
+bool thermal_zone_is_polled(struct thermal_zone_device *tz);
 bool thermal_trip_is_bound_to_cdev(struct thermal_zone_device *tz,
 				   const struct thermal_trip *trip,
 				   struct thermal_cooling_device *cdev);
@@ -366,6 +367,8 @@ static inline int thermal_zone_get_slope(
 static inline int thermal_zone_get_offset(
 		struct thermal_zone_device *tz)
 { return -ENODEV; }
+static inline bool thermal_zone_is_polled(struct thermal_zone_device *tz)
+{ return false; }
 
 static inline void *thermal_zone_device_priv(struct thermal_zone_device *tz)
 {

-- 
2.56.1.987.g2ec0ab4260-goog


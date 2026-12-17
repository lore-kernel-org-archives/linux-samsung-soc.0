Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797546855;
	b=En6TIQ1DTLXo611U/bWPgL1G+l8XPg3gtCOPsg5PD6kxXFgUXNLcjk8ghUX2T1dQdJmw
	 6of96her8WRgUuCbrEafXPC4qfhHLpA4SFX0+y8bt/sFlxo2lmuBqqxSjG9F/wNbAWOBg
	 QJTCohv9AnsC4UDd3Inr4ogiqxBAJDGW61Yq7KiDLD8lhIbjPg8DihufZaT+A3ippo0rW
	 ULMlmHRIg8rq/BOsFTaFSufNYJr2bXahXY47B0SNLPvKCSMZ0dpquc/AF07O7GXReVhDB
	 nwkdxigwyyvPH9TxR8b6QdNG44ScnVxVnXO9JkpD7WnUxccmai1+LOoKSyq8WRC3tuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797546855;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:Date:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 Message-Id:References:In-Reply-To:To:Cc:X-Mailer;
	bh=B4BL8rSwY6dkkk2r2HV/YZpPTZ76bXZWzrEmaNVTiis=;
	b=brgu3yTKSD8YflnBW8WaPOY5hDi29HzdiVf69B3ed5lidyPGlf1veETHNGFHYIt8229c
	 LV/P9d/obEkJFLugfi4lbKqGosLdY+7+EDHVr+MyC7Iy3M2byINymSpBe0KDCzhbCrORF
	 qJB63jDY/02fqq0G8Hcy8Xwx+FGHhRmsA+2zwlT73SgbaRoIywt5L2pqW44gkO56kB1Pj
	 36cT1H3uyxoO8Nmcji8HTrJhoJ8TkAjE//RT4RvfkGU1/0W/HVWlhG0g5t+UBCvQzU/wR
	 ROHQuln7uG1kHjZrH0ni4SgaoZKItvE0Gdiwf1p/SIn1eJHdEF1ERG4pJ6Grg4pIr5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linaro.org;
	spf=pass smtp.mailfrom=linaro.org;
	dkim=pass header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=TS4+IZpX;
	arc=none smtp.remote-ip=209.85.218.45
Received: from mail-ej1-f45.google.com (mail-ej1-f45.google.com [209.85.218.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F64660A2621
	for <linux-samsung-soc@vger.kernel.org>; Thu, 17 Dec 2026 22:34:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8F64660A2621
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linaro.org
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linaro.org
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=linaro.org header.i=@linaro.org header.a=rsa-sha256 header.s=google header.b=TS4+IZpX
Received: by mail-ej1-f45.google.com with SMTP id a640c23a62f3a-c56ac34384bso160286466b.0
        for <linux-samsung-soc@vger.kernel.org>; Thu, 17 Dec 2026 14:34:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=linaro.org; s=google; t=1797546854; x=1798151654; darn=vger.kernel.org;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=B4BL8rSwY6dkkk2r2HV/YZpPTZ76bXZWzrEmaNVTiis=;
        b=TS4+IZpXLHnOmawQvxj4PB4/RVcExdpCHuVdFIaNElhFR2JMJ7lSXzaGnC8nUwuyBN
         SX2gsNOLp+1Uli63Tcj1ZRq1kuWeUfF8kgFJuMSCF98Zvm1Hgo2N4Bce5UkLwRF/6DzE
         7OZ/slOuwAn7pI1G4uQ8Qw4I8eS/uOJvQ4JUgRGLNRfR+wTmn1eul81thY8P/f5RvOmA
         gczh+YrsPrQpgnrYGg3M8wy7kARkc5jaheu32I7BBBC3NWZbjYqCTGKXH1heB1I2RUF3
         Gl7cT0aULPvknQWc/TXQl52CItaEQmsfzFeWUXB93EWKjeHnIc7s5uLKq/tMgkNptO62
         NY3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797546854; x=1798151654;
        h=cc:to:in-reply-to:references:message-id:content-transfer-encoding
         :content-type:mime-version:subject:date:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B4BL8rSwY6dkkk2r2HV/YZpPTZ76bXZWzrEmaNVTiis=;
        b=GadyZtsy8eur2sqsZMR3aUFm7KoCLIYK/UHGvrpzIGRWZog+9x39+GVWZ91zQB6Gzr
         ZO/GAall1bCmGLOr5T7m53jMo1ADdj/Cd/Prem/Ck8n5UM07emWWaD3CmC07FJmbKPVN
         xriOpDwcXx9tuSvFGeNnpaGkCbniYvTJmLgatB4eeRuGYWOJF1qKnq2IzcFKCnXCrY7X
         4azY+NswGxIwJbLwif0XAeGRIuG9M5NoRL7rsVNMYbDGZJxKGNZcrXLns9Q11O83Ljlx
         Q7rhmcsEV/nFHYfAvk15TcdSwBsZ2XXAhFotW+pP7b3i3Kmdos8PBnAxvZOCeH/pe6AP
         0EZw==
X-Forwarded-Encrypted: i=1; AL+hErH22GmDKv7rx62YtB51clGHB2MRqXrvsJU3hyv15buN1lTx7h6pU5o+N/jZcqP5EzNpIKDX2rU3jxDxktbeHhfR0Q==@vger.kernel.org
X-Gm-Message-State: AB4q+uGoUSoW0Lqs0ZOeiz5xaHznr+Nh0HqOnPG9XoIJGG9KTxkNbgrX
	6GCemt56NWXz99ru7hYk/qU9HoscXT4AVTO+nkbuG+ToVgVBXwaRnK9+Ow9MNkI3hz4=
X-Gm-Gg: AZFdTZedTa1HtYYVF2hSM/HGiS9lAHEo8DPucxECaZnFnN35wPbyn1YvB5XLP+YCey/
	j9qlV7lm5WT3W//RSctOvS50PdBMePXdifeFzgYEw1SkU+ryiDkOoD+JfCPj/3y1OUFcZvd575Q
	3Z84TBwbuW2ozQTVzr/swZv0yoHe+dS5sK8dEDqDSyCXmtL8EFgLLhbyz8VICKcCp25mZIMcx65
	2h0wd67qRhw7d92lCTrL+vpuZwvnux7/YzwsJpoMANRWWDSlke/sRUoJHeE6kSWQRrrrKbUheAj
	6AMIaCeFXrS0qyMD7b87fp7Ev2ztSlILW7PsD9miG35u1GZNnFPH6ruET47R9+j5mHY0EP5JSrm
	dojCv/nG4n5A6Gua3T8EMQ2cAmeHkPDfTkuBi2leVERmR6dKg9K+r0GvD8K4kOXCWo2Z8tsUtsd
	VIOGShGa3BaQRi1ND5/Jrp7cAQVXq0EnJIcg3ATUPiW9RNHxpQ8LLCAUAFk5qrDaODa2TXJWXkv
	8bCCueCW3GdAHEfoWj8EPh2v9p6xhKqpbCUSMCmhoUxeVzXtypAm61INB/8d8z5NHax9K5T8URN
	GU5ZUw5AbjUHdYHU9bdokPqqEghBZBzazB/Ni5Me4xWWv771cIDxN7pbf65StLT5dt4+76FGQTb
	7EmeyMIwifgrRtoraGZRG/MmXZ97hcfyJa26wwdM=
X-Received: by 2002:a17:907:3f04:b0:c55:4633:c206 with SMTP id a640c23a62f3a-c56a36fbaddmr236906766b.31.1797546853946;
        Thu, 17 Dec 2026 14:34:13 -0800 (PST)
Received: from puffmais2.c.googlers.com (226.124.90.34.bc.googleusercontent.com. [34.90.124.226])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5670cada4esm219559566b.4.2026.12.17.14.34.12
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 14:34:12 -0800 (PST)
From: =?utf-8?q?Andr=C3=A9_Draszik?= <andre.draszik@linaro.org>
Date: Thu, 17 Dec 2026 22:34:09 +0000
Subject: [PATCH v2 08/18] iio: adc: s2mpg10-meter: apply DSM offset trim
 workaround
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
Message-Id: <20261217-s2mpg1x-odpm-v2-8-662d53412758@linaro.org>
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

On S2MPG10, the downstream driver adds 28 (saturated at 127) to an
undocumented 8-bit signed delta-sigma modulator (DSM) offset trim split
across S2MPG10_METER_DSM_TRIM_OFFSET[5:0] and
S2MPG10_METER_BUCK_METER_TRIM3[7:6]. On oriole and raven, the boot
values read -26 and -23 respectively (with idle modem and RFFE shunt
readings clipped to zero), and each trim step shifts non-zero S2MPG10
external shunt current by about 1 LSB while leaving voltages and
internal rails unchanged.

Apply the same +28 offset on probe and restore the original value on
unbind and shutdown so rebinding or kexec does not apply the shift
twice.

Signed-off-by: André Draszik <andre.draszik@linaro.org>
---
 drivers/iio/adc/s2mpg10-meter.c | 79 +++++++++++++++++++++++++++++++++++++++--
 1 file changed, 77 insertions(+), 2 deletions(-)

diff --git a/drivers/iio/adc/s2mpg10-meter.c b/drivers/iio/adc/s2mpg10-meter.c
index 3bdb4bc1ee60..2929c02472f3 100644
--- a/drivers/iio/adc/s2mpg10-meter.c
+++ b/drivers/iio/adc/s2mpg10-meter.c
@@ -17,6 +17,7 @@
 #include <linux/device.h>
 #include <linux/device-id/of.h>
 #include <linux/errno.h>
+#include <linux/limits.h>
 #include <linux/lockdep.h>
 #include <linux/math.h>
 #include <linux/math64.h>
@@ -105,6 +106,18 @@
  */
 #define S2MPG10_METER_VOLTAGE_FS_MV		(S2MPG10_METER_VBUS_FS_UV / MILLI)
 
+/*
+ * S2MPG10 DSM offset trim: an 8-bit signed value split across
+ * S2MPG10_METER_DSM_TRIM_OFFSET[5:0] and S2MPG10_METER_BUCK_METER_TRIM3[7:6].
+ * The downstream driver adds 28 (saturated at 127) as an S2MPG10 power-meter
+ * offset workaround; on oriole and raven each step shifts non-zero S2MPG10
+ * external shunt current by about 1 LSB without affecting voltages or internal
+ * rails.
+ */
+#define S2MPG10_METER_DSM_TRIM_LOW		GENMASK(5, 0)
+#define S2MPG10_METER_DSM_TRIM_HIGH		GENMASK(7, 6)
+#define S2MPG10_METER_DSM_TRIM_OFFSET_WA	28
+
 struct s2mpg10_meter_input {
 	u8 id;
 	u8 muxsel;
@@ -139,9 +152,11 @@ struct s2mpg10_meter {
 	unsigned int num_rails;
 	struct s2mpg10_meter_volt volts[S2MPG10_METER_MAX_VOLTS];
 	unsigned int num_volts;
-	/* Protects hardware register sequences and @shutdown */
+	/* Protects hardware register sequences and state below */
 	struct mutex lock;
 	bool shutdown;
+	bool dsm_trim_applied;
+	u8 dsm_trim_orig;
 };
 
 #define S2MPG10_METER_CMS_BUCK \
@@ -333,6 +348,60 @@ static int s2mpg10_meter_start(struct s2mpg10_meter *st,
 	return ret;
 }
 
+static int s2mpg10_meter_dsm_trim_init(struct s2mpg10_meter *st)
+{
+	unsigned int lo, hi;
+	u8 orig, adjusted;
+	s8 trim;
+	int ret;
+
+	lockdep_assert_held(&st->lock);
+
+	ret = regmap_read(st->regmap, S2MPG10_METER_DSM_TRIM_OFFSET, &lo);
+	if (ret)
+		return ret;
+
+	ret = regmap_read(st->regmap, S2MPG10_METER_BUCK_METER_TRIM3, &hi);
+	if (ret)
+		return ret;
+
+	orig = (hi & S2MPG10_METER_DSM_TRIM_HIGH) |
+	       (lo & S2MPG10_METER_DSM_TRIM_LOW);
+	trim = orig;
+	adjusted = min(trim + S2MPG10_METER_DSM_TRIM_OFFSET_WA, S8_MAX);
+
+	ret = regmap_update_bits(st->regmap, S2MPG10_METER_DSM_TRIM_OFFSET,
+				 S2MPG10_METER_DSM_TRIM_LOW, adjusted);
+	if (ret)
+		return ret;
+
+	ret = regmap_update_bits(st->regmap, S2MPG10_METER_BUCK_METER_TRIM3,
+				 S2MPG10_METER_DSM_TRIM_HIGH, adjusted);
+	if (ret) {
+		regmap_update_bits(st->regmap, S2MPG10_METER_DSM_TRIM_OFFSET,
+				   S2MPG10_METER_DSM_TRIM_LOW, orig);
+		return ret;
+	}
+
+	st->dsm_trim_orig = orig;
+	st->dsm_trim_applied = true;
+	return 0;
+}
+
+static void s2mpg10_meter_dsm_trim_restore(struct s2mpg10_meter *st)
+{
+	lockdep_assert_held(&st->lock);
+
+	if (!st->dsm_trim_applied)
+		return;
+
+	regmap_update_bits(st->regmap, S2MPG10_METER_DSM_TRIM_OFFSET,
+			   S2MPG10_METER_DSM_TRIM_LOW, st->dsm_trim_orig);
+	regmap_update_bits(st->regmap, S2MPG10_METER_BUCK_METER_TRIM3,
+			   S2MPG10_METER_DSM_TRIM_HIGH, st->dsm_trim_orig);
+	st->dsm_trim_applied = false;
+}
+
 static void s2mpg10_meter_stop_action(void *data)
 {
 	struct s2mpg10_meter *st = data;
@@ -340,6 +409,7 @@ static void s2mpg10_meter_stop_action(void *data)
 	guard(mutex)(&st->lock);
 
 	s2mpg10_meter_stop(st);
+	s2mpg10_meter_dsm_trim_restore(st);
 }
 
 static int s2mpg10_meter_hw_init(struct s2mpg10_meter *st)
@@ -360,7 +430,11 @@ static int s2mpg10_meter_hw_init(struct s2mpg10_meter *st)
 		return ret;
 
 	/* Accumulate power on all slots */
-	return regmap_write(st->regmap, S2MPG10_METER_CTRL3, 0);
+	ret = regmap_write(st->regmap, S2MPG10_METER_CTRL3, 0);
+	if (ret)
+		return ret;
+
+	return s2mpg10_meter_dsm_trim_init(st);
 }
 
 static int s2mpg10_meter_read_single(struct s2mpg10_meter *st,
@@ -731,6 +805,7 @@ static void s2mpg10_meter_shutdown(struct platform_device *pdev)
 
 	st->shutdown = true;
 	s2mpg10_meter_stop(st);
+	s2mpg10_meter_dsm_trim_restore(st);
 }
 
 static const struct of_device_id s2mpg10_meter_of_match[] = {

-- 
2.98.0.rc1.299.g237ac43ce3-goog

